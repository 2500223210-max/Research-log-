"""Nine-character six-dimensional Monge certificate for target 19; optional fourth and higher terms."""
from pathlib import Path
import os,sys,time,random,math
from itertools import combinations,combinations_with_replacement,product
from functools import lru_cache
from collections import defaultdict
import numpy as np
from scipy import sparse
import sympy as sy
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'sixfold'))
import model as m, layers as core
from certificate import modular_product as mm,extra_operators
from field import P
def project(w):return ((w[0]-w[2])%3,(w[1]+w[2])%3,0)
m.weights=tuple(project(w) for w in m.weights)
oldweight=m.weight
m.weight=lambda u:project(oldweight(u))
def orbit(w):
    v=[]
    for t in range(6):
        v.append(w)
        w=((-w[1])%3,(w[1]+w[0])%3,0)
    return sorted(set(v))
def norm(w):return tuple(v%3 for v in w)
xs=sy.symbols('x:6')
triads=[(0,2,4),(1,3,5)]
seed=int(os.environ.get('SIX_SEED','0'))
constants=[3]*6 if not seed else [3,5,7,-1,-3,11]
def random_ops(i,j,degree):
    rng=random.Random(seed+10000*degree+100*i+j)
    out=[]
    for u in m.basis(degree,m.wsum(m.weights[i],m.weights[j])):
        c=rng.choice((-7,-5,-3,-1,1,3,5,7))
        for a,b in combinations_with_replacement(range(6),2):
            v=list(u);fac=v[a];v[a]-=1;fac*=v[b];v[b]-=1
            if not fac:continue
            delta=tuple(k for k in range(6) for _ in range(v[k]))
            out.append((a,b,delta,(-c*fac*(1+(a!=b))*pow(2,-1,P))%P))
    return tuple(out)
if seed:
    @lru_cache(None)
    def cubic(i,j):
        return [(a,b,d[0],c) for a,b,d,c in random_ops(i,j,3)]
    m.operators=cubic
def poly(a):return dict(sy.Poly(a,*xs).terms())
av={}
for t in triads:
    C=sy.Matrix([[xs[i] if i==j else constants[j]*xs[next(k for k in t if k not in (i,j))] for j in t] for i in t])
    det=poly(C.det())
    adj=C.adjugate()
    av[t]=(det,[[poly(adj[i,j]) for j in range(3)] for i in range(3)])
def shift(v,h): return tuple(a+b for a,b in zip(v,h))
def diff(v,h): return tuple(a-b for a,b in zip(v,h))
def division(det,d,w):
    mons=m.basis(d+3,w);ids=m.idx(d+3,w)
    dmon=m.basis(d,w);qs=m.idx(d,w)
    lead=max(det);inv=pow(int(det[lead]),-1,P)
    tail=[(u,(-int(a)*inv)%P) for u,a in det.items() if u!=lead]
    quot={};rem={}
    for v in sorted(mons):
        h=diff(v,lead)
        if min(h)<0:quot[v]={};rem[v]={ids[v]:1};continue
        q={qs[h]:inv};r={}
        for u,a in tail:
            z=shift(u,h)
            for dest,src in ((q,quot[z]),(r,rem[z])):
                for i,b in src.items():dest[i]=(dest.get(i,0)+a*b)%P
        quot[v]={i:b for i,b in q.items() if b};rem[v]={i:b for i,b in r.items() if b}
    def mat(rows,book):
        rr=[];cc=[];vv=[]
        for i,v in enumerate(mons):
            for j,b in book[v].items():rr.append(j);cc.append(i);vv.append(b)
        return sparse.csr_matrix((np.array(vv,np.int32),(rr,cc)),shape=(rows,len(mons)))
    return mat(len(dmon),quot),mat(len(mons),rem)

def solve(K,w,cut,degree):
    extra=extra_operators("cyc",degree) if not seed else {
        (g-2,i,j):random_ops(i,j,g) for g in range(4,degree+1)
        for i,j in combinations(range(6),2)}
    maxlag=max([1]+[k[0] for k in extra])
    hist=[]
    pairs=tuple(combinations_with_replacement(range(6),2))
    old={};size=0;inv2=pow(2,-1,P)
    for d in range(K,cut-1,-1):
        num=len(m.basis(d,w))
        eye=sparse.eye(num,dtype=np.int32,format="csr")
        B=(sparse.hstack((eye,core.empty(num,num))),sparse.hstack((core.empty(num,num),eye)),sparse.hstack((-eye,-eye)))
        T={}
        for i,j in pairs:
            if i==j:continue
            char=m.sub(w,i,j);run=m.basis(d,char);val=core.empty(len(run),size)
            if size:
                for a,b,l,c in m.operators(i,j):
                    fact=np.array([((u[l]+1)*c)%P for u in run],np.int32)
                    val=val+old[a,b][m.upward(d,char,l)].multiply(fact[:,None])
                for lag,fields in enumerate(hist,2):
                    for a,b,deriv,c in extra.get((lag,i,j),()):
                        params=m.idx(d+lag,m.sub(w,a,b))
                        pos=[];factors=[]
                        for u in run:
                            y=list(u);f=c
                            for k in deriv:y[k]+=1;f=f*y[k]%P
                            pos.append(params[tuple(y)]);factors.append(f)
                        val=val+fields[a,b][pos].multiply(np.array(factors,np.int32)[:,None])
            ex=B[i] if j==i+3 else core.empty(len(run),2*num)
            T[i,j]=sparse.hstack((core.mod(val),ex),format="csr")
        rhs={}
        for i in range(6):
            ch=m.sub(w,i);run=m.basis(d+1,ch)
            val=core.empty(len(run),size+2*num)
            for j in range(6):
                if i!=j:val=val+core.reindex_rows(T[min(i,j),max(i,j)],m.upward(d,m.sub(w,i,j),j),len(run))
            rhs[i]=core.mod(-val)
        cond=[]
        for t in triads:
            det,adj=av[t]
            for ix,i in enumerate(t):
                ch=m.sub(w,i,i);ids=m.idx(d+3,ch)
                val=core.empty(len(ids),size+2*num)
                for jx,j in enumerate(t):
                    run=m.basis(d+1,m.sub(w,j))
                    for h,c in adj[ix][jx].items():
                        pos=np.array([ids[shift(u,h)] for u in run],dtype=int)
                        val=val+int(c)*core.reindex_rows(rhs[j],pos,len(ids))
                Q,R=division(det,d,ch)
                val=core.mod(val)
                T[i,i]=core.mod(Q@val)
                rem=core.mod(R@val)
                cond.append(rem[rem.getnnz(axis=1)>0])
            for i in t:
                j,k=sorted(set(t)-{i})
                T[j,k]=core.mod(T[j,k]+constants[i]*T[i,i])
        ker=core.nullspace(sparse.vstack(cond,format="csr"))
        bfloat=ker.toarray().astype(np.float32) if ker.nnz>0.015*ker.shape[0]*ker.shape[1] else None
        previous=([old]+hist)[:maxlag-1] if old else []
        hist=[{s:mm(x,ker[:size],None if bfloat is None else bfloat[:size]) for s,x in state.items()} for state in previous]
        old={s:mm(v,ker,bfloat) for s,v in T.items()}
        size=ker.shape[1]
        for i in range(6):
            run=m.basis(d+1,m.sub(w,i))
            a=core.empty(len(run),size)
            for j in range(6):
                a=a+core.reindex_rows(old[min(i,j),max(i,j)],m.upward(d,m.sub(w,i,j),j),len(run))
            if core.mod(a).nnz:raise ArithmeticError("divergence reconstruction at grade "+str(d))
        print('layer',w,d,size,flush=True)
    return size
K,cut=map(int,sys.argv[1:3])
degree=int(sys.argv[3]) if len(sys.argv)>3 else 3
chosen=sys.argv[4] if len(sys.argv)>4 else None
total=0
for x,y in product(range(3),repeat=2):
    w=(x,y,0);o=orbit(w) if not seed else [w]
    if w!=o[0]:continue
    if chosen and chosen!=str(x)+str(y):continue
    start=time.monotonic();r=solve(K,w,cut,degree);print('SECTOR',w,len(o),r,round(time.monotonic()-start,1),flush=True);total+=len(o)*r
print('total',total)
