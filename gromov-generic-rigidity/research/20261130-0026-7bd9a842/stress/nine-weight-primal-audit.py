"""Independently construct measured ordinary gradients for the (6,19) nine-weight graph."""
from functools import lru_cache
from itertools import combinations,combinations_with_replacement
from pathlib import Path
from subprocess import run
import sys,random
import numpy as np
P=97
weights=[(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)]
pairs=list(combinations_with_replacement(range(6),2))
opposites={(0,3),(1,4),(2,5)}
def wt(u):return tuple(sum(a*w[j] for a,w in zip(u,weights))%3 for j in range(2))
def add(a,b):return tuple((x+y)%3 for x,y in zip(a,b))
def sub(a,b):return tuple((x-y)%3 for x,y in zip(a,b))
@lru_cache(None)
def mon(d,w):
    return sorted(u for k in combinations_with_replacement(range(6),d)
                  if wt(u:=tuple(k.count(i) for i in range(6)))==w)
def raw_model():
    tri=[{0,2,4},{1,3,5}];constants=(3,5,7,-1,-3,11)
    zero=(0,)*6
    poly={};linear=[]
    for i,j in combinations(range(6),2):
        wij=add(weights[i],weights[j]);S={}
        u=list(zero);u[i]+=1;u[j]+=1;S[tuple(u)]=1
        for t in tri:
            if {i,j}<=t:
                k=next(iter(t-{i,j}));u=list(zero);u[k]=2;S[tuple(u)]=-constants[k]
        for d in (3,4):
            rng=random.Random(58302+10000*d+100*i+j)
            for u in mon(d,wij):S[u]=rng.choice((-7,-5,-3,-1,1,3,5,7))
        poly[i,j]=S
        if (i,j) not in opposites:linear.append((wij,S))
    combined={}
    for edge in sorted(opposites):
        for u,c in poly[edge].items():combined[u]=combined.get(u,0)+c
    linear.append(((0,0),combined))
    return linear
def check(K,cut,w,folder):
    normalgraph=raw_model();ds=range(cut,K+1)
    rows=[(d,ij,u) for d in ds for ij in pairs for u in mon(d,sub(w,add(weights[ij[0]],weights[ij[1]])))]
    loc={slot:k for k,slot in enumerate(rows)}
    v=[(i,d,u) for d in ds for i in range(6) for u in mon(d+1,sub(w,weights[i]))]
    b=[(s,d,u) for d in ds for s,(ws,S) in enumerate(normalgraph) for u in mon(d,sub(w,ws))]
    A=np.zeros((len(v)+len(b),len(rows)),np.uint8)
    for col,(i,d,u) in enumerate(v):
        for j,m in enumerate(u):
            if m:
                x=list(u);x[j]-=1
                A[col,loc[d,tuple(sorted((i,j))),tuple(x)]]=m*(1+(i==j))
    for col,(s,d,u) in enumerate(b,len(v)):
        for x,co in normalgraph[s][1].items():
            k=sum(x)+d-2
            if k>K:continue
            for i,j in pairs:
                mult=x[i]*(x[j]-(i==j))
                if mult:
                    y=[a+z for a,z in zip(u,x)];y[i]-=1;y[j]-=1
                    col_y=loc[k,(i,j),tuple(y)]
                    A[col,col_y]=(int(A[col,col_y])+co*mult)%P
    suffix=f'{w[0]}{w[1]}';a=folder/f'nine-{suffix}.bin';o=folder/f'nine-{suffix}.ker'
    A.tofile(a)
    print('weight',w,'shape',A.shape,flush=True)
    run([folder/'kernel97',a,*map(str,A.shape),o],check=True)
    ker=np.fromfile(o,np.uint8).reshape(-1,len(rows))
    for col in range(0,len(A),256):
        if np.any(ker.astype(np.int32)@A[col:col+256].astype(np.int32).T%P):
            raise ArithmeticError('raw primal residual')
if __name__=='__main__':
    check(int(sys.argv[1]),int(sys.argv[2]),tuple(map(int,sys.argv[3])),Path(sys.argv[4]))
