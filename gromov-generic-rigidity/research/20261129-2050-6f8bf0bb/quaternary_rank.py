"""Compressed four-variable metric-jet rank witness over F_1009.

Run python quaternary_rank.py. Requires Python 3 and NumPy, no other input.
The right-kernel parameter counts and consistency reductions are derived in
quaternary-first-order.md. Variable indices in the program start at zero.
"""

import math, itertools, sys
from functools import lru_cache
import numpy as np
P = 1009

@lru_cache(None)
def monomials(n, d):
    """All degree-d exponent tuples, in ascending lexicographic order."""
    if d < 0:
        return ()
    if n == 1:
        return ((d,),)
    return tuple(((v, *u) for v in range(d + 1) for u in monomials(n - 1, d - v)))

@lru_cache(None)
def index(n, d):
    return {e: i for i, e in enumerate(monomials(n, d))}
pair = list(itertools.combinations_with_replacement(range(4), 2))

def rank(A):
    """Exact forward modular elimination; all factors here are below 1009."""
    A = A.copy() % P
    row = 0
    for c in range(A.shape[1]):
        ids = np.flatnonzero(A[row:, c])
        if not len(ids):
            continue
        hit = row + ids[0]
        A[[row, hit]] = A[[hit, row]]
        pvt = A[row, c:] * pow(int(A[row, c]), -1, P) % P
        A[row + 1:, c:] = (A[row + 1:, c:] - A[row + 1:, c, None] * pvt) % P
        row += 1
        if row == len(A):
            break
    return row

@lru_cache(None)
def shifts(j):
    return tuple((np.array([index(4, j + 1)[tuple((e[k] + (k == i) for k in range(4)))] for e in monomials(4, j)]) for i in range(4)))

def rref(A):
    A = A.copy() % P
    i = 0
    piv = []
    for j in range(A.shape[1]):
        hits = np.flatnonzero(A[i:, j])
        if not len(hits):
            continue
        h = i + hits[0]
        A[[i, h]] = A[[h, i]]
        A[i] = A[i] * pow(int(A[i, j]), -1, P) % P
        c = A[:, j].copy()
        c[i] = 0
        A = (A - c[:, None] * A[i]) % P
        piv.append(j)
        i += 1
        if i == len(A):
            break
    return (A, piv)

def inverse(A):
    z, piv = rref(np.hstack([A, np.eye(len(A), dtype=np.int32)]))
    assert piv == list(range(len(A)))
    return z[:, len(A):]

def polynomial_add(out, inp, f):
    for e, v in inp.items():
        out[e] = (out.get(e, 0) + f * v) % P
    return {k: v for k, v in out.items() if v}

def polynomial_multiply(a, b):
    out = {}
    for e, v in a.items():
        for t, c in b.items():
            u = tuple((x + y for x, y in zip(e, t)))
            out[u] = (out.get(u, 0) + v * c) % P
    return {k: v for k, v in out.items() if v}

def polynomial_determinant(M):
    """Permutation determinant for a fixed matrix of size at most four."""
    s = len(M)
    out = {}
    unit = (0,) * len(next(iter(M[0][0])))
    for perm in itertools.permutations(range(s)):
        num = sum((int(perm[i] > perm[j]) for i in range(s) for j in range(i + 1, s)))
        term = {unit: 1}
        for i, j in enumerate(perm):
            term = polynomial_multiply(term, M[i][j])
        out = polynomial_add(out, term, (-1) ** num)
    return out

def model():
    """Construct the symmetric pencil, cubic Taylor data and polynomial determinants."""
    b_entries = ((8, 12, 10, 10, 9, 2), (4, 10, 5, 11, 3, 5), (12, 7, 11, 8, 1, 5), (7, 8, 12, 9, 5, 11), (6, 5, 1, 6, 3, 8))
    cubic_coefficients = ((2, 4, 0, 4, 4, -4, 3, 2, 2, -3, -1, -2, 4, 1, 2, 3, 2, -3, -4, 4), (1, -1, -3, 3, -3, 4, 3, -2, -1, -3, 1, 3, 0, -3, 1, 3, 3, 4, 4, -4), (-2, 1, -3, -1, 3, 2, 2, 3, -2, -2, 4, -2, 2, -2, -1, 3, 4, 2, 2, 3), (-3, 1, -1, 3, -3, -3, 4, 3, -3, -1, -3, -1, -4, 3, 2, 2, 4, -4, -2, -2), (-3, 4, 0, -4, 1, 2, -4, -2, -3, -1, -2, 3, -3, 3, -3, -4, -4, 4, -4, -4))
    BB = []
    for j in range(5):
        B = np.zeros((4, 4), dtype=np.int32)
        for e, (i, k) in enumerate(itertools.combinations_with_replacement(range(3), 2)):
            B[i, k] = B[k, i] = b_entries[j][e]
        if j < 4:
            B[j, 3] = B[3, j] = 1
        BB.append(B)
    BB = np.array(BB)
    BC = np.array([[B[i, k] for B in BB] for i, k in pair])
    aug = np.hstack([BC, np.eye(10, dtype=np.int32)])
    _, which = rref(aug)
    assert which[:5] == list(range(5))
    D = aug[:, which[5:]]
    dual = inverse(aug[:, which])[5:]
    Ap = BB[:4, :, :3].transpose(1, 0, 2)
    bp = BB[4, :, :3]
    mon3 = monomials(3, 1)
    unit = [tuple((int(t == i) for t in range(3))) for i in range(3)]
    A = [[{unit[t]: int(Ap[i, j, t]) for t in range(3) if Ap[i, j, t]} for j in range(4)] for i in range(4)]
    v = [{unit[t]: int(bp[i, t]) for t in range(3) if bp[i, t]} for i in range(4)]
    N = []
    for power in range(4):
        N.append(v)
        v = [sum_polynomials([polynomial_multiply(A[i][k], v[k]) for k in range(4)], -1) for i in range(4)]
    NM = list(map(list, zip(*N)))
    DD = polynomial_determinant(NM)
    adj = [[{t: v * (-1) ** (i + j) % P for t, v in polynomial_determinant([[NM[r][c] for c in range(4) if c != i] for r in range(4) if r != j]).items()} for j in range(4)] for i in range(4)]
    unit4 = [tuple((int(t == i) for t in range(4))) for i in range(4)]
    cm = [[{**{e + (0,): v for e, v in A[i][j].items()}, **({unit4[3]: 1} if i == j else {})} for j in range(4)] for i in range(4)]
    det4 = polynomial_determinant(cm)
    F = {(a, u): cubic_coefficients[a][t] for a in range(5) for t, u in enumerate(monomials(4, 3))}
    tensor = np.zeros((5, 10, 4), dtype=np.int32)
    for a, h, l in itertools.product(range(5), range(10), range(4)):
        u = [0] * 4
        for k in (*pair[h], l):
            u[k] += 1
        tensor[a, h, l] = (1 + (pair[h][0] != pair[h][1])) * F[a, tuple(u)] * math.prod((math.factorial(t) for t in u))
    return (BC, D, dual, Ap, bp, adj, DD, det4, tensor, BB, F)

def sum_polynomials(terms, s=1):
    d = {}
    for z in terms:
        d = polynomial_add(d, z, s)
    return d

@lru_cache(None)
def shift(n, d, e):
    ix = index(n, d + sum(e))
    return np.array([ix[tuple((x + y for x, y in zip(u, e)))] for u in monomials(n, d)], dtype=int)

def add_polynomial_multiple(M, V, k, res, n=3):
    """Accumulate one fixed polynomial times every parameter column of V."""
    for e, c in M.items():
        if c:
            res[shift(n, k, e)] += int(c) * V

def equations(K, minj=0):
    """Return the linear consistency conditions on all free cofactor multipliers."""
    BC, D, dual, Ap, bp, adj, det3, det4, tensor, _, _ = model()
    lead = max(det3)
    ilead = pow(int(det3[lead]), -1, P)
    ix3 = lambda d: index(3, d)
    coltot = len(monomials(5, K - 4))
    off = 0
    rows = []

    def z(n, d):
        return np.zeros((len(monomials(n, d)), coltot), dtype=np.int32)
    old = None
    # Descend through the homogeneous tensor degrees. Higher derivatives of
    # H_A stop after one step because the witness graph is cubic.
    for j in reversed(range(minj, K + 1)):
        J = monomials(4, j)
        shift4 = shifts(j)
        ix4 = index(4, j)
        part = []
        rights = []
        for a in range(5):
            R = z(4, j)
            if old is not None:
                for h, i in itertools.product(range(10), range(4)):
                    c = tensor[a, h, i]
                    if c:
                        alpha = np.array([u[i] + 1 for u in J], dtype=np.int32)
                        R -= c * alpha[:, None] * old[h, shift4[i]]
            rights.append(R % P)
        for h in range(10):
            R = z(4, j)
            for a in range(5):
                if D[h, a]:
                    R += D[h, a] * rights[a]
            part.append(R % P)
        tar = [z(4, j + 1) for _ in range(4)]
        for h, (i, k) in enumerate(pair):
            tar[i][shift4[k]] -= part[h]
            if k != i:
                tar[k][shift4[i]] -= part[h]

        def split(T, deg, c):
            return np.stack([V[[index(4, deg)[e + (c,)] for e in monomials(3, deg - c)]] for V in T])

        def multiply_A(U, degree):
            W = [z(3, degree + 1) for _ in range(4)]
            for i, k, t in itertools.product(range(4), range(4), range(3)):
                if Ap[i, k, t]:
                    e = tuple((int(s == t) for s in range(3)))
                    W[i][shift(3, degree, e)] += Ap[i, k, t] * U[k]
            return np.array(W) % P
        R = split(tar, j + 1, j + 1)
        for t in reversed(range(j + 1)):
            R = (split(tar, j + 1, t) - multiply_A(R, j - t)) % P
        # Polynomial divisibility of the four Cramer numerators reconstructs
        # the remainder of the fifth unknown modulo det(x4 I + A).
        sn = z(4, j)
        for i in range(4):
            nd = j + 10 - i
            X = z(3, nd)
            for k in range(4):
                add_polynomial_multiple(adj[i][k], R[k], j + 1, X)
            X %= P
            px = index(3, nd)
            for pp in sorted(monomials(3, nd), reverse=True):
                ex = tuple((a - b for a, b in zip(pp, lead)))
                row = X[px[pp]] % P
                if min(ex) < 0:
                    if np.any(row):
                        rows.append(row)
                    continue
                v = row * ilead % P
                sn[ix4[ex + (i,)]] = v
                for h, c in det3.items():
                    if h != lead:
                        X[px[tuple((a + b for a, b in zip(ex, h)))]] -= c * v
        for a, e in enumerate(monomials(4, j - 4)):
            for h, c in det4.items():
                sn[ix4[tuple((i + k for i, k in zip(h, e)))], off + a] += c
        off += len(monomials(4, j - 4))
        sn %= P
        for i, t in itertools.product(range(4), range(3)):
            if bp[i, t]:
                tar[i][shift4[t]] -= bp[i, t] * sn
        UU = [z(4, j) for i in range(4)]
        R = split(tar, j + 1, j + 1)
        for q in reversed(range(j + 1)):
            ids = [ix4[t + (q,)] for t in monomials(3, j - q)]
            for i in range(4):
                UU[i][ids] = R[i] % P
            R = (split(tar, j + 1, q) - multiply_A(R, j - q)) % P
        V = UU + [sn]
        old = []
        for h in range(10):
            v = part[h].copy()
            for a in range(5):
                if BC[h, a]:
                    v += BC[h, a] * V[a]
            old.append(v % P)
        old = np.array(old)
    assert off == coltot
    M = np.array(rows, np.int32).reshape(-1, coltot)
    return M


if __name__ == '__main__':
    for order, minimum, expected in ((13, 0, 0), (13, 3, 0), (14, 0, 41), (15, 0, 255)):
        matrix = equations(order, minimum)
        deficit = matrix.shape[1] - rank(matrix)
        print('order, minimum, residual shape, nullity:', order, minimum, matrix.shape, deficit, flush=True)
        assert deficit == expected
