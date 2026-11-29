"""Finite-field five-cycle adjoint certificate. Set Q_CUT=3 for fixed map two-jets.
See quinary-first-order.md for the complete interpretation and conventions.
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

def edgeweight(d):
    return (0, 1, 3)[d]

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

def constraints(K, ch, verbose=False):
    w = pow(95, ch, P)
    assert pow(w, 5, P) == 1
    wp = [pow(w, i, P) for i in range(5)]
    old = None
    rows = []
    off = 0
    TTS = [None, ts(1), ts(2)]
    tm = time.monotonic()
    for j in reversed(range(int(os.environ.get('Q_CUT', '0')), K + 1)):
        J = mono(j)
        I = idx(j)
        U = idx(j + 1)
        L = len(J)
        fr = blocks(j - 5, ch)
        nn = off + len(fr)
        if nn == 0:
            continue
        C = [None]
        for d in (1, 2):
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
            C.append(vals)
        U0 = np.zeros((len(mono(j + 1)), nn), np.int16)
        for l in range(1, 5):
            d, s = ent(0, l)
            sel = np.array([I[rot(u, -s)] for u in J])
            U0[shp(j, l)] += wp[s] * C[d][sel] % P
        bd = {u: -U0[uid] % P for u, uid in U.items() if u[0] == 0}
        b0 = {}
        rem = []
        for u in sorted(bd, key=lambda t: -t[4]):
            if u[4] == 0:
                rem.append(bd[u] % P)
                continue
            t = list(u)
            t[4] -= 1
            t = tuple(t)
            val = bd[u] % P * pow(edgeweight(ent(0, 4)[0]), -1, P) % P
            b0[t] = val
            for h in range(1, 4):
                v = list(t)
                v[h] += 1
                bd[tuple(v)] -= edgeweight(ent(0, h)[0]) * val
        for s in (1, 2):
            for u in b0:
                if u[s] == 0:
                    rem.append((b0[u] - wp[s] * b0[rot(u, -s)]) % P)
        chunk = np.array(rem, dtype=np.uint8).reshape(-1, nn)
        rows.append(chunk[np.any(chunk, axis=1)])
        B = np.zeros((L, nn), np.int16)
        for uid, u in enumerate(J):
            if min(u) == 0:
                s = u.index(0)
                B[uid] = wp[s] * b0[rot(u, -s)] % P
        for v, orb in enumerate(fr):
            for s, t in enumerate(orb):
                B[I[tuple((k + 1 for k in t))], off + v] = wp[s]
        Z = U0[shp(j, 0)].copy()
        for l in range(1, 5):
            dst = []
            src = []
            for qi, u in enumerate(J):
                if u[l]:
                    v = list(u)
                    v[0] += 1
                    v[l] -= 1
                    dst.append(qi)
                    src.append(I[tuple(v)])
            if dst:
                Z[np.array(dst)] += edgeweight(ent(0, l)[0]) * B[np.array(src)]
        old = [-Z % P, (C[1] + edgeweight(1) * B) % P, (C[2] + edgeweight(2) * B) % P]
        off = nn
        if verbose:
            print(j, nn, sum(map(len, rows)), round(time.monotonic() - tm, 1), flush=True)
    out = np.zeros((sum(map(len, rows)), off), np.float32)
    r = 0
    for block in rows:
        out[r:r + len(block), :block.shape[1]] = block
        r += len(block)
    return out

def mod(A):
    r = A - np.rint(A * (1.0 / P)) * P
    return r + (r < 0) * P

def rank(A, panel=64):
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
        r += rr
        if r == m:
            break
    return r
if __name__ == '__main__':
    if len(sys.argv) < 3:
        raise SystemExit('usage: Q_CUT=3 OPENBLAS_NUM_THREADS=2 python quinary_cyclic_rank.py CHARACTER ORDER [ORDER ...]')
    for k in map(int, sys.argv[2:]):
        st = time.monotonic()
        A = constraints(k, int(sys.argv[1]), 'Q_VERBOSE' in os.environ)
        t = time.monotonic()
        rr = rank(A)
        print(k, sys.argv[1], A.shape, A.shape[1] - rr, round(t - st, 1), round(time.monotonic() - t, 1), flush=True)
