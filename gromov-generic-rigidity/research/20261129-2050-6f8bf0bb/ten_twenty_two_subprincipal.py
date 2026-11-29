"""Reconstruct all cubic normal velocities of the same genuine finite-fiber tangent."""
import inspect
import math
import random
import sys

import numpy as np
import ten_twenty_two_characteristic as base

m=base.m
P=m.P
pairs=m.pairs
n=10

def recover(allH,coeff,normals,anchors,beta):
    rng=random.Random(8911)
    for h,num in enumerate(m.counts):
        slots=[s for s in pairs if sum(m.weights[i] for i in s)%5==h]
        for j,s in enumerate(slots):
            draw=[int(j==a) if j<num else rng.randrange(1,P) for a in range(num)]
            assert draw==beta[s]
    curves={}
    for s in pairs:
        h=sum(m.weights[i] for i in s)%5
        for t in (3,4,5):
            z={u:rng.randrange(-6,7) for u in m.degree(t,h)}
            if t==3:curves[s]=z
    G3=np.zeros((22,55,10),np.int32)
    for slot,s in enumerate(normals):
        h=sum(m.weights[i] for i in s)%5
        for u,v in curves[s].items():
            val=(v-sum(b*curves[a][u] for a,b in zip(anchors[h],beta[s])))*math.prod(math.factorial(v) for v in u)
            for j,(k,l) in enumerate(pairs):
                if u[k]==0:continue
                rem=list(u);rem[k]-=1;rem[l]-=1
                if min(rem)>=0:G3[slot,j,rem.index(1)]=val%P
    dG3=np.zeros_like(G3)
    for w in range(5):
        # Pair input and output monomials using the same w-slot grading as in the dual code.
        # Differentiating a potential removes the variable weight of that derivative.
        def sw(s):return sum(m.weights[j] for j in s)%5
        rowoff={};nr=0
        for s in pairs:
            rowoff[s]=nr;nr+=len(m.degree(3,(w-sw(s))%5))
        normaloff={};col=0
        for s in normals:
            normaloff[s]=col;col+=len(m.degree(3,(w-sw(s))%5))
        horiz={}
        for j in range(10):
            horiz[j]=col;col+=len(m.degree(4,(w-m.weights[j])%5))
        A=np.zeros((nr,col+1),np.int32)
        for js,s in enumerate(pairs):
            i,j=s;ch=(w-sw(s))%5;run=m.degree(3,ch)
            shift=rowoff[s]
            for k,l in ((i,j),(j,i)):
                ix=m.idx(4,(w-m.weights[l])%5)
                for t,u in enumerate(run):
                    v=list(u);v[k]+=1
                    A[shift+t,horiz[l]+ix[tuple(v)]]+=v[k]
            for b,ss in enumerate(normals):
                if int(allH[b,js]):
                    assert sw(ss)==sw(s)
                    uidx=np.arange(len(run))
                    A[shift+uidx,normaloff[ss]+uidx]=(-2*int(allH[b,js]))%P
                for t,u in enumerate(run):
                    for k,c in enumerate(G3[b,js]):
                        if not u[k] or not c:continue
                        v=list(u);v[k]-=1
                        A[shift+t,col]-=2*int(c)*int(coeff[ss,tuple(v)])
        sol=base.ker(A%P)
        assert sol.shape[1]==1 and sol[-1,0]!=0
        sol=sol[:,0]*pow(int(sol[-1,0]),-1,P)%P
        for j,s in enumerate(normals):
            for t,u in enumerate(m.degree(3,(w-sw(s))%5)):
                v=int(sol[normaloff[s]+t])*math.prod(math.factorial(a) for a in u)
                for ll,(a,b) in enumerate(pairs):
                    rem=list(u);rem[a]-=1;rem[b]-=1
                    if min(rem)>=0:dG3[j,ll,rem.index(1)]=v%P
        print('recovered cubic',w,nr,col,flush=True)
    np.savez(sys.argv[-1],H=allH,H3=np.concatenate((G3,dG3)))
if __name__=='__main__':
    src=inspect.getsource(base.main).replace('    sel=[k for k,s in enumerate(sec) if s[1]<9]','    return recover(allH,coeff,normals,anchors,beta)\n    sel=[k for k,s in enumerate(sec) if s[1]<9]')
    env=dict(base.__dict__);env['recover']=recover
    exec(src,env);env['main']()
