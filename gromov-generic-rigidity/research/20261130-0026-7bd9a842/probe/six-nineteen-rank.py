"""Six-dimensional target-19 certificate on ordinary derivative rows.

Run with OPENBLAS_NUM_THREADS=1. By default this checks the three orbit
representatives for the degree-sixteen Jacobian with fixed low derivatives.
"""
from pathlib import Path
import sys, time, random
from itertools import combinations,combinations_with_replacement,product
from functools import lru_cache
import numpy as np
from scipy import sparse
import sympy as sy
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'sixfold'))
import model as m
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
seed=58302
constants=[3,5,7,-1,-3,11]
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
@lru_cache(None)
def cubic(i,j):
    return [(a,b,d[0],c) for a,b,d,c in random_ops(i,j,3)]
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


ff=m.ff
pairs=tuple(combinations_with_replacement(range(6),2))

def reindexadd(A,pos,B,co=1):
    for j in range(0,len(pos),192):
        selected=pos[j:j+192]
        A[selected]=(A[selected].astype(np.int16)+int(co)*B[j:j+192].astype(np.int16))%P
def sparseprod(a,b):
    if np.max(a.getnnz(axis=1),initial=0)*(P-1)**2 >= 2**31:
        raise ArithmeticError("polynomial division requires wider accumulators")
    result=np.empty((a.shape[0],b.shape[1]),np.uint8)
    for s in range(0,a.shape[0],128):
        result[s:s+128]=(a[s:s+128]@b)%P
    return result
def mul(a,b):
    rr=np.empty((len(a),b.shape[1]),np.uint8)
    if not a.shape[1] or not b.shape[1]:return np.zeros_like(rr)
    active=np.flatnonzero(np.any(a,axis=0))
    if not len(active):return np.zeros_like(rr)
    if len(active)<len(b)*.8:a=a[:,active];b=b[active]
    # Tail updates are exact float32 integer sums of fewer than 769 modular products.
    bf=b.astype(np.float32)
    for st in range(0,len(a),192):
        aa=a[st:st+192]
        v=np.zeros((len(aa),b.shape[1]),np.float32)
        for col in range(0,a.shape[1],768):
            v=ff.mod(v+aa[:,col:col+768].astype(np.float32)@bf[col:col+768])
        rr[st:st+len(aa)]=v.astype(np.uint8)
    return rr
def kernel(rows):
    keep=np.flatnonzero(np.any(rows,axis=1));rows=rows[keep]
    active=np.flatnonzero(np.any(rows,axis=0));idle=np.setdiff1d(np.arange(rows.shape[1]),active,assume_unique=True)
    if not len(active):return np.eye(rows.shape[1],dtype=np.uint8)
    a=rows[:,active]
    piv,free,coef=ff.kernel(a)
    k=np.zeros((rows.shape[1],len(idle)+len(free)),np.uint8)
    k[idle,np.arange(len(idle))]=1
    if free:
        rr=np.arange(len(idle),k.shape[1]);k[active[free],rr]=1
        k[np.ix_(active[piv],rr)]=coef.astype(np.uint8)
        if np.any(mul(a,k[active,len(idle):])):raise ArithmeticError('constraint kernel reconstruction')
    return k
def transformed(ker):
    nnz=np.count_nonzero(ker,axis=0);ids=np.flatnonzero(nnz==1)
    ir=np.argmax(ker[:,ids],axis=0) if len(ids) else np.array([],int)
    assert np.all(ker[ir,ids]==1)
    cols=np.flatnonzero(nnz!=1);block=ker[:,cols]
    ar=np.flatnonzero(np.any(block,axis=1));block=block[ar]
    def fn(a):
        o=np.empty((len(a),ker.shape[1]),np.uint8)
        ar_loc=ar[ar<a.shape[1]]
        ids_loc=ir<a.shape[1]
        o[:,ids]=0
        if np.any(ids_loc):o[:,ids[ids_loc]]=a[:,ir[ids_loc]]
        if len(cols):o[:,cols]=mul(a[:,ar_loc],block[:len(ar_loc)])
        return o
    return fn
def solver(K,w,cut,degree):
    extra={(g-2,i,j):random_ops(i,j,g) for g in range(4,degree+1) for i,j in combinations(range(6),2)}
    maxlag=max([1]+[k[0] for k in extra]);hist=[];size=0
    for d in range(K,cut-1,-1):
        start=time.monotonic()
        num=len(m.basis(d,w))
        counts=(num,num)
        freewhere={(0,3):[(0,1)],(1,4):[(num,1)],(2,5):[(0,-1),(num,-1)]}
        tot=size+sum(counts)
        T={};rhs={}
        for i,j in combinations(range(6),2):
            ch=m.sub(w,i,j);run=m.basis(d,ch)
            val=np.zeros((len(run),tot),np.uint8)
            if size:
                for lag,fields in enumerate(hist,1):
                    ops=[(a,b,(l,),c) for a,b,l,c in cubic(i,j)] if lag==1 else extra.get((lag,i,j),())
                    for a,b,delta,c in ops:
                        if lag==1:
                            k=delta[0];pos=m.upward(d,ch,k)
                            fac=np.array([c*(u[k]+1)%P for u in run],np.int16)
                        else:
                            dest=m.idx(d+lag,m.sub(w,a,b));pos=[];factors=[]
                            for u in run:
                                v=list(u);factor=c
                                for k in delta:v[k]+=1;factor=factor*v[k]%P
                                pos.append(dest[tuple(v)]);factors.append(factor)
                            pos=np.asarray(pos,int);fac=np.asarray(factors,np.int16)
                        op=fields[a,b]
                        for st in range(0,len(run),128):
                            ss=slice(st,st+128)
                            val[ss,:size]=(val[ss,:size].astype(np.int16)+fac[ss,None]*op[pos[ss]])%P
            idx=np.arange(len(run))
            for off,co in freewhere.get((i,j),()):
                val[idx,size+off+idx]=co%P
            T[i,j]=val
        for i in range(6):
            ch=m.sub(w,i);val=np.zeros((len(m.basis(d+1,ch)),tot),np.uint8)
            for j in range(6):
                if i!=j:reindexadd(val,m.upward(d,m.sub(w,i,j),j),T[min(i,j),max(i,j)],-1)
            rhs[i]=val
        cons=[]
        for t in triads:
            det,adj=av[t]
            for ix,i in enumerate(t):
                ch=m.sub(w,i,i);ids=m.idx(d+3,ch);val=np.zeros((len(ids),tot),np.uint8)
                for jx,j in enumerate(t):
                    run=m.basis(d+1,m.sub(w,j))
                    for h,c in adj[ix][jx].items():
                        pos=np.array([ids[shift(u,h)] for u in run],int)
                        reindexadd(val,pos,rhs[j],int(c)%P)
                Q,R=division(det,d,ch)
                T[i,i]=sparseprod(Q,val)
                R=R[R.getnnz(axis=1)>0]
                rem=sparseprod(R,val)
                cons.append(rem[np.any(rem,axis=1)])
            for i in t:
                j,k=sorted(set(t)-{i});A=T[j,k]
                for st in range(0,len(A),192):
                    ss=slice(st,st+192)
                    A[ss]=(A[ss].astype(np.int16)+constants[i]*T[i,i][ss].astype(np.int16))%P
        del rhs,val,Q,R
        rows=np.vstack(cons);del cons
        ker=kernel(rows);del rows
        project=transformed(ker)
        oldhist=hist[:maxlag-1]
        hist=[{s:project(v) for s,v in T.items()}]
        del T
        for fields in oldhist:hist.append({s:project(v) for s,v in fields.items()})
        size=ker.shape[1];del ker,project,oldhist
        for i in range(6):
            aa=np.zeros((len(m.basis(d+1,m.sub(w,i))),size),np.uint8)
            for j in range(6):reindexadd(aa,m.upward(d,m.sub(w,i,j),j),hist[0][min(i,j),max(i,j)])
            if np.any(aa):raise ArithmeticError('divergence')
        print('layer',w,d,size,round(time.monotonic()-start,1),flush=True)
    return size

if __name__ == "__main__":
    if len(sys.argv) == 1:
        K, cut, degree = 16, 3, 4
    else:
        K, cut, degree = map(int, sys.argv[1:4])
    keys = sys.argv[4:] or ["00", "01", "11"]
    for key in keys:
        w = tuple(map(int, key)) + (0,)
        dimension = solver(K, w, cut, degree)
        print("sector", key, "dimension", dimension, flush=True)
