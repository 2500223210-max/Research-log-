"""Ordinary ternary metric Jacobian at a specified graph; no divided-difference equations."""
from itertools import combinations_with_replacement
from math import factorial,prod
import numpy as np

pairs=list(combinations_with_replacement(range(3),2))
directions=[(1,1,1),(-1,1,1),(1,-1,1),(1,1,-1)]
def mons(k):
    return [(i,j,d-i-j) for d in range(k+1) for i in range(d+1) for j in range(d-i+1)]

F=[{} for i in range(5)]
for i in range(3):
    e=[0]*3;e[i]=1;F[i][tuple(e)]=1
    e[i]=2;F[3][tuple(e)]=1;F[4][tuple(e)]=i+1
state=59173
for t in (3,4):
    for a in mons(4):
        if sum(a)<3:continue
        state=state*48271%2147483647;F[t][a]=state%19-9

def jac(K):
    outputs=mons(K);oi={a:i for i,a in enumerate(outputs)};inputs=mons(K+1)
    A=np.zeros((6*len(outputs),5*len(inputs)),np.int32)
    for h,b in enumerate(inputs):
        for c,g in enumerate(F):
            for l,(i,j) in enumerate(pairs):
                for a,z in g.items():
                    v=z*(a[i]*b[j]+a[j]*b[i])
                    if not v:continue
                    u=[x+y for x,y in zip(a,b)];u[i]-=1;u[j]-=1
                    if sum(u)<=K:A[l*len(outputs)+oi[tuple(u)],5*h+c]+=v
    return A

def kernel(A,p):
    M=A%p
    row=0;piv=[]
    for i in range(M.shape[1]):
        ids=np.flatnonzero(M[row:,i])
        if not len(ids):continue
        j=row+ids[0];M[[row,j]]=M[[j,row]]
        M[row]=(M[row]*pow(int(M[row,i]),-1,p))%p
        v=M[:,i].copy();v[row]=0
        nz=np.flatnonzero(v)
        M[nz]=(M[nz]-v[nz,None]*M[row])%p
        piv.append(i);row+=1
        if row==len(M):break
    free=np.setdiff1d(np.arange(M.shape[1]),piv)
    if len(free):print('free columns (0 based):',free.tolist())
    Z=np.zeros((len(free),M.shape[1]),np.int32);Z[:,free]=np.eye(len(free),dtype=np.int32)
    Z[:,piv]=-M[:row,free].T%p
    assert not np.any((A@Z.T)%p)
    return Z

for K in (6,7):
    A=jac(K)
    for p in (101,103):
        Z=kernel(A.T,p)
        print('K,p,shape,left corank',K,p,A.shape,len(Z),flush=True)
        if K<7 or not len(Z):continue
        U=mons(K)
        for xi in directions:
            top=np.array([factorial(K)//prod(factorial(b) for b in a)*prod(x**b for x,b in zip(xi,a))
                          if sum(a)==K else 0 for a in U])
            vals=(Z.reshape(len(Z),6,len(U))@top)%p
            gold=np.array([1,2*xi[0]*xi[1],-4*xi[0]*xi[2],-2,2*xi[1]*xi[2],1])
            assert np.array_equal(vals,vals[:,0,None]*gold%p)
            print('xi, conormal scalars',xi,vals[:,0].tolist())
