"""Direct small Jacobian-adjoint check, independent of the B/differential recurrence."""
from itertools import combinations_with_replacement
import math
import numpy as np
import sys
import layers as solver
m=solver.m
P=m.P
pairs=list(combinations_with_replacement(range(6),2))

def direct(K,w,kind):
    keys=[(d,i,j,u) for d in range(3,K+1) for i,j in pairs for u in m.basis(d,m.sub(w,i,j))]
    index={v:i for i,v in enumerate(keys)}
    rows=[]
    for d in range(3,K+1):
        for i in range(6):
            for u in m.basis(d+1,m.sub(w,i)):
                row={}
                for k,power in enumerate(u):
                    if power:
                        a,b=sorted((i,k))
                        row[index[d,a,b,m.shift(u,k,-1)]]=1
                rows.append(row)
        for i,j in pairs:
            if i==j or (i,j)==(0,3):
                continue
            list_edges=[(i,j,1)]+([(0,3,-1)] if j-i==3 else [])
            for u in m.basis(d,m.sub(w,i,j)):
                row={}
                for a,b,sign in list_edges:
                    row[index[d,a,b,u]]=2*sign
                    if kind==0 or d==K or (kind==1 and b-a!=3):
                        continue
                    direction,turn=m.ff.ent(a,b)
                    for seed,coef in m.cubic(direction).items():
                        exp=m.ff.rot(seed,turn)
                        for x,y in pairs:
                            rem=list(exp)
                            derivative=rem[x];rem[x]-=1
                            derivative*=rem[y];rem[y]-=1
                            if not derivative:
                                continue
                            l=rem.index(1)
                            k=index[d+1,x,y,m.shift(u,l,1)]
                            val=sign*coef*derivative*(1+(x!=y))*(u[l]+1)
                            row[k]=row.get(k,0)+val
                rows.append(row)
    a=np.zeros((len(rows),len(keys)),dtype=np.int32)
    for i,row in enumerate(rows):
        for j,v in row.items():
            a[i,j]=v%P
    rank=0
    # Direct exact integer forward elimination, with no character-basis lifting.
    for j in range(a.shape[1]):
        hits=np.flatnonzero(a[rank:,j])
        if not len(hits):
            continue
        pivot=rank+hits[0]
        a[[rank,pivot]]=a[[pivot,rank]]
        low=rank+1+np.flatnonzero(a[rank+1:,j])
        factor=a[low,j]*pow(int(a[rank,j]),-1,P)%P
        a[low,j:]=(a[low,j:]-factor[:,None]*a[rank,j:])%P
        rank+=1
        if rank==len(a):
            break
    return a.shape,len(keys)-rank

if __name__=="__main__":
    K=int(sys.argv[1]) if len(sys.argv)>1 else 8
    original=m.operators
    for kind in (0,1,2):
        m.operators=lambda i,j: original(i,j) if kind==2 or (kind==1 and j-i==3) else ()
        total=0
        for token in ("000","001","011","012","111","121"):
            w=tuple(map(int,token))
            shape,dim=direct(K,w,kind)
            generated,computed=solver.calculate(K,w)
            assert computed==dim,(kind,w,dim,computed)
            if not kind:
                assert dim==generated
            total+=dim*len(m.orbit_weight(w))
            print("mode",kind,"weight",token,"adjoint",shape,"kernel",dim,flush=True)
        if not kind:
            assert total==math.comb(K,6)
        print("total",total,flush=True)
