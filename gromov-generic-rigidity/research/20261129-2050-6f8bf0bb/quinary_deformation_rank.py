"""Cyclic edge-pencil deformation of the five-variable metric adjoint.
Run characters 0 and 1 independently. See quinary-deformation.md.
"""
import itertools, math, sys, time, os
from functools import lru_cache
import numpy as np
P = 101
n = 5

@lru_cache(None)
def mono(d, n=5):
    if d < 0:
        return ()
    if n == 1:
        return ((d,),)
    return tuple(((i, *u) for i in range(d + 1) for u in mono(d - i, n - 1)))

@lru_cache(None)
def idx(d):
    return {u: i for i, u in enumerate(mono(d))}

def rot(u, s):
    s %= 5
    return u[-s:] + u[:-s] if s else u

def ent(i, j):
    d = (j - i) % 5
    return (d, i) if d <= 2 else (5 - d, j)

@lru_cache(None)
def shp(j, i):
    return np.array([idx(j + 1)[tuple((u[k] + (k == i) for k in range(5)))] for u in mono(j)], dtype=int)

@lru_cache(None)
def blocks(j, ch):
    avail = set(mono(j))
    out = []
    for t in mono(j):
        if t not in avail:
            continue
        orb = [rot(t, s) for s in range(5)]
        for u in orb:
            avail.discard(u)
        if len(set(orb)) == 1:
            if ch:
                continue
            orb = [t]
        out.append(orb)
    return out

def cubic(d):
    if d == 1:
        return {(1, 0, 2, 0, 0): 1, (0, 0, 0, 2, 1): 2, (1, 1, 0, 1, 0): 3, (0, 3, 0, 0, 0): -1}
    return {(0, 1, 0, 1, 1): 1, (0, 0, 0, 0, 3): 2, (2, 0, 0, 1, 0): 1, (1, 0, 0, 0, 2): -3}

def ts(d):
    f = cubic(d)
    rr = []
    for i, j in itertools.combinations_with_replacement(range(5), 2):
        for l in range(5):
            u = [0] * 5
            for k in (i, j, l):
                u[k] += 1
            c = f.get(tuple(u), 0) * (1 + (i != j)) * math.prod((math.factorial(a) for a in u))
            if c:
                rr.append((*ent(i, j), l, c))
    return rr

def constraints(K, ch, verbose=False, preset=None, forcing=None, keep=False):
    w = pow(95, ch, P)
    assert pow(w, 5, P) == 1
    wp = [pow(w, i, P) for i in range(5)]
    old = None
    rows = []
    off = 0
    states = {}
    pos = 0
    TTS = [ts(1), None, ts(2)]
    tm = time.monotonic()
    for j in reversed(range(int(os.environ.get('Q_CUT', '0')), K + 1)):
        J = mono(j)
        I = idx(j)
        U = idx(j + 1)
        L = len(J)
        fr = blocks(j - 5, ch)
        nn = off + len(fr) if preset is None else preset.shape[1]
        if nn == 0:
            continue
        C = {}
        for d in (0, 2):
            vals = np.zeros((L, nn), np.int16)
            if old is not None and off:
                ops = []
                for h, s, l, c in TTS[d]:
                    source = np.array([U[rot(tuple((u[k] + (k == l) for k in range(5))), -s)] for u in J])
                    scale = np.array([(u[l] + 1) * c * wp[s] for u in J], dtype=np.int32)
                    ops.append((h, source, scale))
                for st in range(0, off, 96):
                    en = min(off, st + 96)
                    cc = np.zeros((L, en - st), np.int32)
                    for h, source, scale in ops:
                        cc += scale[:, None] * old[h][source, st:en]
                    vals[:, st:en] = -(cc % P) * 51 % P
            if forcing is not None and j in forcing:
                contrib = np.zeros((L, nn), np.int32)
                for i1 in range(5):
                    for i2 in range(i1, 5):
                        h, ss = ent(i1, i2)
                        c = perturb(d, i1, i2)
                        sel = np.array([I[rot(u, -ss)] for u in J])
                        contrib += c * wp[ss] * forcing[j][h][sel].astype(np.int32)
                vals = (vals - 51 * (contrib % P)) % P
            C[d] = vals
        deg = j + 2
        U = idx(deg)
        U0 = np.zeros((len(U), nn), np.int16)
        terms = []
        sign = [1, 1, -1, 1, -1]
        for e in (0, 2):
            for i in range(5):
                other = (i + e) % 5
                coef = sign[i] if not e else sign[i] + sign[other]
                if not coef:
                    continue
                exp = tuple(((k == i) + (k == other) for k in range(5)))
                sel = np.array([I[rot(u, -i)] for u in J])
                dst = np.array([U[tuple((v + h for v, h in zip(u, exp)))] for u in J])
                U0[dst] += coef * wp[i] * C[e][sel] % P
                terms.append((exp, (1 if e == 0 else 3) * coef))
        bd = {u: -U0[uid] % P for u, uid in U.items() if u[0] == 0}
        div = [(e, c) for e, c in terms if e[0] == 0]
        lead = next((c for e, c in div if e[4] == 2))
        b0 = {}
        rem = []
        for u in sorted(bd, key=lambda t: -t[4]):
            if u[4] < 2:
                rem.append(bd[u] % P)
                continue
            t = tuple((x - 2 * (i == 4) for i, x in enumerate(u)))
            val = bd[u] % P * pow(lead, -1, P) % P
            b0[t] = val
            for e, c in div:
                if e[4] != 2:
                    bd[tuple((x + y for x, y in zip(t, e)))] -= c * val
        for s in (1, 2):
            for u in b0:
                if u[s] == 0:
                    rem.append((b0[u] - wp[s] * b0[rot(u, -s)]) % P)
        chunk = np.array(rem, dtype=np.uint8).reshape(-1, nn)
        rows.append(chunk if keep else chunk[np.any(chunk, axis=1)])
        B = np.zeros((L, nn), np.int16)
        for uid, u in enumerate(J):
            if min(u) == 0:
                s = u.index(0)
                B[uid] = wp[s] * b0[rot(u, -s)] % P
        for v, orb in enumerate(fr):
            for s, t in enumerate(orb):
                if preset is None:
                    B[I[tuple((k + 1 for k in t))], off + v] = wp[s]
                else:
                    B[I[tuple((k + 1 for k in t))]] = wp[s] * preset[pos + v] % P
        for e, c in terms:
            dst = np.array([U[tuple((v + h for v, h in zip(u, e)))] for u in J])
            U0[dst] += c * B
        e = (1, 1, 0, 0, 0)
        sel = np.array([U[tuple((v + h for v, h in zip(u, e)))] for u in J])
        old = [(C[0] + B) % P, -(U0[sel] % P) * 51 % P, (C[2] + 3 * B) % P]
        off = nn
        pos += len(fr)
        if preset is not None:
            states[j] = old
        if verbose:
            print(j, nn, sum(map(len, rows)), round(time.monotonic() - tm, 1), flush=True)
    out = np.zeros((sum(map(len, rows)), off), np.float32)
    r = 0
    for block in rows:
        out[r:r + len(block), :block.shape[1]] = block
        r += len(block)
    return (out, states) if preset is not None else out

def mod(A):
    r = A - np.rint(A * (1.0 / P)) * P
    return r + (r < 0) * P

def rank(A, panel=64, basis=False, basis_last=0):
    m, n = A.shape
    r = 0
    piv = []
    for cs in range(0, n, panel):
        ce = min(n, cs + panel)
        N = m - r
        X = A[r:, cs:ce].copy()
        L = np.zeros((N, ce - cs), np.float32)
        order = np.arange(N)
        rr = 0
        for j in range(ce - cs):
            hits = np.flatnonzero(X[rr:, j])
            if not len(hits):
                continue
            h = rr + hits[0]
            if h != rr:
                X[[rr, h]] = X[[h, rr]]
                L[[rr, h], :rr] = L[[h, rr], :rr]
                order[[rr, h]] = order[[h, rr]]
            inv = pow(int(X[rr, j]), -1, P)
            f = mod(X[rr + 1:, j] * inv)
            L[rr + 1:, rr] = f
            X[rr + 1:, j:] = mod(X[rr + 1:, j:] - f[:, None] * X[rr, j:])
            piv.append(cs + j)
            rr += 1
            if rr == N:
                break
        if ce < n and rr:
            for a in range(ce, n, 512):
                b = min(a + 512, n)
                V = A[r + order, a:b]
                for i in range(1, rr):
                    V[i] = mod(V[i] - L[i, :i] @ V[:i])
                V[rr:] = mod(V[rr:] - L[rr:, :rr] @ V[:rr])
                A[r:, a:b] = V
        A[r:r + rr, cs:ce] = X[:rr]
        r += rr
        if r == m:
            break
    if not basis:
        return r
    free = np.setdiff1d(np.arange(n), piv)
    free = free[free >= basis_last]
    X = np.zeros((n, len(free)), np.float32)
    X[free] = np.eye(len(free), dtype=np.float32)
    rhs = mod(-A[:r, free].copy(order='C')).astype(np.float32)
    for en in range(r, 0, -panel):
        st = max(0, en - panel)
        pp = piv[st:en]
        T = A[st:en, pp]
        for i in reversed(range(en - st)):
            row = rhs[st + i] if i + 1 == en - st else mod(rhs[st + i] - T[i, i + 1:] @ rhs[st + i + 1:en])
            rhs[st + i] = mod(row * pow(int(T[i, i]), -1, P))
        X[pp] = rhs[st:en]
        if st:
            rhs[:st] = mod(rhs[:st] - A[:st, pp] @ rhs[st:en])
    return X.astype(np.int16)

def perturb(d, i, j):
    return (2 if i != j else 1) * ((17 * (i + 1) * (j + 3) + 19 * d * (j + 1) + 7 * i * i + 11 * j * j + 2 * i * j * d + 19) % 13 - 6)

def prod(A, B):
    out = np.zeros((len(A), B.shape[1]), dtype=np.float32)
    for i in range(0, A.shape[1], 64):
        out = mod(out + A[:, i:i + 64].astype(np.float32) @ B[i:i + 64].astype(np.float32)).astype(np.float32)
    return out.astype(np.int16)
if __name__ == '__main__':
    if len(sys.argv) != 4:
        raise SystemExit('usage: OPENBLAS_NUM_THREADS=3 python quinary_deformation_rank.py CHARACTER ORDER DEPTH')
    K = int(sys.argv[2])
    ch = int(sys.argv[1])
    depth = int(sys.argv[3])
    tm = time.monotonic()
    A = constraints(K, ch, keep=True)
    mat = [A]
    N = A.shape[1]
    V = rank(A.copy(), basis=True)
    families = [[V]]
    print('base', K, ch, V.shape[1], time.monotonic() - tm, flush=True)
    for k in range(1, depth + 1):
        states = None
        for block in families[-1]:
            rem, newstates = constraints(K, ch, preset=block, forcing=states, keep=True)
            assert not np.any(rem)
            states = newstates
        D, _ = constraints(K, ch, preset=np.zeros_like(block), forcing=states, keep=True)
        del states, newstates
        st = sum((a.shape[1] for a in mat))
        mat.append(D)
        W = rank(np.column_stack(mat), basis=True, basis_last=st)
        count = W.shape[1]
        sequence = [np.zeros((N, count), dtype=np.int16) for _ in range(k + 1)]
        sequence[k] = W[:N]
        pos = N
        for j, fam in enumerate(families):
            nc = fam[0].shape[1]
            v = W[pos:pos + nc]
            pos += nc
            for ci, block in enumerate(fam):
                a = k - 1 - j + ci
                sequence[a] = (sequence[a] + prod(block, v)) % P
        families.append(sequence)
        print('ADIC', k, K, ch, count, time.monotonic() - tm, flush=True)
        if count == (464 if ch == 0 else 459):
            break
