"""Raw jets of an explicitly sheared four-dimensional two-anchor graph."""
from itertools import combinations_with_replacement, product
from math import comb, factorial, prod
from pathlib import Path
import numpy as np
import sympy as sp

N,Q=4,9
z=sp.symbols("z0:4")
w=sp.symbols("w0:4")
phi=(1+z[0]+z[1]**2,1+z[1]+z[2]**2,1+z[2],1+z[3])
F=(*w,w[2]*w[0]*w[1],w[3]*w[0],w[3]*w[1],w[2]*w[3]*w[0],w[2]*w[3]*w[1])
# Use the integer-scaled, centered orthogonal target transformation.
# Dividing all centered target coordinates by 9 leaves every rank unchanged.
mixed=[9*F[b]-2*sum(F)+10 for b in range(Q)]
assert all(h.subs(dict.fromkeys(w,1))==1 for h in mixed)
G=[h.subs(dict(zip(w,phi)),simultaneous=True) for h in mixed]
slots=[(i,) for i in range(N)]+list(combinations_with_replacement(range(N),2))

def coefs(expr):
    return {t:int(a)*prod(factorial(v) for v in t) for t,a in sp.Poly(expr,*z).terms()}

def indices(d):
    return [t for t in product(range(d+1),repeat=N) if sum(t)<=d]

def build_derivatives():
    good={}
    faulty={}
    for s in slots:
        for b in range(Q):
            p=G[b].diff(*(z[j] for j in s))
            good[s,b]=coefs(p)
            # For comparison, remove exactly (dF o phi) d^2 phi from target Hessians.
            if len(s)==2:
                i,j=s
                for v in range(N):
                    scalar=phi[v].diff(z[i],z[j])
                    if scalar:
                        p-=scalar*mixed[b].diff(w[v]).subs(dict(zip(w,phi)),simultaneous=True)
            faulty[s,b]=coefs(p)
    return good,faulty

def matrix(D,derivs):
    raw=indices(D)
    low=indices(D-2)
    ir={s:i for i,s in enumerate(raw)}; il={s:i for i,s in enumerate(low)}
    out=np.zeros((len(slots)*len(low),len(raw)+Q*len(low)),dtype=np.int64)
    for h,s in enumerate(slots):
        sh=tuple(s.count(i) for i in range(N))
        for k,a in enumerate(low):
            row=out[h*len(low)+k]
            row[ir[tuple(j+m for j,m in zip(a,sh))]]=1
            for b in product(*(range(j+1) for j in a)):
                c=tuple(j-m for j,m in zip(a,b)); factor=prod(comb(j,m) for j,m in zip(a,b))
                for v in range(Q):
                    row[len(raw)+v*len(low)+il[b]]=-factor*derivs[s,v].get(c,0)
    return out,len(raw),len(low)

def rank(a,p):
    a=a.copy()%p
    r=0
    for j in range(a.shape[1]):
        nz=np.flatnonzero(a[r:,j])
        if not len(nz):
            continue
        t=r+nz[0]
        a[[r,t]]=a[[t,r]]
        piv=(a[r]*pow(int(a[r,j]),-1,p))%p
        # Perform only the actually needed sparse row operations.
        block=a[r+1:]
        ids=np.flatnonzero(block[:,j])
        if len(ids):
            block[ids]=(block[ids]-block[ids,j,None]*piv)%p
        r+=1
    return r

if __name__=="__main__":
    good,faulty=build_derivatives()
    for D in (3,4,6):
        full,nu,na=matrix(D,good); wrong,_,_=matrix(D,faulty)
        for name,A in [('full',full),('no-first',full[N*na:]),('no-chain',wrong)]:
            res=[]
            for p in (101,1009):
                r=rank(A,p)
                ra=rank(A[:,nu:],p)
                res.append((r,A.shape[1]-r,nu-r+ra))
            assert res[0]==res[1]
            print(f'D={D} {name:8} matrix={A.shape} rank,total-kernel,projected-u={res[0]} primes=101,1009',flush=True)
