"""Exact 6-coordinate Monge model and polynomial exponent lists."""
from functools import lru_cache
from itertools import combinations_with_replacement,product
import math
import random
import numpy as np
import field as ff
P=ff.P
n=6
weights=tuple(tuple((1 if i<3 else -1) if k==i%3 else 0 for k in range(3)) for i in range(6))

def wsum(*args):
    return tuple(sum(v[k] for v in args)%3 for k in range(3))

def sub(w,*indices):
    return tuple((w[k]-sum(weights[i][k] for i in indices))%3 for k in range(3))

def weight(u):
    return tuple((u[k]-u[k+3])%3 for k in range(3))

def orbit_weight(w):
    vals=[]
    for _ in range(6):
        vals.append(w)
        w=((-w[2])%3,w[0],w[1])
    return sorted(set(vals))

@lru_cache(None)
def level(d):
    levels={w:[] for w in product(range(3),repeat=3)}
    for u in ff.mono(d):
        levels[weight(u)].append(u)
    return levels

@lru_cache(None)
def basis(d,w):
    return tuple(level(d)[w])

@lru_cache(None)
def idx(d,w):
    return {u:i for i,u in enumerate(basis(d,w))}

def shift(u,k,delta):
    a=list(u)
    a[k]+=delta
    return tuple(a)

@lru_cache(None)
def upward(d,w,k):
    target=idx(d+1,wsum(w,weights[k]))
    return np.array([target[shift(u,k,1)] for u in basis(d,w)],dtype=int)

@lru_cache(None)
def cubic(d):
    rng=random.Random(72803+d)
    wanted=wsum(weights[0],weights[d])
    out={}
    for u in basis(3,wanted):
        if d==3 and ff.rot(u,3)<u:
            continue
        coef=rng.choice((-5,-3,-2,-1,1,2,3,5))
        out[u]=coef
        if d==3:
            out[ff.rot(u,3)]=coef
    return out

@lru_cache(None)
def operators(i,j):
    direction,turn=ff.ent(i,j)
    terms={ff.rot(u,turn):c for u,c in cubic(direction).items()}
    ops=[]
    for a,b in combinations_with_replacement(range(6),2):
        for l in range(6):
            u=[0]*6
            for k in (a,b,l):
                u[k]+=1
            value=terms.get(tuple(u),0)*(1+(a!=b))*math.prod(math.factorial(k) for k in u)
            if value:
                ops.append((a,b,l,(-value*pow(2,-1,P))%P))
    return ops
