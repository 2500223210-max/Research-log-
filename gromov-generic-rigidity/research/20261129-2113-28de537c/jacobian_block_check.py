import numpy as np
from itertools import combinations, combinations_with_replacement
p = 101

def pivots(A):
 A=A.copy()%p; n,m=A.shape; i=0; cols=[]; sign=1; prod=1
 for j in range(m):
  if i==n:break
  nz=np.flatnonzero(A[i:,j])
  if not len(nz):continue
  k=i+nz[0]
  if k!=i:A[[i,k]]=A[[k,i]];sign=-sign
  z=int(A[i,j]);prod=prod*z%p
  A[i,j:]=A[i,j:]*pow(z,-1,p)%p
  if i+1<n:
   B=A[i+1:,j:]
   A[i+1:,j:]=(B-B[:,0,None]*A[i,j:])%p
  cols.append(j);i+=1
 return cols,sign*prod%p,A

import sys
def calc(b,s):
 p=101;state=17
 def draw():
  nonlocal state
  state=48271*state%2147483647;return state%p
 Ms={}
 for pair in combinations(range(4),2):
  mat=np.zeros((s,b*b),dtype=np.int64);mat[:,:s]=np.eye(s,dtype=np.int64)
  for i in range(s):
   for j in range(s,b*b):mat[i,j]=draw()
  Ms[pair]=mat.reshape(s,b,b)
 M,N,O,R,S,T=[Ms[k] for k in combinations(range(4),2)]
 pairs=list(combinations_with_replacement(range(b),2))
 tris=list(combinations_with_replacement(range(b),3))
 A=np.zeros((len(tris),b,len(pairs),s),dtype=np.int64)
 for z,pair in enumerate(pairs):
  for i in range(b):A[tris.index(tuple(sorted(pair+(i,)))),:,z,:]+=M[:,i,:].T
 A=A.reshape(len(tris)*b,-1)
 B=np.zeros((len(pairs),b,b,s,s),dtype=np.int64)
 for i in range(b):
  for j in range(b):
   B[pairs.index(tuple(sorted([i,j])))]+=np.einsum('ax,by->xyab',M[:,i,:],N[:,j,:])
 B=B.reshape(len(pairs)*b*b,-1)
 B0=np.einsum('ab,cij->aijbc',np.eye(len(pairs),dtype=np.int64),R).reshape(len(pairs)*b*b,-1)
 B=np.column_stack([B0,B])
 C=np.column_stack([np.einsum('aij,bkl->ijklab',M,T).reshape(b**4,-1),
                    np.einsum('aik,bjl->ijklab',N,S).reshape(b**4,-1),
                    np.einsum('ail,bjk->ijklab',O,R).reshape(b**4,-1)])
 out=[]
 for Z in [A,B,C]:
  cols,det,_=pivots(Z);out.append((Z.shape,len(cols),det))
 print(b,s,out,flush=True)
if __name__=='__main__':
 for b in map(int, sys.argv[1:]):
  s=1
  while 3*s*s < b**4: s+=1
  calc(b,s)
