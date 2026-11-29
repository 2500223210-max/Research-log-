"""Paley grading, seven sources, fifteen normal coordinates, target twenty-two."""
from pathlib import Path
import os,sys,random,math
from itertools import combinations_with_replacement
from functools import lru_cache
import numpy as np
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'sixfold'))
import field as ff
P=ff.P
n=7;modulus=13
weights=(0,1,3,4,9,10,12)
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
        if rows.shape[1]*(P-1)**2>=2**31 or np.any((rows.astype(np.int32)@k)%P):raise ArithmeticError('kernel')
    return k
def solve(K,w,cut,seed):
    rng=random.Random(seed)
    beta={s:rng.randrange(1,P) for s in pairs}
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
        for s in range(modulus):
            offsets[s]=end;end+=len(degree(d,(w-s)%modulus))
        T={}
        for i,j in pairs:
            sw=(weights[i]+weights[j])%modulus;ch=(w-sw)%modulus
            run=degree(d,ch)
            aR=np.zeros((len(run),end),np.int32)
            for lag,fields in enumerate(hist,1):
                for a,b,delta,c in coef[lag+2,(i,j)]:
                    dest=idx(d+lag,(w-weights[a]-weights[b])%modulus);pos=[];fac=[]
                    for u in run:
                        v=tuple(x+y for x,y in zip(u,delta));pos.append(dest[v]);f=c
                        for x,y in zip(u,delta):
                            if y:f=f*math.prod(range(x+1,x+y+1))%P
                        fac.append(f)
                    if len(run):aR[:,:size]+=(fields[a,b][pos]*np.array(fac,np.int32)[:,None])%P
            aR%=P;ar=np.arange(len(run));aR[ar,offsets[sw]+ar]=beta[i,j]
            T[i,j]=aR
        U=[]
        for i in range(n):
            ch=(w-weights[i])%modulus
            z=np.zeros((len(degree(d+1,ch)),end),np.int32)
            for j in range(n):
                s=(w-weights[i]-weights[j])%modulus
                z[rising(d,s,j)]+=T[min(i,j),max(i,j)]
            U.append(z%P)
        k=kernel(np.vstack(U))
        pre=[{s:(a@k[:size])%P for s,a in fields.items()} for fields in hist]
        hist=[{s:(a@k)%P for s,a in T.items()}]+pre
        size=k.shape[1]
        print('layer',w,d,size,flush=True)
    return size
if __name__=='__main__':
    K,cut,seed=map(int,sys.argv[1:4])
    for w in map(int,sys.argv[4:] or ['0','1','2']):
        print('ANSWER',K,cut,seed,w,solve(K,w,cut,seed),flush=True)
