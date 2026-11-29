"""Finite field (97), cyclic coordinate conventions, and checked panel elimination.

The panel update follows 2050/quinary_cyclic_rank.py (095f545cb46bb0dd6b5da3ee1f5fde5981426e72).
Full echelon panels are retained for substitution. layers.nullspace checks every resulting original row.
"""
from functools import lru_cache
import numpy as np
P=97
n=6

@lru_cache(None)
def mono(d, n=6):
    if d < 0:
        return ()
    if n == 1:
        return ((d,),)
    return tuple(((i, *u) for i in range(d + 1) for u in mono(d - i, n - 1)))

def rot(u, s):
    s %= n
    return u[-s:] + u[:-s] if s else u

def ent(i, j):
    d = (j - i) % n
    if 2*d == n:
        return d, min(i,j)
    return (d, i) if 2*d < n else (n-d,j)

def mod(A):
    r = A - np.rint(A * (1.0 / P)) * P
    return r + (r < 0) * P

def echelon(A, panel=64):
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
        A[r:,cs:ce] = X
        r += rr
        if r == m:
            break
    return piv

def kernel(rows):
    """Free identity rows and pivot rows of the exact finite-field kernel."""
    a = rows.astype(np.float32)
    pivots = echelon(a)
    free = sorted(set(range(rows.shape[1])).difference(pivots))
    r = len(pivots)
    rhs = mod(-a[:r,free])
    # Back substitution in panels keeps integer dot products below 2**24.
    for end in range(r,0,-64):
        start = max(0,end-64)
        for i in range(end-1,start-1,-1):
            if i+1<end:
                rhs[i] = mod(rhs[i]-a[i,pivots[i+1:end]] @ rhs[i+1:end])
            rhs[i] = mod(rhs[i]*pow(int(a[i,pivots[i]]),-1,P))
        if start:
            rhs[:start] = mod(rhs[:start]-a[:start,pivots[start:end]] @ rhs[start:end])
    return pivots,free,rhs
