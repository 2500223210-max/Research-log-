"""Ternary polynomial linearized metric map on normal variations, via Saint-Venant."""
from itertools import combinations_with_replacement
import random
import numpy as np


def monomials(d):
    return [(i,j,d-i-j) for i in range(d+1) for j in range(d-i+1)]


def reduced_rank(matrix, prime=1009):
    a = matrix.copy() % prime
    i = 0
    for j in range(a.shape[1]):
        pivots = np.flatnonzero(a[i:, j])
        if not len(pivots):
            continue
        pivot = i + pivots[0]
        a[[i,pivot]] = a[[pivot,i]]
        a[i] = (a[i] * pow(int(a[i,j]), -1, prime)) % prime
        a[i+1:] = (a[i+1:] - a[i+1:,j:j+1] * a[i]) % prime
        i += 1
    return i


def differential(last_degree):
    rng = random.Random(7429)
    forms = [{a:rng.randrange(1009) for d in range(2,last_degree+1)
              for a in monomials(d)} for normal in range(2)]
    columns = [(normal,a) for d in range(2,last_degree+1)
               for normal in range(2) for a in monomials(d)]
    edges = [(0,1),(0,2),(1,2)]
    sections = list(combinations_with_replacement(edges,2))
    rows = [(s,a) for d in range(last_degree-1) for a in monomials(d)
            for s in sections]
    row_number = {row:i for i,row in enumerate(rows)}
    a = np.zeros((len(rows),len(columns)),dtype=np.int64)
    for col,(normal,ex) in enumerate(columns):
        for fex,fco in forms[normal].items():
            if sum(ex) + sum(fex) > last_degree + 2:
                continue
            for section in sections:
                (i,j),(k,l) = section
                # L(Hess F w) = combination of contractions (Hess F) (Hess w);
                # third derivatives cancel by the alternating curvature indices.
                terms = [(i,k,j,l,1),(j,l,i,k,1),(i,l,j,k,-1),(j,k,i,l,-1)]
                for u,v,w,z,sign in terms:
                    co = fco * fex[u]*(fex[v]-(u==v))*ex[w]*(ex[z]-(w==z))
                    if not co:
                        continue
                    dst = [e+g for e,g in zip(ex,fex)]
                    for h in (u,v,w,z): dst[h] -= 1
                    a[row_number[(section,tuple(dst))],col] += sign*co
    return a, columns


if __name__ == '__main__':
    for degree in range(3,8):
        matrix, cols = differential(degree)
        print(degree, len(cols), reduced_rank(matrix), reduced_rank(matrix[:,12:]), flush=True)
