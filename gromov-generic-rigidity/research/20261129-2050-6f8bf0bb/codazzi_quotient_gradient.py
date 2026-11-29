"""Compute Hilbert dimensions and gradient ranks over F_101; Python 3 + numpy."""
from itertools import combinations_with_replacement
from functools import lru_cache
import sys
import numpy as np

P = 101

@lru_cache(None)
def basis(k,t):
    return list(combinations_with_replacement(range(k),t))

def echelon(a):
    a = a.copy()
    piv = []
    for col in range(a.shape[1]):
        row = len(piv)
        nz = np.flatnonzero(a[row:,col])
        if not len(nz):
            continue
        j = row + nz[0]
        a[[row,j]] = a[[j,row]]
        a[row,col:] = a[row,col:] * pow(int(a[row,col]),-1,P) % P
        mask = np.flatnonzero(a[row+1:,col]) + row+1
        a[mask,col:] = (a[mask,col:] - a[mask,col,None]*a[row,col:]) % P
        piv.append(col)
    return a[:len(piv)], np.array(piv, dtype=int)

def quotient(k,t,Q):
    mons = basis(k,t)
    idx = {z:i for i,z in enumerate(mons)}
    factors = basis(k,t-2) if t>=2 else []
    rel = np.zeros((len(factors)*len(Q),len(mons)),dtype=np.int32)
    for j,z in enumerate(factors):
        cols = [idx[tuple(sorted(z+b))] for b in basis(k,2)]
        rel[j*len(Q):(j+1)*len(Q),cols] = Q
    rows,piv = echelon(rel)
    free = np.setdiff1d(np.arange(len(mons)),piv)
    reduce = np.zeros((len(mons),len(free)),dtype=np.int32)
    reduce[free] = np.eye(len(free),dtype=np.int32)
    for j in reversed(range(len(piv))):
        reduce[piv[j]] = -(rows[j] @ reduce) % P
    return [mons[j] for j in free], reduce

def verify(k,m):
    rng = np.random.Generator(np.random.PCG64(20261129 + 100*k + m))
    Q = rng.integers(0,P,(m,len(basis(k,2))),dtype=np.int32)
    grad = np.zeros((k,m,k),dtype=np.int32)
    for col,(a,b) in enumerate(basis(k,2)):
        grad[a,:,b] += Q[:,col]
        grad[b,:,a] += Q[:,col]
    qs = [quotient(k,t,Q) for t in range(5)]
    print(k,m,'Hilbert',[len(free) for free,_ in qs],flush=True)
    for t in range(4):
        free = qs[t][0]
        nxt,red = qs[t+1]
        idx = {z:i for i,z in enumerate(basis(k,t+1))}
        products = [[idx[tuple(sorted(z+(i,)))] for i in range(k)] for z in free]
        mats = [(g @ red[products]).transpose(2,1,0).reshape(len(nxt),-1) for g in grad]
        matrix = np.vstack(mats) % P
        _,piv = echelon(matrix)
        print(t,matrix.shape,len(piv),flush=True)
        assert len(piv)==matrix.shape[1]

if __name__=='__main__':
    for arg in sys.argv[1:] or ['9,10','10,10','9,9','10,11']:
        verify(*map(int,arg.split(',')))
