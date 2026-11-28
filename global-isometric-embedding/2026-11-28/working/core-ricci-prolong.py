import itertools,sys,math,time
import numpy as np
p=1009
def bmat(n,seed):
 edges=list(itertools.combinations(range(n),2));q=len(edges)
 normals=list(itertools.combinations(range(q),2));triples=list(itertools.combinations(range(n),3))
 rowtypes=[(i,j,k,l) for i,j,k in triples for l in range(n) if l<=k]
 rng=np.random.default_rng(seed);h=rng.integers(0,p,(q,n,n),dtype=np.int32);h=(h+h.transpose(0,2,1))%p
 rd=len(normals);A=np.zeros((rd*q,rd*q),np.int32)
 for aidx,(al,be) in enumerate(normals):
  for r,(i,j,k,l) in enumerate(rowtypes):
   for u,v,w,s in ((i,j,k,1),(j,k,i,1),(i,k,j,-1)):
    col=aidx*q+edges.index((u,v));A[al*rd+r,col]=s*h[be,w,l];A[be*rd+r,col]=-s*h[al,w,l]
 return A%p,edges,triples,normals
def echelon(A,need_null):
 A=A.copy(); m,n=A.shape; piv=[];rank=0
 for col in range(n):
  if rank==m:break
  nz=np.flatnonzero(A[rank:,col])
  if not len(nz):continue
  i=rank+nz[0]
  if rank!=i:A[[i,rank]]=A[[rank,i]]
  A[rank,col:]= (A[rank,col:]*pow(int(A[rank,col]),-1,p))%p
  row=A[rank,col:].copy()
  for s in range(rank+1,m,40):
   sl=slice(s,min(s+40,m));v=A[sl,col].copy()
   if np.any(v): A[sl,col:]=(A[sl,col:]-v[:,None]*row)%p
  piv.append(col);rank+=1
 if not need_null:return rank
 free=sorted(set(range(n))-set(piv));N=np.zeros((n,len(free)),np.int32)
 N[free,np.arange(len(free))]=1
 for i in range(rank-1,-1,-1):
  c=piv[i]
  # prevent overflow for large matrices, use int64 accumulator
  N[c]=( -(A[i,c+1:].astype(np.int64) @ N[c+1:].astype(np.int64)) )%p
 return N
def analyze(n):
 t=time.time();B,edges,triples,normals=bmat(n,59231);K=echelon(B,True)
 q=len(edges);z=len(normals);r=K.shape[1]; print('K',n,r,time.time()-t,flush=True)
 W=np.zeros((len(triples)*z,n*r),np.int32); C=K.reshape(z,q,r)
 for i in range(n):
  for tix,tri in enumerate(triples):
   if i in tri:
    j=tri.index(i);el=tuple(v for v in tri if v!=i);W[tix*z:(tix+1)*z,i*r:(i+1)*r]=(-1)**j*C[:,edges.index(el),:]
 N=echelon(W%p,True); dims=[r,N.shape[1]]
 for order in range(2,10):
  rprev, rcur=dims[-2:]
  if not rcur:break
  P=np.zeros((q*rprev,n*rcur),np.int32); A=N.reshape(n,rprev,rcur)
  for ei,(i,j) in enumerate(edges):
   P[ei*rprev:(ei+1)*rprev,i*rcur:(i+1)*rcur]=A[j]
   P[ei*rprev:(ei+1)*rprev,j*rcur:(j+1)*rcur]=-A[i]
  N=echelon(P%p,True);dims.append(N.shape[1]); print('order',n,order,dims[-1],time.time()-t,flush=True)
 print('dims',n,dims,flush=True)
for n in map(int,sys.argv[1:]):analyze(n)
