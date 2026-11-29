"""16th-order restricted Monge adjoint in (6,19), affine group on F7*. Prime 43."""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations_with_replacement
from pathlib import Path
from subprocess import run
import math, os, random, sys, time
import numpy as np
P=43;n=6
pairs=list(combinations_with_replacement(range(n),2))
rot=lambda i,k: ((i+1)*pow(3,k,7))%7-1
def perm(u,k):
    v=[0]*n
    for i in range(n):v[rot(i,k)]=u[i]
    return tuple(v)
def wt(u):return sum((i+1)*a for i,a in enumerate(u))%7
def coordwt(s): return sum(i+1 for i in s)%7
@lru_cache(None)
def mon(d,w):
    return sorted(tuple(t.count(i) for i in range(n))
                  for t in combinations_with_replacement(range(n),d) if coordwt(t)==w%7)
@lru_cache(None)
def idx(d,w):return {u:i for i,u in enumerate(mon(d,w))}
@lru_cache(None)
def shift(d,w,add):
    w%=7
    target=idx(d+sum(add),(w+wt(add))%7)
    return np.array([target[tuple(a+b for a,b in zip(u,add))] for u in mon(d,w)],int)
@lru_cache(None)
def weight_factor(d,w,add):
    vals=[]
    for u in mon(d,w%7):
        v=1
        for h,p in zip(add,u):
            for j in range(1,h+1):v=v*(p+j)%P
        vals.append(v)
    return np.array(vals,np.int32)
unit=[tuple(int(i==k) for k in range(n)) for i in range(n)]
def offsets(dimensions):
    return np.cumsum([0]+dimensions).tolist()
def chart(seed):
    rng=random.Random(seed)
    slots0=[pair for pair in pairs if coordwt(pair)==0]
    slots1=[pair for pair in pairs if coordwt(pair)==1]
    assert len(slots1)==len(slots0)==3
    # Each column is a constant symmetric matrix in its indicated character.
    B=[{slots0[0]:1,slots0[2]:P-1},{slots0[1]:1,slots0[2]:P-1}]
    Bs=[0,0]; Ps=[{ij:1 for ij in slots0}];Ns=[0]
    coeff=[1,rng.randrange(2,P),rng.randrange(2,P)]
    rawp=[{}]
    # One invariant polynomial in zero weight, then two general weight-one representatives.
    for d in (3,4):
        for u in mon(d,0):
            if u!=min(perm(u,k) for k in range(6)):continue
            c=rng.randrange(1,P)
            for k in range(6):rawp[0][perm(u,k)]=c
    base=[]
    for s in range(2):
        pol={}
        for d in (3,4):
            terms=mon(d,1)
            for u in terms:pol[u]=rng.randrange(1,P)
        base.append(pol)
    for k in range(6):
        w=pow(3,k,7);rr=lambda ij:tuple(sorted(rot(i,k) for i in ij))
        B.append({rr(ij):a for ij,a in zip(slots1,coeff)});Bs.append(w)
        for s in range(2):
            Ps.append({rr(slots1[s+1]):1});Ns.append(w)
            rawp.append({perm(u,k):c for u,c in base[s].items()})
    if os.environ.get("SIX_HIGH"):
        # Higher graph columns still have their F7 weight, and may break multiplier symmetry.
        hi_rng=random.Random(int(os.environ["SIX_HIGH"]))
        for pol,ws in zip(rawp,Ns):
            for degree in (5,6,7):
                terms=mon(degree,ws)
                for u in hi_rng.sample(terms,min(len(terms),5)):
                    pol[u]=hi_rng.randrange(1,P)
    ops=[]
    for pol in rawp:
        bylevel=defaultdict(list)
        for u,c in pol.items():
            for idij,(i,j) in enumerate(pairs):
                mult=u[i]*(u[j]-(i==j))*(1+(i!=j))
                if not mult:continue
                ex=list(u);ex[i]-=1;ex[j]-=1
                bylevel[sum(ex)].append((idij,tuple(ex),c*mult%P))
        ops.append(bylevel)
    return B,Bs,Ps,Ns,ops

def product(a,b):
    y=np.zeros((len(a),b.shape[1]),np.float32)
    # Max accumulator < 2^24, even with an extra reduced result.
    for q in range(0,a.shape[1],512):
        v=a[:,q:q+512].astype(np.float32) @ b[q:q+512].astype(np.float32)
        y+=v;np.remainder(y,P,out=y)
    return y.astype(np.uint8)

def character_columns(d,w,Bs,character):
    ls=[mon(d,(w-a)%7) for a in Bs]
    offsets_a=offsets([len(v) for v in ls])
    if character is None:
        return np.arange(offsets_a[-1]),np.ones(offsets_a[-1],np.int16),offsets_a[-1]
    root=next(z for z in range(2,P) if pow(z,6,P)==1 and pow(z,3,P)!=1 and pow(z,2,P)!=1)
    om=pow(root,character,P)
    where=np.full(offsets_a[-1],-1,int)
    factor=np.zeros(offsets_a[-1],np.int16)
    count=0
    for a in range(8):
        eig=pow(root,(2 if a==0 else 4),P) if a<2 else 1
        for u0 in ls[a]:
            first=offsets_a[a]+idx(d,(w-Bs[a])%7)[u0]
            if factor[first]!=0 or where[first]==-2:continue
            orb=[];seen={};ok=True;aa=a;u=u0;k=0
            while True:
                v=offsets_a[aa]+idx(d,(w-Bs[aa])%7)[u]
                ph=pow(om*eig,k,P)
                if v in seen:
                    if seen[v]!=ph:ok=False
                    break
                seen[v]=ph;orb.append((v,ph));k+=1
                aa=aa if aa<2 else 2+(aa-2+1)%6;u=perm(u,1)
            for v,ph in orb:
                where[v]=count if ok else -2;factor[v]=ph if ok else 0
            if ok:count+=1
    return where,factor,count

def calculate(K,w,cut,seed,folder,character=None):
    B,Bs,Ps,Ns,ops=chart(seed)
    if character is not None:
        assert w==0
        z=next(k for k in range(2,P) if pow(k,6,P)==1 and pow(k,3,P)!=1 and pow(k,2,P)!=1)
        for a,power in ((0,2),(1,4)):
            base=(0,5)
            B[a]={tuple(sorted(rot(i,k) for i in base)):pow(z,(-k*power)%6,P) for k in range(3)}
    suffix=str(w) if character is None else f'{w}-{character}'
    old={};off=0;clock=time.monotonic()
    start=K
    resume=os.environ.get("SIX_RESUME_DIR")
    span=5 if os.environ.get("SIX_HIGH") or os.environ.get("SIX_CAPTURE_DIR") else 2
    if resume:
        assert w==0 and character is None
        start=13
        for t in (14,15,16):
            files=[np.load(Path(resume)/f'char-{c}-{t}.npz') for c in range(6)]
            old[t]=[np.concatenate([f[str(i)] for f in files],axis=1) for i in range(len(pairs))]
            for f in files:f.close()
        off=old[14][0].shape[1]
    for d in range(start,cut-1,-1):
        ds=[len(mon(d,(w-a)%7)) for a in Bs];offa=offsets(ds)
        rs=[len(mon(d+1,(w-i-1)%7)) for i in range(n)];offr=offsets(rs)
        where,phase,count=character_columns(d,w,Bs,character)
        rc=(offr[-1] if character is None else rs[0],count+off)
        matrixfile=folder/f'matrix-{suffix}.bin';kernelpath=folder/f'kernel-{suffix}.bin'
        mat=np.memmap(matrixfile,mode='w+',dtype=np.uint8,shape=rc)
        for a,b in enumerate(B):
            cols=offa[a]+np.arange(ds[a])
            for (i,j),v in b.items():
                for row,k in ([(i,j)] if i==j else [(i,j),(j,i)]):
                    if character is not None and row!=0:continue
                    rid=offr[row]+shift(d,(w-Bs[a])%7,unit[k])
                    keep=where[cols]>=0
                    ci=where[cols[keep]]
                    mat[rid[keep],ci]=(mat[rid[keep],ci].astype(np.int16)+phase[cols[keep]]*v)%P
        normal=[]
        for s,ps in enumerate(Ps):
            wd=(w-Ns[s])%7
            N=np.zeros((len(mon(d,wd)),off),np.int32)
            for t,E in old.items():
                for ij,ex,coef in ops[s][t-d]:
                    take=shift(d,wd,ex)
                    factor=weight_factor(d,wd,ex)*coef%P
                    for lo in range(0,len(take),256):
                        hi=min(len(take),lo+256)
                        N[lo:hi]+=E[ij][take[lo:hi]].astype(np.int32)*factor[lo:hi,None]
            N=(N%P).astype(np.uint8)
            for (i,j),value in ps.items():
                for row,k in ([(i,j)] if i==j else [(i,j),(j,i)]):
                    if character is not None and row!=0:continue
                    ixs=offr[row]+shift(d,wd,unit[k])
                    for lo in range(0,len(ixs),256):
                        sub=ixs[lo:lo+256]
                        mat[sub,count:]=(mat[sub,count:].astype(np.int16)-value*N[lo:lo+256].astype(np.int16))%P
            normal.append(N)
        mat.flush();del mat
        print('start',w,d,rc,'elapsed',round(time.monotonic()-clock),flush=True)
        reuse=os.environ.get("SIX_REUSE_DIR")
        if reuse and d>=14:
            kernelpath=Path(reuse)/f'ker-{w}-{d}.bin'
        else:
            run([folder/'kernel43',matrixfile,*map(str,rc),kernelpath],check=True)
        kernel=np.fromfile(kernelpath,np.uint8).reshape(-1,rc[1]).T
        new=kernel.shape[1]
        print('remaining',w,d,new,'elapsed',round(time.monotonic()-clock),flush=True)
        if not new:
            old={};off=0;continue
        beta=kernel[count:]
        rawtau=(phase[:,None]*kernel[where.clip(min=0)].astype(np.int16)%P).astype(np.uint8)
        if d+span in old:del old[d+span]
        for t in list(old):old[t]=[product(block,beta) for block in old[t]]
        current=[]
        for ij in pairs:
            val=np.zeros((len(mon(d,(w-coordwt(ij))%7)),new),np.int32)
            for a,b in enumerate(B):
                if ij in b:val+=b[ij]*rawtau[offa[a]:offa[a+1]].astype(np.int32)
            for s,ps in enumerate(Ps):
                if ij in ps:val-=ps[ij]*product(normal[s],beta).astype(np.int32)
            current.append((val%P).astype(np.uint8))
        old[d]=current;off=new
    capture=os.environ.get("SIX_CAPTURE_DIR")
    if capture:
        assert character is not None and cut==14
        for t,slots in old.items():
            np.savez(Path(capture)/f'char-{character}-{t}.npz',**{str(i):block for i,block in enumerate(slots)})
    print('final',w,off,flush=True)
    return off

if __name__=='__main__':
    calculate(*map(int,sys.argv[1:5]),Path(sys.argv[5]),int(sys.argv[6]) if len(sys.argv)>6 else None)
