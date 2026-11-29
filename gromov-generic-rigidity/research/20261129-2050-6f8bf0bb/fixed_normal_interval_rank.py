"""Ordinary full conormal and highest coefficient span in dimensions nine and ten.
Adapted from 0026 eight-diagonal-rank.py, blob a3c5c1b6445f309721eca5ce5f44ef61e02ec956.
"""
from pathlib import Path
import os,sys,random,math
from itertools import combinations_with_replacement
from functools import lru_cache
import numpy as np
sys.path.insert(0,str(os.environ.get('SIXFOLD_PATH',Path(__file__).resolve().parents[1]/'20261130-0026-7bd9a842'/'sixfold')))
import field as ff
P=ff.P
n,r=map(int,sys.argv[1:3])
assert n in (9,10) and 0 < r < n*(n-1)//2
modulus=5 if n==10 else 3
weights=tuple(i%modulus for i in range(n))
total=n*(n+1)//2-r
counts=tuple(total//modulus+(h<total%modulus) for h in range(modulus))
pairs=tuple(combinations_with_replacement(range(n),2))
@lru_cache(None)
def degree(d,w):
    return tuple(u for u in ff.mono(d,n) if sum(x*y for x,y in zip(u,weights))%modulus==w)
@lru_cache(None)
def idx(d,w):
    return {u:i for i,u in enumerate(degree(d,w))}
@lru_cache(None)
def rising(d,w,i):
    out=idx(d+1,(w+weights[i])%modulus)
    rr=[]
    for u in degree(d,w):
        v=list(u);v[i]+=1;rr.append(out[tuple(v)])
    return np.array(rr,int)
def kernel(rows):
    piv,free,coeff=ff.kernel(rows)
    k=np.zeros((rows.shape[1],len(free)),np.int32)
    if free:
        k[free,np.arange(len(free))]=1
        k[piv]=coeff.astype(np.int32)
        if rows.shape[1]*(P-1)**2>=2**31:raise ArithmeticError("kernel width")
        for st in range(0,len(rows),192):
            result=np.zeros((min(192,len(rows)-st),len(free)),np.float32)
            for ell in range(0,len(k),512):
                result=ff.mod(result+rows[st:st+192,ell:ell+512].astype(np.float32)@k[ell:ell+512].astype(np.float32))
            if np.any(result):raise ArithmeticError("nonzero kernel residual")
    return k
def solve(K,w,cut,seed):
    rng=random.Random(seed)
    beta={}
    anchors={}
    for h,num in enumerate(counts):
        slots=[s for s in pairs if sum(weights[i] for i in s)%modulus==h]
        anchors[h]=slots[:num]
        for j,s in enumerate(slots):
            beta[s]=[int(j==a) if j<num else rng.randrange(1,P) for a in range(num)]
    coef={}
    for slot in pairs:
        i,j=slot
        for t in range(3,K-cut+3):
            inp=degree(t,(weights[i]+weights[j])%modulus)
            pol=[(u,rng.randrange(-6,7)) for u in inp]
            op=[]
            for u,c in pol:
                if not c:continue
                for a,b in pairs:
                    v=list(u);f=v[a];v[a]-=1;f*=v[b];v[b]-=1
                    if f:op.append((a,b,tuple(v),(-c*f*(1+(a!=b)))%P))
            coef[t,slot]=op
    size=0;hist=[]
    for d in range(K,cut-1,-1):
        offsets={};end=size
        for s in sorted({(weights[i]+weights[j])%modulus for i,j in pairs}):
            offsets[s]=end;end+=counts[s]*len(degree(d,(w-s)%modulus))
        T={}
        for i,j in pairs:
            sw=(weights[i]+weights[j])%modulus;ch=(w-sw)%modulus
            run=degree(d,ch)
            aR=np.zeros((len(run),size),np.int32)
            for lag,fields in enumerate(hist,1):
                for a,b,delta,c in coef[lag+2,(i,j)]:
                    dest=idx(d+lag,(w-weights[a]-weights[b])%modulus);pos=[];fac=[]
                    for u in run:
                        v=tuple(x+y for x,y in zip(u,delta));pos.append(dest[v]);f=c
                        for x,y in zip(u,delta):
                            if y:f=f*math.prod(range(x+1,x+y+1))%P
                        fac.append(f)
                    if len(run):aR[:,:size]+=(fields[a,b][pos]*np.array(fac,np.int32)[:,None])%P
            T[i,j]=aR%P
        U=[]
        for i in range(n):
            ch=(w-weights[i])%modulus
            z=np.zeros((len(degree(d+1,ch)),end),np.int32)
            for j in range(n):
                sw=(weights[i]+weights[j])%modulus
                s=(w-sw)%modulus
                rows=rising(d,s,j)
                z[rows,:size]+=T[min(i,j),max(i,j)]
                for t,b in enumerate(beta[min(i,j),max(i,j)]):
                    z[rows,offsets[sw]+t*len(rows)+np.arange(len(rows))]+=b
            U.append((z%P).astype(np.uint8))
        rows=np.vstack(U);del U,z
        k=kernel(rows)
        def matprod(a,k):
            if not a.shape[1] or not k.shape[1]:return np.zeros((a.shape[0],k.shape[1]),np.int32)
            out=np.zeros((a.shape[0],k.shape[1]),np.float32)
            for ell in range(0,a.shape[1],512):
                out=ff.mod(out+a[:,ell:ell+512].astype(np.float32)@k[ell:ell+512].astype(np.float32))
            return out.astype(np.int32)
        pre=[{s:matprod(a,k[:size]) for s,a in fields.items()} for fields in hist]
        result={}
        for (i,j),a in T.items():
            sw=(weights[i]+weights[j])%modulus
            result[i,j]=matprod(a,k[:size])
            for t,b in enumerate(beta[i,j]):
                start=offsets[sw]+t*len(a)
                result[i,j]=(result[i,j]+b*k[start:start+len(a)])%P
        hist=[result]+pre
        size=k.shape[1]
        print('layer',w,d,size,flush=True)
    if cut==0:
        ranks=[]
        for h in range(modulus):
            table=np.stack([hist[-1][slot].ravel() for slot in anchors[h]])
            ranks.append(len(ff.echelon(table.astype(np.float32))))
        print('SPAN',w,*ranks,flush=True)
    return size
if __name__=='__main__':
    K,cut,seed=map(int,sys.argv[3:6])
    for w in map(int,sys.argv[6:] or list(map(str,range(modulus)))):
        print('ANSWER',K,cut,seed,w,solve(K,w,cut,seed),flush=True)
