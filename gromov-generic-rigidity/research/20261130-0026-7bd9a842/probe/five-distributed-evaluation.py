"""Reproduce the 14-point projective incidence certificate over F97."""
from pathlib import Path
research=Path(__file__).resolve().parents[1]
import sys, os, time, random, math
sys.path.insert(0,str(research/'sixfold'))
import field as ff
import layers as core
from scipy import sparse
import numpy as np
from itertools import combinations_with_replacement
from functools import lru_cache
n=5; P=ff.P; edges=[(i,j) for i,j in combinations_with_replacement(range(n),2) if i!=j]
@lru_cache(None)
def mon(d):return ff.mono(d,n)
@lru_cache(None)
def idx(d):return {u:i for i,u in enumerate(mon(d))}
def plus(u,i,k=1):
    a=list(u);a[i]+=k;return tuple(a)
@lru_cache(None)
def increment(d,i):return np.array([idx(d+1)[plus(u,i)] for u in mon(d)],dtype=int)
def calc(K,seed,cut=0):
    rng=random.Random(seed)
    coef=np.array([[1,0],[0,1]]+[[rng.randrange(1,P),rng.randrange(1,P)] for _ in range(8)],np.int32)
    rr=[{u:rng.randrange(-7,8) for u in rng.sample(mon(3),12)} for _ in edges]
    ops=[]
    for pol in rr:
        terms=[]
        for x,y in combinations_with_replacement(range(n),2):
            for l in range(n):
                u=tuple((i==x)+(i==y)+(i==l) for i in range(n))
                c=pol.get(u,0)*(1+(x!=y))*math.prod(math.factorial(h) for h in u)
                if c:terms.append((x,y,l,(-c*pow(2,-1,P))%P))
        ops.append(terms)
    old={};off=0;top=None;test=np.array([[rng.randrange(P) for i in range(n)] for t in range(14)],dtype=np.int64)
    for j in range(K,cut-1,-1):
        run=mon(j);L=len(run);U=mon(j+1)
        T={};eye=sparse.eye(L,dtype=np.int32,format="csr")
        for ref,(i,k) in enumerate(edges):
            a=core.empty(L,off)
            if off:
                for x,y,l,c in ops[ref]:
                    mult=np.array([((u[l]+1)*c)%P for u in run],np.int32)
                    a=a+old[x,y][increment(j,l)].multiply(mult[:,None])
            T[i,k]=sparse.hstack([core.mod(a),coef[ref,0]*eye,coef[ref,1]*eye],format="csr")
        conditions=[]
        for i in range(n):
            Ui=core.empty(len(U),off+2*L)
            for k in range(n):
                if k!=i:Ui=Ui+core.reindex_rows(T[min(i,k),max(i,k)],increment(j,k),len(U))
            Ui=core.mod(Ui)
            conditions.append(Ui[[v for v,u in enumerate(U) if u[i]==0]])
            T[i,i]=core.mod(-Ui[increment(j,i)])
        ker=core.nullspace(sparse.vstack(conditions,format="csr"))
        if j!=K:
            top=sparse.hstack((top,core.empty(top.shape[0],2*L)),format="csr")
        else:
            E=np.array([[math.prod(pow(int(x[a]),u[a],P) for a in range(n))%P for u in run] for x in test],np.int32)
            top=sparse.vstack([core.mod(sparse.csr_matrix(E)@T[i,k]) for i,k in combinations_with_replacement(range(n),2)],format="csr")
        top=core.mod(top@ker)
        old={s:core.mod(T[s]@ker) for s in T}
        off=ker.shape[1]
        print('grade',j,'remaining',off,flush=True)
    if off:
        from itertools import combinations
        pts=top.toarray().reshape(15,14,off).transpose(1,0,2)
        def rk(a):return len(ff.echelon((a%P).astype(np.float32)))
        rr=rk(pts.reshape(-1,off))
        blocks=[]
        for m in pts:
            # choose basis of column space directly by scanning vectors
            cols=[]
            for v in m.T:
                if rk(np.array(cols+[v]))>len(cols):cols.append(v)
                if len(cols)==2:break
            blocks.append(cols)
        rs=[rk(np.concatenate([blocks[i] for i in sub])) for sub in combinations(range(14),4)]
        print("JOINT",rr,"BLOCKS",list(map(len,blocks)),"mindim",min(rs),"bad",sum(x<7 for x in rs),flush=True)
        assert (off,rr,min(rs))==(122,28,7)
        data=top.toarray().reshape(15,-1,off).reshape(15,-1).T
        rank=len(ff.echelon(data.astype(np.float32)))
    else:rank=0
    print(K,seed,cut,'codim',off,'top span',rank,flush=True)
if __name__=='__main__':calc(11,9023,0)
