"""Degree-five determinantal quotient over F_101; Python 3 + numpy."""
import itertools as it
import random
import numpy as np

P=101
n=5
rng=random.Random(31703)
def basis(k):
    return list(it.combinations_with_replacement(range(n),k))
def add(a,b):
    return tuple(sorted(a+b))
def mult(a,b):
    c={}
    for u,x in a.items():
        for v,y in b.items():
            t=add(u,v)
            c[t]=(c.get(t,0)+x*y)%P
    return c
def accumulate(a,b,s):
    for k,v in b.items(): a[k]=(a.get(k,0)+s*v)%P
def det(rows,cols):
    out={}
    for seq in it.permutations(cols):
        p={():1}
        for i,j in zip(rows,seq): p=mult(p,A[i][j])
        sign=(-1)**sum(i>j for a,i in enumerate(seq) for j in seq[a+1:])
        accumulate(out,p,sign)
    return out

A=[]
for row in range(n):
    q=[[0]*n for _ in range(n)]
    for i,j in basis(2):
        q[i][j]=q[j][i]=0 if (i,j)==(0,0) else rng.randrange(P)
    A.append([{(k,):q[i][k] for k in range(n)} for i in range(n)])
mon=basis(5)
def vec(p): return [p.get(a,0) for a in mon]
def rank(a):
    a=np.array(a,dtype=np.int64)%P
    r=0
    for i in range(a.shape[1]):
        inds=np.flatnonzero(a[r:,i])
        if not len(inds): continue
        j=r+inds[0]
        a[[r,j]]=a[[j,r]]
        a[r]=a[r]*pow(int(a[r,i]),-1,P)%P
        a[r+1:]=(a[r+1:]-a[r+1:,i,None]*a[r])%P
        r+=1
        if r==len(a):break
    return r
rels=[]
for i,j in it.product(range(n),repeat=2):
    p=det([a for a in range(n) if a!=i],[a for a in range(n) if a!=j])
    rels.extend(vec(mult(p,{(k,):1})) for k in range(n))
base=rank(rels)
print('ideal rank',base)
pairs=list(it.combinations(range(n),2))
K={(i,j):{a:((-1)**(i+j))*v%P for a,v in det(range(3),[k for k in range(n) if k not in (i,j)]).items()} for i,j in pairs}
def sk(i,j):
    if i==j: return {}
    if i<j: return K[i,j]
    return {t:-v for t,v in K[j,i].items()}
rows=[]
for B,C in it.combinations(basis(2),2):
    pol={}
    for i in range(2):
        for j in range(2):
            accumulate(pol,mult(sk(B[i],C[j]),{add((B[1-i],),(C[1-j],)):1}),1)
    rows.append(vec(pol))
print('augmented rank',rank(rels+rows),'difference',rank(rels+rows)-base)
ambient=list(it.product(basis(2),pairs))
van=[]
for row,s,j in it.product(range(n),repeat=3):
    p={}
    for i in range(n):
        if i==j: continue
        B=(min(i,j),max(i,j))
        for k in range(n):
            idx=(add((k,),(s,)),B)
            p[idx]=(p.get(idx,0)+(1 if i<j else -1)*A[row][i].get((k,),0))%P
    van.append([p.get(idx,0) for idx in ambient])
print('ambient',len(ambient),'vanishing rank',rank(van),'upper bound',len(ambient)-rank(van))
def embed(row,b0,b1,multiplier):
    idx={m:i for i,m in enumerate(b1)}
    w=[0]*len(b1)
    for m,v in zip(b0,row):
        if v: w[idx[add(m,multiplier)]]=v
    return w
b6,b7=basis(6),basis(7)
minor4=[det([a for a in range(n) if a!=i],[a for a in range(n) if a!=j]) for i,j in it.product(range(n),repeat=2)]
def relations(k):
    bs=basis(k)
    return [[s.get(m,0) for m in bs] for p in minor4 for b in basis(k-4) for s in [mult(p,{b:1})]]
rel6=relations(6)
print('degree six quotient',len(b6)-rank(rel6),'six lifted Plucker rank',rank(rel6+[embed(row,mon,b6,(0,)) for row in rows]))
rel7=relations(7)
z6=[[int(c==add(m,(0,))) for c in b7] for m in b6]
print('degree seven with z0 degree six',rank(rel7+z6),len(b7))
