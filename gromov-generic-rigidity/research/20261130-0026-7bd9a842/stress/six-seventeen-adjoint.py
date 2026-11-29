"""Cubic-graph adjoint in an edge chart, n=6, q=17. Frozen prime is 97."""
from pathlib import Path
import sys, random, math
from itertools import combinations_with_replacement
from functools import lru_cache
import numpy as np
from scipy import sparse
research=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(research/'sixfold'))
import field as ff
import layers as core
P=ff.P
n=6
e=4
edges=[(i,j) for i,j in combinations_with_replacement(range(n),2) if i!=j]
pairs=list(combinations_with_replacement(range(n),2))
@lru_cache(None)
def mon(d): return ff.mono(d,n)
@lru_cache(None)
def idx(d): return {u:i for i,u in enumerate(mon(d))}
@lru_cache(None)
def inc(d,i):
    return np.array([idx(d+1)[tuple(a+(k==i) for k,a in enumerate(u))] for u in mon(d)],dtype=int)

def calc(K,seed,cut=2):
    rng=random.Random(seed)
    coef=np.vstack([np.eye(e,dtype=np.int32),[[rng.randrange(1,P) for _ in range(e)] for z in edges[e:]]])
    polys=[{u:rng.randrange(-7,8) for u in rng.sample(mon(3),15)} for _ in edges]
    ops=[]
    for pol in polys:
        terms=[]
        for x,y in pairs:
            for l in range(n):
                u=tuple((i==x)+(i==y)+(i==l) for i in range(n))
                c=pol.get(u,0)*(1+(x!=y))*math.prod(math.factorial(h) for h in u)
                if c:terms.append((x,y,l,(-c*pow(2,-1,P))%P))
        ops.append(terms)
    old={};off=0;top=None
    test=np.array([[rng.randrange(P) for _ in range(n)] for _ in range(9)],dtype=np.int64)
    for j in range(K,cut-1,-1):
        run=mon(j);L=len(run);U=mon(j+1)
        T={};eye=sparse.eye(L,dtype=np.int32,format="csr")
        for ref,edge in enumerate(edges):
            a=core.empty(L,off)
            if off:
                for x,y,l,c in ops[ref]:
                    mult=np.array([((u[l]+1)*c)%P for u in run],np.int32)
                    a=a+old[x,y][inc(j,l)].multiply(mult[:,None])
            T[edge]=sparse.hstack([core.mod(a)]+[v*eye for v in coef[ref]],format="csr")
        conditions=[]
        for i in range(n):
            Ui=core.empty(len(U),off+e*L)
            for k in range(n):
                if k!=i:Ui=Ui+core.reindex_rows(T[min(i,k),max(i,k)],inc(j,k),len(U))
            Ui=core.mod(Ui)
            conditions.append(Ui[[v for v,u in enumerate(U) if u[i]==0]])
            T[i,i]=core.mod(-Ui[inc(j,i)])
        ker=core.nullspace(sparse.vstack(conditions,format="csr"))
        if j!=K:
            top=sparse.hstack((top,core.empty(top.shape[0],e*L)),format="csr")
        else:
            E=np.array([[math.prod(pow(int(x[a]),u[a],P) for a in range(n))%P for u in run] for x in test],np.int32)
            top=sparse.vstack([core.mod(sparse.csr_matrix(E)@T[edge]) for edge in pairs],format="csr")
        top=core.mod(top@ker)
        old={s:core.mod(T[s]@ker) for s in T}
        off=ker.shape[1]
        print("grade",j,"remaining",off,flush=True)
    if off:
        simultaneous=top.toarray().reshape(len(pairs),len(test),off).reshape(len(pairs),-1)
        print("top coefficient lower rank",len(ff.echelon(simultaneous.astype(np.float32))),flush=True)
    return off

if __name__=='__main__': calc(*map(int,sys.argv[1:]))
