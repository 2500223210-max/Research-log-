import numpy as np
from itertools import combinations_with_replacement
from functools import lru_cache
from math import factorial
import sys,time
p=101
@lru_cache(None)
def exps(k):return [(i,j,l,k-i-j-l) for i in range(k+1) for j in range(k-i+1) for l in range(k-i-j+1)]
@lru_cache(None)
def idx(k):return {a:i for i,a in enumerate(exps(k))}
pairs=list(combinations_with_replacement(range(4),2));pair={(i,j):u for u,(i,j) in enumerate(pairs)}
def piv(A,n):
 A=A.astype(np.int32)%p;r=0; piv=[]
 for c in range(n):
  z=np.flatnonzero(A[r:,c])
  if not len(z):continue
  i=r+z[0];A[[r,i]]=A[[i,r]]
  A[r,c:]=A[r,c:]*pow(int(A[r,c]),-1,p)%p
  B=A[r+1:,c:];B[:]=(B-B[:,0,None]*A[r,c:])%p
  piv.append(c);r+=1
  if r==len(A):break
 return A,piv
def null(A):
 B,pivcol=piv(A,A.shape[1]);free=sorted(set(range(A.shape[1]))-set(pivcol))
 X=np.zeros((A.shape[1],len(free)),dtype=np.int32);X[free]=np.eye(len(free),dtype=np.int32)
 for i in reversed(range(len(pivcol))):
  j=pivcol[i];X[j]=-(B[i,j+1:]@X[j+1:])%p
 return X
def compute(M=14,seed=17,nt=8):
 rng=np.random.Generator(np.random.PCG64(seed))
 Pcol=sum(sum(x[3]>=4 for x in exps(k)) for k in range(M+1));seen=0
 JJ=np.zeros((10,5),dtype=np.int32);upper=[u for u,(i,j) in enumerate(pairs) if j<3]
 JJ[upper]=rng.integers(p,size=(6,5));JJ[upper[0],4]=1
 for i in range(4):JJ[pair[i,3],i]=1
 # complementary basis K consists of the last five standard top-left entries
 kval=upper[1:]
 terms=[]
 for a in range(5):
  for dd in range(3,M+1):
   for _ in range(nt):
    h=exps(dd)[rng.integers(len(exps(dd)))];co=int(rng.integers(p))
    for z,(i,j) in enumerate(pairs):
     f=co*(1 if i==j else 2)*h[i]*(h[j]-(i==j))
     if not f:continue
     g=list(h);g[i]-=1;g[j]-=1;terms.append((a,z,dd-2,tuple(g),f%p))
 T={}; constraints=[]; topZ=None
 for k in reversed(range(M+1)):
  E=exps(k);N=len(E);loc=[i for i,a in enumerate(E) if a[3]<4];nloc=len(loc);w=nloc+Pcol
  D=np.zeros((5,N,Pcol),dtype=np.int32)
  for a,j,h,g,f in terms:
   if k+h>M:continue
   b=[tuple(x+y for x,y in zip(ex,g)) for ex in E]
   ids=[idx(k+h)[y] for y in b]
   mult=np.array([f*np.prod([factorial(int(z))//factorial(int(x)) for x,z in zip(ex,ex2)],dtype=np.int64)%p for ex,ex2 in zip(E,b)],dtype=np.int32)
   D[a]-=T[k+h][j,ids,:].astype(np.int32)*mult[:,None]
  D%=p
  U=np.zeros((10,N,w),dtype=np.uint8);Z=np.zeros((N,w),dtype=np.uint8)
  nextloc=0
  for c in range(N):
   if E[c][3]<4:Z[c,nextloc]=1;nextloc+=1
   else:Z[c,nloc+seen]=1;seen+=1
  for c in sorted(range(N),key=lambda c:-E[c][3]):
   ex=list(E[c]);ex[3]+=1
   for i in range(4):
    z=np.zeros(w,dtype=np.int32)
    for j in range(3):
     if ex[j]:
      take=ex[:];take[j]-=1;z-=U[pair[min(i,j),max(i,j)],idx(k)[tuple(take)]]
    U[pair[i,3],c]=z%p
   vec=np.vstack([U[pair[i,3],c] for i in range(4)]+[Z[c]]).astype(np.int32)
   A=JJ[upper]@vec;A[1:,nloc:]+=D[:,c];U[upper,c,:]=A%p
  res=[]
  for ex in exps(k+1):
   if ex[3]:continue
   for i in range(4):
    v=np.zeros(w,dtype=np.int32)
    for j in range(3):
     if ex[j]:
      take=list(ex);take[j]-=1;v+=U[pair[min(i,j),max(i,j)],idx(k)[tuple(take)]]
    res.append(v%p)
  B,pp=piv(np.array(res),nloc)
  assert len(pp)==nloc,(k,len(pp),nloc)
  Y=np.zeros((nloc,Pcol),dtype=np.int32)
  for j in reversed(range(nloc)):
   Y[j]=(-B[j,nloc:]-B[j,j+1:nloc]@Y[j+1:])%p
  constraints.append(B[nloc:,nloc:].copy())
  U=U.reshape(10*N,w)
  # Float products here sum at most nloc*10000 < 2^24.
  out=(U[:,:nloc].astype(np.float32)@Y.astype(np.float32)).astype(np.int32)+U[:,nloc:]
  T[k]=(out%p).astype(np.uint8).reshape(10,N,Pcol)
  if k==M: topZ=(((Z[:,:nloc].astype(np.float32)@Y.astype(np.float32)).astype(np.int32)+Z[:,nloc:])%p)
 R=np.vstack(constraints);X=null(R)
 print('M',M,'seed',seed,'rows',len(R),'params',Pcol,'conormal',X.shape[1],flush=True)
 # Leading scalar stress coefficient S(ξ)=det[J_iξ] P(ξ) and P have the same local osculating-rank at any ξ with det≠0.
 leading=topZ@X%p;E=exps(M)
 for x in [(0,0,0,1),(1,1,1,1),(1,2,3,1)]:
  rows=[]; dims=[]
  for d in range(5):
   for a in exps(d):
    if a[3]:continue
    vals=[]
    for b in E:
     val=1
     for h,l,xx in zip(a,b,x):
      if l<h:val=0;break
      val=val*(factorial(l)//factorial(l-h))*pow(xx,l-h,p)%p
     vals.append(val)
    rows.append(np.array(vals,dtype=np.int32)@leading%p)
   dims.append(len(piv(np.array(rows),leading.shape[1])[1]))
  print('x',x,'jet ranks',dims,flush=True)
 top=(T[M].reshape(-1,Pcol).astype(np.float32)@X.astype(np.float32)).astype(np.int64).reshape(10,len(E),-1)%p
 return top

def contact(top,t,M):
 s=top.shape[2];K=exps(M-t);U=exps(t+2)
 Mf=[np.prod([factorial(i) for i in a])%p for a in exps(M)]
 MT=(top*np.array(Mf,dtype=np.int32)[None,:,None])%p
 arr=np.zeros((len(K),s,len(U)),dtype=np.int32); Ua=np.array(U,dtype=np.int64)
 for pid,(i,j) in enumerate(pairs):
  w=Ua[:,i]*(Ua[:,j]-(i==j))*(1 if i==j else 2); ok=np.flatnonzero(w)
  base=Ua[ok].copy();base[:,i]-=1;base[:,j]-=1
  for k,b in enumerate(K):
   ids=[idx(M)[tuple(u)] for u in base+np.array(b)]
   arr[k][:,ok]+=MT[pid,ids,:].T*w[ok][None,:]
 A=arr.reshape(-1,len(U));B,ps=piv(A,A.shape[1])
 print(t,A.shape,len(ps),flush=True)

if __name__ == '__main__':
 top=compute(14,17,6)
 for t in range(1,14):
  contact(top,t,14)
