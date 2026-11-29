"""Rank of the ternary graph strain with the endpoint two-jet fixed (section only)."""
import argparse
import itertools
import random

import numpy as np

def powers(degree):
    return [(a,b,degree-a-b) for a in range(degree+1) for b in range(degree-a+1)]
def add(a,b):
    return tuple(x+y for x,y in zip(a,b))
def drop(alpha,i):
    row=list(alpha)
    row[i]-=1
    return tuple(row)
def matrix(m,seed,prime):
    rng=random.Random(seed)
    a3=[a for k in range(3,m+1) for a in powers(k)]
    pairs=list(itertools.combinations_with_replacement(range(3),2))
    rows={(ij,d):i for i,(ij,d) in enumerate(itertools.product(pairs,a3))}
    tang=[(k,a) for k in range(3) for s in range(4,m+2) for a in powers(s)]
    norm=[(j,a) for j in range(2) for a in a3]
    M=np.zeros((len(rows),len(tang)+len(norm)),dtype=np.int64)
    for col,(k,a) in enumerate(tang):
        for i,j in pairs:
            for x,y in ((i,j),(j,i)):
                if y==k and a[x]:
                    M[rows[((i,j),drop(a,x))],col]+=a[x]
    # Choose common lower coefficients for all truncation orders.
    F=[{},{}]
    for s in range(2,m):
        for a in powers(s):
            for j in range(2):
                F[j][a]=rng.randrange(prime)
    for aidx,(j,b) in enumerate(norm,len(tang)):
        for a,weight in F[j].items():
            if sum(a)+sum(b)-2>m: continue
            for i,k in pairs:
                mult=a[i]*(a[k]-int(i==k))
                if mult:
                    key=((i,k),add(drop(drop(a,i),k),b))
                    M[rows[key],aidx]-=2*mult*weight
    return M%prime
def modular_rank(data,prime):
    A=data.copy(); m,n=A.shape; rank=0
    for col in range(n):
        ids=np.flatnonzero(A[rank:,col])
        if len(ids)==0: continue
        i=rank+ids[0]
        A[[rank,i]]=A[[i,rank]]
        A[rank,col:]=A[rank,col:]*pow(int(A[rank,col]),-1,prime)%prime
        A[rank+1:,col:]=(A[rank+1:,col:]-A[rank+1:,col,None]*A[rank,col:])%prime
        rank+=1
        if rank==m: break
    return rank
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--max-order',type=int,default=7)
    p.add_argument('--prime',type=int,default=101)
    p.add_argument('--seed',type=int,default=734509)
    args=p.parse_args()
    for m in range(3,args.max_order+1):
        A=matrix(m,args.seed,args.prime)
        rank=modular_rank(A,args.prime)
        print(m,*A.shape,rank,'cokernel',A.shape[0]-rank,'nullity',A.shape[1]-rank)

