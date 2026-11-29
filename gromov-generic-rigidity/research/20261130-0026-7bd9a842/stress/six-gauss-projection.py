"""General 6-variable, 13-normal Gauss fiber surjects onto restricted-plane tangent."""
from itertools import combinations,combinations_with_replacement
import numpy as np
P=101;n=6;r=13
pairs=list(combinations_with_replacement(range(n),2))
edges=list(combinations(range(n),2))
curv=list(combinations_with_replacement(edges,2))
def reduce(a):
    a=a.copy().astype(np.int32)%P
    piv=[]
    for c in range(a.shape[1]):
        i=len(piv);nz=np.flatnonzero(a[i:,c])
        if not len(nz):continue
        k=i+nz[0];a[[i,k]]=a[[k,i]]
        a[i]=a[i]*pow(int(a[i,c]),-1,P)%P
        fac=a[:,c].copy();fac[i]=0
        a=(a-fac[:,None]*a[i])%P;piv.append(c)
        if len(piv)==len(a):break
    return a,piv
h=np.random.default_rng(209).integers(0,P,(r,len(pairs)))
ht=np.zeros((r,n,n),int)
for t,(i,j) in enumerate(pairs):ht[:,i,j]=ht[:,j,i]=h[:,t]
T=[t for t,ij in enumerate(pairs) if ij[1]<5]
A,pivs=reduce(h[:,T]);free=sorted(set(range(15))-set(pivs))
Q=np.zeros((15,2),np.int32);Q[pivs]=-A[:len(pivs),free];Q[free]=np.eye(2,dtype=int)
G=np.zeros((len(curv),r*len(pairs)),np.int32);D=np.zeros((2*r,r*len(pairs)),np.int32)
for s in range(r):
    for t,(i,j) in enumerate(pairs):
        Z=np.zeros((n,n),int);Z[i,j]=Z[j,i]=1
        for a,((i,j),(k,l)) in enumerate(curv):
            G[a,s*len(pairs)+t]=Z[i,k]*ht[s,j,l]+ht[s,i,k]*Z[j,l]-Z[i,l]*ht[s,j,k]-ht[s,i,l]*Z[j,k]
        if t in T:D[2*s:2*s+2,s*len(pairs)+t]=Q[T.index(t)]
print(len(reduce(G)[1]),len(reduce(np.vstack([G,D]))[1]),flush=True)
