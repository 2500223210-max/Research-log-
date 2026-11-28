"""Exact finite-field ranks of the Bianchi map for the normal Ricci defect."""
import itertools
import math
import sys
import numpy as np


def bianchi(n, seed=59231, prime=1009):
    edges = list(itertools.combinations(range(n), 2))
    q = len(edges)
    normals = list(itertools.combinations(range(q), 2))
    triples = list(itertools.combinations(range(n), 3))
    rowtypes = [(i,j,k,l) for i,j,k in triples for l in range(n) if l <= k]
    # For each four distinct indices the omitted equation has the greatest as
    # its free last index. The full alternation is zero because h is symmetric.
    assert len(rowtypes) == len(normals)
    rng = np.random.default_rng(seed)
    h = rng.integers(0, prime, (q,n,n), dtype=np.int64)
    h = (h + h.transpose(0,2,1)) % prime
    rowdim = len(normals)
    matsize = rowdim*q
    a = np.zeros((matsize, matsize), dtype=np.int32)
    for colgroup, (alpha,beta) in enumerate(normals):
        for row, (i,j,k,l) in enumerate(rowtypes):
            for u,v,w,sign in ((i,j,k,1),(j,k,i,1),(i,k,j,-1)):
                col = q*colgroup + edges.index((u,v))
                a[alpha*rowdim+row,col] = sign*h[beta,w,l]
                a[beta*rowdim+row,col] = -sign*h[alpha,w,l]
    # Eliminate in moderate-length row tiles, over a small prime field.
    a %= prime
    rank = 0
    determinant = 1
    for col in range(matsize):
        choices = np.flatnonzero(a[rank:,col])
        if not choices.size:
            determinant = 0
            continue
        pivot = rank + choices[0]
        if pivot != rank:
            a[[rank,pivot]] = a[[pivot,rank]]
            determinant = (-determinant) % prime
        value = int(a[rank,col])
        determinant = determinant*value % prime
        inv = pow(value,-1,prime)
        row = a[rank,col:].copy()
        for first in range(rank+1,matsize,48):
            sl = slice(first, min(first+48,matsize))
            factors = (a[sl,col]*inv) % prime
            if np.any(factors):
                a[sl,col:] = (a[sl,col:] - factors[:,None]*row) % prime
        rank += 1
    return matsize, rank, determinant


if __name__ == '__main__':
    for n in (map(int,sys.argv[1:]) if len(sys.argv)>1 else range(3,7)):
        print(n, bianchi(n), flush=True)
