"""Construct two ordinary velocities and check the unprojected metric differential."""
from __future__ import annotations

import argparse
import hashlib
from itertools import combinations, combinations_with_replacement
from math import comb
from time import monotonic

import numpy as np


def compositions(d, n):
    if n == 1:
        yield (d,)
        return
    for i in range(d + 1):
        for tail in compositions(d - i, n - 1):
            yield (i,) + tail


def digest(arrays):
    h = hashlib.sha256()
    for a in arrays:
        h.update(np.ascontiguousarray(a, dtype='<i4').tobytes())
    return h.hexdigest()


class Jets:
    def __init__(self, n, order, prime):
        self.n, self.order, self.p = n, order, prime
        self.D = order + 1
        self.count = [comb(n + d, n) for d in range(self.D + 1)]
        self.high = self.count[-1]
        self.low = self.count[-2]
        self.inv = np.array([0]+[pow(i, -1, prime) for i in range(1, self.D+2)],
                            dtype=np.int64)
        monos = [a for d in range(self.D + 1) for a in compositions(d, n)]
        index = {a: i for i, a in enumerate(monos)}
        self.exp = np.array(monos, dtype=np.int16)
        self.up = []
        for j in range(n):
            self.up.append(np.array([index[a[:j]+(a[j]+1,)+a[j+1:]]
                                     for a in monos[:self.low]], dtype=np.int32))
        self.zero_key = (0,)*n
        self.shifts = {}

    def zero(self):
        return np.zeros(self.high, dtype=np.int64)

    def shift(self, a):
        if a not in self.shifts:
            result = np.arange(self.count[self.D-sum(a)], dtype=np.int32)
            for i, power in enumerate(a):
                for _ in range(power):
                    result = self.up[i][result]
            self.shifts[a] = result
        return self.shifts[a]

    def add_product(self, out, kernel, dense, order, scale=1):
        for a, c in kernel.items():
            degree = sum(a)
            if degree > order or not c:
                continue
            length = self.count[order-degree]
            if degree:
                dest = self.shift(a)[:length]
                out[dest] += (scale*c)*dense[:length]
            else:
                out[:length] += (scale*c)*dense[:length]

    def derivative(self, dense, j):
        out = self.zero()
        out[:self.low] = (dense[self.up[j]]*(1+self.exp[:self.low, j])) % self.p
        return out

    def coord(self, dense, j):
        # Multiplication by 1+u_j in the centered coordinates u.
        out = dense.copy()
        out[self.up[j]] += dense[:self.low]
        return out % self.p

    def division_by_coord(self, dense, j):
        out = dense.copy() % self.p
        for k in range(self.D):
            lo = self.count[k-1] if k else 0
            hi = self.count[k]
            pos = self.up[j][lo:hi]
            out[pos] = (out[pos]-out[lo:hi]) % self.p
        return out

    def integral(self, dense, j):
        out = self.zero()
        out[self.up[j]] = dense[:self.low]*self.inv[1+self.exp[:self.low, j]] % self.p
        return out

    def transport(self, rhs, A, B):
        # Zero Cauchy data on u_B=0. In a fixed total-degree shell the RHS
        # recurrence only uses the B level just computed or lower shell data.
        out = self.zero()
        exponents = self.exp[:self.low]
        ordinary = range(A)
        for b in range(self.D):
            idx = np.flatnonzero(exponents[:, B] == b)
            values = rhs[idx]+(exponents[idx, :A].sum(axis=1)-b)*out[idx]
            for i in ordinary:
                values += (exponents[idx, i]+1)*out[self.up[i][idx]]
            out[self.up[B][idx]] = values*self.inv[b+1] % self.p
        return out


def graph_components(n):
    A, B = n-2, n-1
    ordinary = range(A)
    return ([(i,) for i in range(n)] + [(A, i, j) for i, j in combinations(ordinary, 2)]
            + [(B, i) for i in ordinary] + [(A, B, i) for i in ordinary])


def polynomial_from_factors(n, factors):
    data = {}
    for d in range(len(factors)+1):
        for subset in combinations(factors, d):
            powers = [0]*n
            for j in subset:
                powers[j] += 1
            a = tuple(powers)
            data[a] = data.get(a, 0) + 1
    return data


def sparse_derivative(poly, j, p):
    out = {}
    for a, c in poly.items():
        if a[j]:
            b = a[:j]+(a[j]-1,)+a[j+1:]
            value = a[j]*c % p
            if value:
                out[b] = value
    return out


def bend_series(D, p):
    K0 = np.array([[0, 1, -1], [-1, 0, 0], [1, 0, 0]], dtype=np.int64)
    K1 = np.array([[0, 0, -1], [0, 0, 0], [1, 0, 0]], dtype=np.int64)
    O = [np.eye(3, dtype=np.int64)]
    for m in range(D):
        term = O[m]@K0
        if m:
            term += O[m-1]@K1
        O.append(term * pow(m+1, -1, p) % p)
    for m in range(D+1):
        gram = sum((O[j].T@O[m-j] for j in range(m+1))) % p
        assert np.array_equal(gram, np.eye(3, dtype=np.int64) if m == 0
                              else np.zeros((3, 3), dtype=np.int64))
    return O


def make_g_raw_gradients(jets, f_grad, active, rotation):
    """Build and integrate the closed O*dF jet, then differentiate actual G polynomials."""
    n, p, J = jets.n, jets.p, jets.order
    A = n-2
    grad = list(f_grad)
    for row, target in enumerate(active):
        expected = []
        for j in range(n):
            poly = {}
            for col, source in enumerate(active):
                for a, c in f_grad[source][j].items():
                    for m in range(J-sum(a)+1):
                        coefficient = c*int(rotation[m][row, col])
                        b = a[:A]+(a[A]+m,)+a[A+1:]
                        poly[b] = (poly.get(b, 0)+coefficient) % p
            expected.append({a:c for a,c in poly.items() if c})
        # Euler's radial primitive; all constants may be fixed independently.
        g = {jets.zero_key: 1}
        for j, one_form in enumerate(expected):
            for a, c in one_form.items():
                b = a[:j]+(a[j]+1,)+a[j+1:]
                g[b] = (g.get(b, 0)+c*pow(sum(b), -1, p)) % p
        actual = [sparse_derivative(g, j, p) for j in range(n)]
        assert actual == expected, 'O*dF fails the closed-form cross derivative check'
        grad[target] = actual
    return grad


def exact_metric(grad, slots, J, p):
    """Direct sparse ordinary metric; distinct from the velocity evaluation."""
    result = []
    for i, j in slots:
        entries = {}
        for component in grad:
            for a, c in component[i].items():
                for b, e in component[j].items():
                    if sum(a)+sum(b) <= J:
                        m = tuple(x+y for x, y in zip(a, b))
                        entries[m] = (entries.get(m, 0)+c*e) % p
        result.append({a:c for a,c in entries.items() if c})
    return result


def metric_velocity(jets, grad, velocity, slots):
    result = {s:jets.zero() for s in slots}
    for a, W in enumerate(velocity):
        if W is None:
            continue
        for j in range(jets.n):
            derivative = jets.derivative(W, j)
            for i in range(jets.n):
                jets.add_product(result[min(i,j),max(i,j)], grad[a][i],
                                 derivative, jets.order, 1+int(i==j))
    for s in slots:
        result[s] %= jets.p
    return result


def construct_velocity(jets, E, slots, factors, f_grad, active, O):
    n, p, J = jets.n, jets.p, jets.order
    A, B = n-2, n-1
    ordinary = range(A)
    index = {m:i for i,m in enumerate(factors)}
    inv2 = pow(2, -1, p)
    v = [None if i==A else jets.integral(E[i,i]*inv2 % p, i) for i in range(n)]

    def diff(i, j):
        return jets.derivative(v[i], j) if v[i] is not None else jets.zero()

    H = jets.zero()
    for i, j in combinations(ordinary, 2):
        residual = (E[i,j]-diff(j,i)-diff(i,j)) % p
        H += 2*jets.coord(jets.coord(residual,i),j)
    for i in ordinary:
        H -= jets.coord(jets.coord((E[i,A]-diff(i,A)) % p,i),A)
    H += jets.coord(jets.coord((E[A,B]-diff(B,A)) % p,B),A)
    v[A] = jets.transport(jets.division_by_coord(H,A), A, B)
    residual = {s:(E[s]-diff(s[1],s[0])-diff(s[0],s[1])) % p for s in slots}
    for x in residual.values():
        x[jets.low:] = 0

    W = [None]*len(factors)
    for i, j in combinations(ordinary, 2):
        W[index[(A,i,j)]] = (-inv2*jets.division_by_coord(residual[i,j],A)) % p
    for i in ordinary:
        raw = (-inv2*residual[i,A]) % p
        for j in ordinary:
            if j != i:
                raw -= jets.coord(W[index[(A,min(i,j),max(i,j))]], j)
        normal = jets.division_by_coord(raw,B)
        W[index[(A,B,i)]] = normal
        W[index[(B,i)]] = (-inv2*residual[i,B]-jets.coord(normal,A)) % p
    phi = (inv2*residual[A,A]) % p
    # Fix both unrestricted degree J+1 coefficient layers to zero BEFORE multiplying
    # them by dZ or O. The final raw velocities need their nonzero top coefficients.
    for a in range(n,len(W)):
        W[a][jets.low:] = 0
    phi[jets.low:] = 0
    for i in range(n):
        out = v[i].copy()
        for a in range(n,len(W)):
            jets.add_product(out, f_grad[a][i], W[a], jets.D, -1)
        W[i] = out % p
    W[active[1]] = (W[active[1]]-phi) % p
    Wg = [None]*len(factors)
    for row, a in enumerate(active):
        kernel = {}
        for m, rotation in enumerate(O):
            b = [0]*n
            b[A] = m
            if rotation[row,1]:
                kernel[tuple(b)] = int(rotation[row,1])
        Wg[a] = jets.zero()
        jets.add_product(Wg[a], kernel, phi, jets.D)
        Wg[a] %= p
    return W, Wg, phi


def one_end_compatibility_at_center(n, p, values):
    # A separate order-n test using X_i*d/dX_i, not the transport recursion.
    # Only terms through degree n can affect the value of this operator at zero.
    small = Jets(n, n, p)
    A, B = n-2, n-1
    y0 = small.zero()
    diagonal = []
    def truncate(coefficients):
        out = small.zero()
        out[:small.low] = coefficients[:small.low]
        return out
    def euler(coefficients, j):
        return small.coord(small.derivative(coefficients, j), j)
    def product_except(coefficients, skip):
        for j in range(n):
            if j != skip:
                coefficients = (euler(coefficients, j)-coefficients) % p
        return coefficients
    weights = {(i,j):2 for i,j in combinations(range(A),2)}
    weights.update({(i,A):-1 for i in range(A)})
    weights[A,B] = 1
    for (i,j), w in weights.items():
        y0 += w*small.coord(small.coord(truncate(values[i,j]),i),j)
    for i in range(n):
        term = small.coord(small.coord(truncate(values[i,i]),i),i)
        diagonal.append(product_except(term*pow(2,-1,p) % p,i))
    answer = int(product_except(y0 % p,None)[0])
    for (i,j), w in weights.items():
        answer -= w*int(euler(diagonal[i], j)[0]+euler(diagonal[j], i)[0])
    return answer % p


def run(n, J, p, seed):
    started = monotonic()
    jets = Jets(n,J,p)
    factors = graph_components(n)
    A,B = n-2,n-1
    active = [A, factors.index((A,B,0)), factors.index((B,0))]
    slots = list(combinations_with_replacement(range(n),2))
    f_poly = [polynomial_from_factors(n,m) for m in factors]
    f_grad = [[sparse_derivative(f,j,p) for j in range(n)] for f in f_poly]
    O = bend_series(J+1,p)
    g_grad = make_g_raw_gradients(jets,f_grad,active,O)
    assert exact_metric(f_grad,slots,J,p)==exact_metric(g_grad,slots,J,p)
    rng = np.random.default_rng(seed)
    E = {s:jets.zero() for s in slots}
    for s in slots:
        E[s][:jets.low] = rng.integers(-32768,32768,size=jets.low,dtype=np.int32) % p
    W, Wg, phi = construct_velocity(jets,E,slots,factors,f_grad,active,O)
    EF = metric_velocity(jets,f_grad,W,slots)
    EG = metric_velocity(jets,g_grad,Wg,slots)
    if J >= n:
        obstructions = tuple(one_end_compatibility_at_center(n,p,data) for data in (E,EF,EG))
        assert obstructions[1] == 0 and obstructions[2] == obstructions[0]
        print('one_end_order_n_obstruction (target,raw_f,raw_g)', obstructions, flush=True)
    mismatch = [np.count_nonzero((EF[s][:jets.low]+EG[s][:jets.low]-E[s][:jets.low])%p)
                for s in slots]
    print(f'n={n} q={len(factors)} J={J} p={p} seed={seed} '
          f'measured={len(slots)*jets.low} mismatch={sum(mismatch)} '
          f'g_nonzero={sum(np.count_nonzero(EG[s][:jets.low]) for s in slots)} '
          f'phi_nonzero={np.count_nonzero(phi)} '
          f'top_f={sum(np.count_nonzero(w[jets.low:]) for w in W)} '
          f'top_g={sum(np.count_nonzero(w[jets.low:]) for w in Wg if w is not None)} '
          f'elapsed_s={monotonic()-started:.2f}', flush=True)
    print('sha256 target',digest(E[s][:jets.low] for s in slots),flush=True)
    print('sha256 raw_f',digest(EF[s][:jets.low] for s in slots),flush=True)
    print('sha256 raw_g',digest(EG[s][:jets.low] for s in slots),flush=True)
    if any(mismatch):
        raise AssertionError(dict(zip(slots,mismatch)))


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('n',type=int)
    ap.add_argument('J',type=int)
    ap.add_argument('primes',type=int,nargs='*',default=[1009,1013])
    ap.add_argument('--seed',type=int,default=21130026)
    args=ap.parse_args()
    if args.n<3 or args.J<2:
        ap.error('Use n>=3,J>=2 for this bent graph.')
    for p in args.primes:
        run(args.n,args.J,p,args.seed)
