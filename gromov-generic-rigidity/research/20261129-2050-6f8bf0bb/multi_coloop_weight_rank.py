"""Certify the weighted scalar kernel. Arguments: m r W h (h defaults to 2)."""
import sys,itertools,math,random,numpy as np
from functools import lru_cache
from quinary_deformation_rank import rank,P
m,r,W=map(int,sys.argv[1:4]); h=int(sys.argv[4]) if len(sys.argv)>4 else 2;n=m+h;q=n+r
def mons(w,N=n):
 if N==0:
  yield ();return
 wt=2 if N>m else 1
 for i in range(w//wt+1):
  for a in mons(w-wt*i,N-1):yield a+(i,)
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
@lru_cache(None)
def parts(a):
 return [(v,math.prod(math.comb(x,y) for x,y in zip(a,v))%P) for v in itertools.product(*(range(z+1) for z in a))]
Z=(0,)*n; es=[tuple(int(i==j) for i in range(n)) for j in range(n)]
E=[add(es[i],es[j]) for i,j in itertools.combinations(range(m),2)]
basis=es+E[:r]
D=[[add(es[i],es[i])] for i in range(m)]+[E[r:]]
rng=random.Random(691)
J={}
for a in mons(W+3,m):
 if sum(a)>=3:J[a+(0,)*h]=np.array([rng.randrange(P) for i in range(q)],np.int64)
for i,b in enumerate(basis):
 J[b]=np.eye(q,dtype=np.int64)[i]
zero=np.zeros(q,np.int64)
def jet(a):return J.get(a,zero)
# Solve the derivative recursions of the frame coefficients at the origin.
O=[]
for rule in D:
 coeff={}
 for a in sorted((a+(0,)*h for a in mons(W+1,m)),key=sum):
  v=sum((jet(add(a,b)) for b in rule),zero.copy())
  for b,c in parts(a):
   if b!=a:
    v-= c*(coeff[b]@np.array([jet(add(sub(a,b),h)) for h in basis]))
  coeff[a]=v%P
 O.append(coeff)
M=list(mons(W)); big=list(mons(W+1));idb={a:i for i,a in enumerate(big)}

# A row acting on raw partial derivatives of a scalar unknown.
@lru_cache(None)
def at(i,d):
 out=np.zeros(len(big),np.int64)
 for b in D[i]:out[idb[add(d,b)]]+=1
 for e,c in parts(d):
  if any(e[m:]):continue
  for b,v in zip(basis,O[i][e]):
   if v:out[idb[add(sub(d,e),b)]]-=c*v
 return out%P

# Compositions live on a one-weight-larger space; subtract before truncating.
def double(i,j,d):
 out=sum((at(j,add(d,b)) for b in D[i]),np.zeros(len(big),np.int64))
 for e,c in parts(d):
  if any(e[m:]):continue
  for b,v in zip(basis,O[i][e]):
   if v:out=out-c*v*at(j,add(sub(d,e),b))
 return out%P
rows=[at(i,d) for i in range(m+1) for d in mons(W-2)]
for i,j in itertools.combinations(range(m+1),2):
 for d in mons(W-3):rows.append((double(i,j,d)-double(j,i,d))%P)
A=np.array(rows); retained=set(M)
assert not np.any(A[:,[idb[a] for a in big if a not in retained]])
A=A[:,[idb[a] for a in M]].astype(np.float32)
print(m,r,h,W,A.shape,len(M)-rank(A),flush=True)
