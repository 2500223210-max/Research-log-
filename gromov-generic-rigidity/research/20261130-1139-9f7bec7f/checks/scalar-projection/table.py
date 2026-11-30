"""Centered Taylor constraints on every squarefree set, computed over two primes."""
from functools import lru_cache
from itertools import combinations
from math import comb
import argparse
import numpy as np


def rank(matrix, p):
    a=(matrix%p).astype(np.int64)
    r=0
    for j in range(a.shape[1]):
        nz=np.flatnonzero(a[r:,j])
        if not nz.size:
            continue
        i=r+int(nz[0])
        a[[r,i]]=a[[i,r]]
        if r+1<a.shape[0]:
            factors=a[r+1:,j]*pow(int(a[r,j]),-1,p)%p
            use=np.flatnonzero(factors)
            if use.size:
                indices=r+1+use
                a[indices,j:]=(a[indices,j:]-factors[use,None]*a[r,j:])%p
        r+=1
        if r==a.shape[0]:
            break
    return r


def center(n,D):
    A,B=n-2,n-1
    weights={(i,j):2 for i,j in combinations(range(A),2)}
    weights.update({(i,A):-1 for i in range(A)})
    weights[A,B]=1
    cols=sorted([s for s in range(1<<n) if s.bit_count()<=D],key=lambda s:(s.bit_count(),s))
    rows=[s for s in cols if s.bit_count()<=D-2]
    index={s:i for i,s in enumerate(rows)}
    matrix=np.zeros((len(rows),len(cols)),dtype=np.int16)
    for j,s in enumerate(cols):
        for (u,v),w in weights.items():
            i,k=1<<u,1<<v
            if (s&i) and (s&k):
                for t in (s,s^i,s^k,s^i^k):
                    if t in index:
                        matrix[index[t],j]+=w
    nlow=sum(s.bit_count()<=3 for s in cols)
    return matrix, nlow


if __name__=='__main__':
    opts=argparse.ArgumentParser()
    opts.add_argument('--max-n',type=int,default=10)
    nmax=opts.parse_args().max_n
    print('n D affine full_kernel projected_3 excess rank rank_high')
    for n in range(4,nmax+1):
        for D in range(3,n):
            mat,nlow=center(n,D)
            rows=[]
            for p in (1009,1013):
                r=rank(mat,p)
                h=rank(mat[:,nlow:],p)
                rows.append((mat.shape[1]-r,nlow-r+h,r,h))
            assert rows[0]==rows[1]
            d,j,r,h=rows[0]
            aff=comb(n+1,2)
            assert (j>aff) == (D<n-1)
            print(n,D,aff,d,j,j-aff,r,h,flush=True)
