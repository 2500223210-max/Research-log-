"""Maximal ordinary Gauss rank on the squarefree quotient, split by residue.
Run with OPENBLAS_NUM_THREADS=3 python gauss_graded_rank.py [dimensions...].
"""
import numpy as np, itertools, math, sys, time
from quinary_deformation_rank import rank
P = 101

def check(n):
    tim = time.monotonic()
    pairs = list(itertools.combinations(range(n), 2))
    d2 = [[] for _ in range(n)]
    d4 = [[] for _ in range(n)]
    eid = {}
    for e in pairs:
        w = sum(e) % n
        eid[e] = len(d2[w])
        d2[w].append(e)
    for u in itertools.combinations(range(n), 4):
        d4[sum(u) % n].append(u)
    dims = np.array(list(map(len, d2)))
    targets = np.array(list(map(len, d4)))
    r = (math.isqrt(1 + 8 * (n * n * (n * n - 1) // 12)) - 1) // 2
    p = n * (n + 1) // 2
    g = p - r - n
    rs = np.random.default_rng(20005 + n)
    weights = np.arange(n)
    best = None
    for attempt in range(900):
        m = np.full(n, g // n)
        m[rs.choice(n, size=g % n, replace=False)] += 1
        caps = np.array([sum(m * dims[(w - weights) % n]) - (sum(m * m[(w - weights) % n]) - sum(m[2 * weights % n == w])) // 2 for w in range(n)])
        lo = min(caps - targets)
        if best is None or lo > best[0]:
            best = (lo, m.copy())
        if lo >= 0:
            break
    lo, m = best
    if lo < 0:
        return (r, ('weight obstruction', lo))
    Q = [rs.integers(1, P, size=(m[w], len(d2[w])), dtype=np.int16) for w in range(n)]
    slack = 0
    bad = []
    for w in range(n):
        offsets = np.cumsum([0] + [int(m[t] * dims[(w - t) % n]) for t in range(n)])
        A = np.zeros((len(d4[w]), offsets[-1]), dtype=np.float32)
        for row, u in enumerate(d4[w]):
            for ix, jx in itertools.combinations(range(4), 2):
                e = (u[ix], u[jx])
                f = tuple((u[i] for i in range(4) if i not in (ix, jx)))
                t = sum(f) % n
                d = offsets[t] + eid[e]
                A[row, d:d + m[t] * dims[sum(e) % n]:dims[sum(e) % n]] = Q[t][:, eid[f]]
        rr = rank(A)
        if rr < len(A):
            bad.append((w, len(A) - rr))
    return (r, 'full' if not bad else bad, round(time.monotonic() - tim, 1))
if __name__ == '__main__':
    for x in map(int, sys.argv[1:]) if len(sys.argv) > 1 else range(13, 39):
        result = check(x)
        print(x, result, flush=True)
        assert result[1] == 'full'
