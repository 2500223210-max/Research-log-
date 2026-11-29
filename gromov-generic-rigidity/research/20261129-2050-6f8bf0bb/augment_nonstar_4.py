import numpy as np,itertools as it
from math import prod
p=101;n=4;r=5
gen=np.random.default_rng(7283)
X=gen.integers(0,p,(400,4)); X[:,0]=1
pairs=list(it.combinations_with_replacement(range(n),2)); N=len(X)
def inv(a):
 a=np.concatenate((a.copy()%p,np.eye(len(a),dtype=int)),axis=1)
 for i in range(len(a)):
  k=i+np.flatnonzero(a[i:,i])[0];a[[i,k]]=a[[k,i]];a[i]=a[i]*pow(int(a[i,i]),-1,p)%p
  z=a[:,i].copy();z[i]=0;a=(a-z[:,None]*a[i])%p
 return a[:,len(a):]
def rank(a):
 a=a.copy()%p;i=0
 for col in range(a.shape[1]):
  inds=np.flatnonzero(a[i:,col])
  if not len(inds):continue
  k=i+inds[0];a[[i,k]]=a[[k,i]];u=a[i]*pow(int(a[i,col]),-1,p)%p;a[i+1:]=(a[i+1:]-a[i+1:,col,None]*u)%p;i+=1
 return i
def mat(v):
 B=np.zeros((len(v),n,n),int)
 for k,(i,j) in enumerate(pairs):B[:,i,j]=B[:,j,i]=v[:,k]
 return B
def det(A):
 val=np.zeros(N,int)
 for s in it.permutations(range(n)):
  sg=(-1)**sum(s[i]>s[j] for i in range(n) for j in range(i+1,n))
  val+=sg*np.prod(A[:,range(n),s],axis=1)
 return val%p
S=gen.integers(0,p,(10,10))
Bs=mat(S[:5]);Hs=mat(S[5:]);Dual=mat(inv(S).T[5:]*np.array([1 if i==j else 51 for i,j in pairs])%p)
Cub=np.zeros((r,n,n,n),int)
for ijk in it.combinations_with_replacement(range(n),3):
 vals=gen.integers(0,p,r)
 for i,j,k in set(it.permutations(ijk)):Cub[:,i,j,k]=vals
grad=-np.einsum('jab,tkab,tcd->kjcd',Bs,Cub,Hs)%p
A=np.einsum('jab,sb->sja',Bs,X)%p
R=np.zeros((N,n),int);co=[]
for j in range(n+1):
 keep=[i for i in range(n+1) if i!=j];coef=(-1)**j
 co.append(coef*det(A[:,keep,:])%p)
 for k in range(n):
  deriv=np.zeros(N,int)
  for idx,i in enumerate(keep):
   z=A[:,keep,:].copy();z[:,idx,:]=Bs[i,:,k];deriv+=det(z)
  R+=coef*(deriv%p)[:,None]*(X@grad[k,j].T%p)
R%=p
au=[]
for i,j in it.combinations(range(n+1),2):
 keep=[v for v in range(n+1) if v not in (i,j)]
 au.append(det(np.concatenate((A[:,keep,:],R[:,None,:]),axis=1)))
mons=[np.prod(X[:,g],axis=1)%p for g in it.combinations_with_replacement(range(n),3)]
old=[x*y*z%p for x,y in it.combinations_with_replacement(co,2) for z in mons]
new=[x*y%p for x in co for y in au]
print(rank(np.array(old).T),rank(np.array(old+new).T))
