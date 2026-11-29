"""Gauss pairing and four-slot amplification, over F_101. Runs in minutes.
"""
import numpy as np, itertools, sys, math
from quinary_deformation_rank import rank
P = 101

def seed(b, s, a):
    rng = np.random.default_rng(96159)
    T = []
    for i in range(s + a):
        X = rng.integers(0, P, size=(b, b), dtype=np.int32)
        row = (X + X.T if i < s else X - X.T) % P
        T.append(row)
    return np.array(T)

def trial(b, s, a):
    T = seed(b, s, a)
    words = list(itertools.product(range(b), repeat=4))
    orb = []
    avail = set(words)
    for v in words:
        if v not in avail:
            continue
        ro = [v[i:] + v[:i] for i in range(4)]
        distinct = list(dict.fromkeys(ro))
        orb.append(distinct)
        avail.difference_update(distinct)
    for ch in range(4):
        omega = pow(10, ch, P)
        use = [o for o in orb if pow(omega, len(o), P) == 1]
        slots = s + a
        cols = 2 * b * b * slots
        A = np.zeros((len(use), cols), dtype=np.float32)
        for rot in range(4):
            ids = np.array([i for i, o in enumerate(use) if rot < len(o)])
            V = np.array([use[i][rot] for i in ids])
            w = pow(omega, rot, P)
            for ix, (j, k, l) in enumerate([(1, 2, 3), (2, 1, 3)]):
                col = ((ix * b * b + V[:, k] * b + V[:, l]) * slots)[:, None] + np.arange(slots)[None, :]
                A[ids[:, None], col] += w * T[:, V[:, 0], V[:, j]].T
        result = rank(A % P)
        print((b, s, a, ch), len(use), result, flush=True)
        assert result == len(use)

def small(n):
    p = n * (n + 1) // 2
    rm = n * n * (n * n - 1) // 12
    r = (math.isqrt(1 + 8 * rm) - 1) // 2
    d = p - r - n
    rng = np.random.default_rng(2026)
    pairs = list(itertools.combinations(range(n), 2))
    rows = list(itertools.combinations(range(n), 4))
    D = {pair: i for i, pair in enumerate(pairs)}
    Q = rng.integers(1, 101, size=(d, len(pairs)))
    M = np.zeros((len(rows), d, len(pairs)), dtype=np.int64)
    for m, u in enumerate(rows):
        for e in itertools.combinations(u, 2):
            M[m, :, D[e]] = Q[:, D[tuple(sorted(set(u) - set(e)))]]
    rr = rank(M.reshape(len(rows), -1).astype(np.float32))
    print(n, r, d, len(rows), rr, flush=True)
    assert rr == len(rows)
if __name__ == '__main__':
    for n in range(6, 13):
        small(n)
    for cfg in [(6, 7, 1), (8, 11, 3), (9, 13, 4), (10, 15, 5), (12, 20, 8)]:
        trial(*cfg)
