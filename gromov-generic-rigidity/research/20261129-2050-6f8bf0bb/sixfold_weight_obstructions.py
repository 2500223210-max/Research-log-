from itertools import product
from collections import Counter
from functools import lru_cache
import sys
import os
from pathlib import Path
sys.path.insert(0,os.environ.get("SIXFOLD_PATH",str(Path(__file__).resolve().parents[1]/"20261130-0026-7bd9a842"/"sixfold")))
import certificate as h
g=h.g
@lru_cache(None)
def fixed(k,w,p,slot_shift,positive):
    cycles=[]
    S=set(range(6))
    while S:
        i=next(iter(S));cy=[]
        while i in S:
            S.remove(i);cy.append(i);i=p[i]
        cycles.append(cy)
    start=1 if positive else 0
    dp={(0,(0,0,0)):1}
    for cyc in cycles:
        W=[sum(h.m.weights[i][j] for i in cyc) for j in range(3)]
        nxt=Counter()
        for (t,v),cnt in dp.items():
            for a in range(start,1+(k-t)//len(cyc)):
                nxt[t+a*len(cyc),tuple((v[j]+a*W[j])%3 for j in range(3))]+=cnt
        dp=nxt
    return dp.get((k,tuple((x-y)%3 for x,y in zip(w,slot_shift))),0)
def dim(d,w,trans,slot,positive=False):
    # signed character sum as integer by pairing conjugates (orders dividing six)
    tot=0
    for perm,phase in trans:
        factor={1:2,96:-2}.get(phase)
        if factor is None:
            o=next(i for i in (3,4,6) if pow(phase,i,97)==1)
            factor={3:-1,4:0,6:1}[o]
        slots=[(0,0,0)] if slot==0 else [tuple(slot*a for a in h.m.weights[i]) for i in range(6) if perm[i]==i]
        tot+=factor*sum(fixed(d,w,perm,z,positive) for z in slots)
    assert tot%(2*len(trans))==0
    return tot//(2*len(trans))
def go(w,trans):
    active=0;total=0
    for d in range(30,2,-1):
        fresh=dim(d,w,trans,0,True)
        eq=dim(d+1,w,trans,1)-dim(d,w,trans,2)-dim(d,w,trans,0)+fresh
        active=max(0,active-eq)+fresh
        total+=fresh
    return total,active
def flip(k):
    return tuple((i+3)%6 if i%3==k else i for i in range(6))
def swap(a,b):
    return tuple((b if i%3==a else a if i%3==b else i%3)+3*(i//3) for i in range(6))

if __name__=='__main__':
    for w,gens in [
        ((0,0,0),[tuple((i+1)%6 for i in range(6))]),
        ((0,0,1),[flip(0),flip(1)]),
        ((0,1,1),[flip(0),swap(1,2)]),
        ((0,0,1),[g.comp(flip(0),swap(0,1))]),
        ((0,1,1),[g.comp(flip(0),swap(1,2))]),
        ((1,1,1),[tuple((i%3+1)%3+3*(i//3) for i in range(6))])]:
        g.generators=lambda _,ww:gens
        for ch in product(*(range(len(g.powers(a))) for a in gens)):
            T=h.transformations('local',w,ch)
            print(w,[len(g.powers(a)) for a in gens],ch,go(w,T),flush=True)
