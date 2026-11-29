"""Raw coordinate differential of the degree-two ordinary metric of a quadratic graph."""
from itertools import combinations_with_replacement
from random import Random
from collections import defaultdict
from math import comb
import numpy as np

n=8;P=97;M=17
W=[2*i-7 for i in range(n)]
pairs=list(combinations_with_replacement(range(n),2))
rng=Random(8911)
beta={ij:rng.randrange(1,P) for ij in pairs}
def wt(m):return sum(W[i] for i in m)%M
group=defaultdict(list)
for ij in pairs:group[wt(ij)].append(ij)
F=[(wt((i,)),{(i,):1}) for i in range(n)]
half=pow(2,-1,P)
for h,slots in group.items():
    if h==0:
        F.extend((0,{s:half}) for s in slots)
    else:
        b=slots[0]
        for s in slots[1:]:
            F.append((h,{s:half,b:-half*beta[s]*pow(beta[b],-1,P)%P}))
assert len(F)==30
mons=[list(combinations_with_replacement(range(n),d)) for d in range(4)]
def raw(w):
    rows={(ij,a):k for k,(ij,a) in enumerate((ij,a) for d in range(3) for a in mons[d] for ij in pairs if (wt(ij)+wt(a))%M==w)}
    cols=[(f,m) for d in range(1,4) for m in mons[d] for tau,f in F if (wt(m)+tau)%M==w]
    A=np.zeros((len(rows),len(cols)),dtype=np.int64)
    for k,(f,m) in enumerate(cols):
        for g,c in f.items():
            if len(m)+len(g)>4:continue
            for ij in pairs:
                i,j=ij
                coeff=c*(g.count(i)*m.count(j)+g.count(j)*m.count(i))
                if not coeff:continue
                a=list(g+m);a.remove(i);a.remove(j);a=tuple(sorted(a))
                A[rows[(ij,a)],k]+=coeff
    A%=P;r=0
    for j in range(A.shape[1]):
        hits=np.flatnonzero(A[r:,j])
        if len(hits)==0:continue
        t=r+int(hits[0]);A[[r,t]]=A[[t,r]]
        if r+1<A.shape[0]:
            scale=A[r+1:,j]*pow(int(A[r,j]),-1,P)%P
            A[r+1:,j:]=(A[r+1:,j:]-scale[:,None]*A[r:r+1,j:])%P
        r+=1
        if r==A.shape[0]:break
    return A.shape,r
res=[raw(w) for w in range(M)]
print(res)
assert sum(s[0] for s,r in res)==1620
assert all(s[0]==r for s,r in res)
