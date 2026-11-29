"""Byte-packed independent recurrence for weight zero of the C19 sixfold chart."""
from pathlib import Path
import sys,time
import numpy as np
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'sixfold'))
import cyclic19 as setup
setup.configure()
ref=setup.reference;m=ref.m;ff=m.ff;P=ff.P
def locator(space,slot,exp):
    v=np.array([space.index[slot].get(u,(0,0)) for u in exp],dtype=np.int32)
    if not len(v):return np.empty(0,int),np.empty(0,np.int16)
    return v[:,0],v[:,1].astype(np.int16)
def add(out,space,slot,exp,fields,factor=1):
    ix,phase=locator(space,slot,exp);src=fields[space.rep[slot]]
    if not len(src):return
    coef=(phase*factor)%P
    for j in range(0,len(ix),192):
        rr=slice(j,j+192)
        out[rr]=(out[rr].astype(np.int16)+src[ix[rr]].astype(np.int16)*coef[rr,None])%P
def take(space,slot,exp,fields):
    out=np.zeros((len(exp),next(iter(fields.values())).shape[1]),np.uint8)
    add(out,space,slot,exp,fields)
    return out
def projection(rows):
    cols=rows.shape[1];nz=np.flatnonzero(np.any(rows,axis=0))
    idle=np.setdiff1d(np.arange(cols),nz)
    if not len(nz):return lambda a:a,len(idle)
    active=rows[np.any(rows,axis=1)][:,nz]
    piv,free,co=ff.kernel(active)
    if not free:return lambda a:a[:,idle],len(idle)
    reduced=np.zeros((len(nz),len(free)),np.uint8)
    reduced[free]=np.eye(len(free),dtype=np.uint8);reduced[piv]=co.astype(np.uint8)
    def matmul(a,b):
        out=np.zeros((len(a),b.shape[1]),np.uint8)
        for i in range(0,len(a),160):
            aa=a[i:i+160];v=np.zeros((len(aa),b.shape[1]),np.float32)
            for j in range(0,b.shape[0],512):
                v=ff.mod(v+aa[:,j:j+512].astype(np.float32)@b[j:j+512].astype(np.float32))
            out[i:i+len(aa)]=v.astype(np.uint8)
        return out
    if np.any(matmul(active,reduced)):raise ArithmeticError("constraint kernel")
    return lambda a:np.hstack([a[:,idle],matmul(a[:,nz],reduced)]),len(idle)+len(free)

def calc(K,deg,chi):
    rot=ref.g.powers(tuple((i+1)%6 for i in range(6)))
    trans=[(v,pow(ref.g.root(6),chi*i,P)) for i,v in enumerate(rot)]
    ops=ref.extra_operators('cyc',deg)
    hist=[];off=0;clock=time.monotonic()
    for d in range(K,2,-1):
        bs=ref.Space(d,(0,),[()],trans);bm=bs.mons[()]
        fresh=np.array([i for i,u in enumerate(bm) if all(u)],int)
        ts=ref.Space(d,(0,),ref.pairs,trans);us=ref.Space(d+1,(0,),ref.singles,trans)
        edges={}
        for (i,j),run in ts.mons.items():
            if i==j:continue
            z=np.zeros((len(run),off),np.uint8)
            for lag,(space,field) in enumerate(hist,1):
                terms=([(a,b,(l,),k) for a,b,l,k in m.operators(i,j)] if lag==1 else ops.get((lag,i,j),()))
                for a,b,ex,c in terms:
                    up=[];fac=[]
                    for u in run:
                        v=list(u);k=c
                        for l in ex:v[l]+=1;k=k*v[l]%P
                        up.append(tuple(v));fac.append(k)
                    add(z,space,(a,b),up,field,np.array(fac,np.int16))
            edges[i,j]=z
        U={}
        for (i,),run in us.mons.items():
            z=np.zeros((len(run),off),np.uint8)
            for j in range(6):
                if i!=j:add(z,ts,tuple(sorted((i,j))),[m.shift(u,j,-1) for u in run],edges)
            U[i,]=z
        bd=np.zeros((len(bm),off),np.uint8)
        for i in range(6):
            ix=[k for k,u in enumerate(bm) if u[i]==0 and all(u[:i])]
            if ix:bd[ix]=(-take(us,(i,),[m.shift(bm[k],(i+3)%6,1) for k in ix],U).astype(np.int16))%P
        cons=[]
        for (i,),run in us.mons.items():
            ix=[k for k,u in enumerate(run) if u[i]==0]
            v=U[i,][ix].copy()
            add(v,bs,(),[m.shift(run[k],(i+3)%6,-1) for k in ix],{():bd})
            cons.append(v)
        proj,alive=projection(np.vstack(cons));cnt=alive+len(fresh)
        def pad(a):
            out=np.zeros((len(a),cnt),np.uint8)
            out[:,:alive]=proj(a);return out
        history=[(sp,{k:pad(v) for k,v in f.items()}) for sp,f in hist[:deg-3]]
        hist=[];B=pad(bd)
        if len(fresh):B[fresh,alive+np.arange(len(fresh))]=1
        cur={}
        for (i,j),run in ts.mons.items():
            if i==j:
                z=pad(take(us,(i,),[m.shift(u,i,1) for u in run],U))
                add(z,bs,(),[m.shift(m.shift(u,i,1),(i+3)%6,-1) for u in run],{():B})
                cur[i,j]=(-z.astype(np.int16)%P).astype(np.uint8)
            else:
                z=pad(edges[i,j])
                if j==(i+3)%6:add(z,bs,(),run,{():B})
                cur[i,j]=z
        off=cnt;hist=[(ts,cur)]+history
        print('layer',d,off,round(time.monotonic()-clock,1),flush=True)
    return off
if __name__=='__main__':print('result',calc(*map(int,sys.argv[1:])),flush=True)
