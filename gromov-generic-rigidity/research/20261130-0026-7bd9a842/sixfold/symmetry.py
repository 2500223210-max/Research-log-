"""Permutation symmetries and admissible cubic coefficients."""
from functools import lru_cache
from itertools import permutations,product
import random
import numpy as np
from scipy import sparse
import layers as sol
m=sol.m
P=m.P
Id=tuple(range(6))

def comp(p,q):return tuple(p[q[i]] for i in range(6))

def act(p,u):
    ret=[0]*6
    for i in range(6):ret[p[i]]=u[i]
    return tuple(ret)

def signed(order,sgn):
    pos=tuple(order[i]+3*sgn[i] for i in range(3))
    return pos+tuple((i+3)%6 for i in pos)

def wg(p,w):
    ex=w+(0,0,0)
    return m.weight(act(p,ex))

def group(kind):
    if kind=="oct":
        return [signed(o,s) for o in permutations(range(3)) for s in product(range(2),repeat=3)]
    if kind=="dih":
        return [tuple((a+b*i)%6 for i in Id) for a in Id for b in (-1,1)]
    raise ValueError(kind)

def powers(p):
    out=[Id]
    x=p
    while x!=Id:
        out.append(x);x=comp(p,x)
    return out

def generators(kind,w):
    if kind=="oct":
        if w==(1,1,1):return [signed((1,2,0),(0,0,0))]
        flips=[signed((0,1,2),tuple(int(k==j) for k in range(3))) for j in range(3) if w[j]==0]
        if w==(0,1,1):flips.append(signed((0,2,1),(0,0,0)))
        return flips
    possible=[p for p in group(kind) if wg(p,w)==w]
    return [max(possible,key=lambda p:len(powers(p)))]

def root(order):
    return next(z for z in range(1,P) if pow(z,order,P)==1 and all(pow(z,a,P)!=1 for a in range(1,order)))

def cubic_list(kind):
    ok=group(kind)
    allterms={}
    rng=random.Random(62319)
    for i in range(6):
        for j in range(i+1,6):
            for u in m.basis(3,m.wsum(m.weights[i],m.weights[j])):
                orb=[(tuple(sorted((p[i],p[j]))),act(p,u)) for p in ok]
                key=min(orb)
                if key not in allterms:
                    allterms[key]=rng.choice((-9,-7,-5,-3,-2,-1,1,2,3,5,7,9))
    data=[]
    for d in (1,2,3):
        entries={}
        for u in m.basis(3,m.wsum(m.weights[0],m.weights[d])):
            key=min((tuple(sorted((p[0],p[d]))),act(p,u)) for p in ok)
            entries[u]=allterms[key]
        data.append(entries)
    return [None]+data

def projector(powers_list,char):
    transforms=[]
    for ex in product(*(range(len(pp)) for pp in powers_list)):
        p=Id;f=1
        for a,pp,c in zip(ex,powers_list,char):
            p=comp(p,pp[a]);f=f*pow(root(len(pp)),c*a,P)%P
        transforms.append((p,f))
    def fresh_map(bmon,fresh):
        lookup={bmon[i]:i for i in fresh}
        seen=set();xs=[];ys=[];coef=[];ncol=0
        for i in fresh:
            u=bmon[i]
            if u in seen:continue
            values={};compatible=True
            for p,f in transforms:
                v=act(p,u)
                if v in values and values[v]!=f:compatible=False
                values[v]=f
            seen.update(values)
            if compatible:
                for v,f in values.items():
                    ys.append(lookup[v]);xs.append(ncol);coef.append(f)
                ncol+=1
        return sparse.csr_matrix((np.asarray(coef,np.int32),(ys,xs)),shape=(len(bmon),ncol))
    return fresh_map
