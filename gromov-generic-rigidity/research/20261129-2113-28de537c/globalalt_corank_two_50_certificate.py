from itertools import combinations, combinations_with_replacement, permutations, product
import numpy as np
p=101
def red(X):
 X=X.copy()%p; piv=[]; i=0
 for j in range(X.shape[1]):
  nz=np.flatnonzero(X[i:,j])
  if not len(nz):continue
  k=i+nz[0];X[[i,k]]=X[[k,i]]
  X[i]=X[i]*pow(int(X[i,j]),-1,p)%p
  col=X[:,j].copy();col[i]=0;X=(X-col[:,None]*X[i])%p
  piv.append(j);i+=1
  if i==len(X):break
 return X,piv
def det(L,I,J):
 a=np.zeros(len(L),dtype='int64')
 for q in permutations(range(len(I))):
  sign=(-1)**sum(q[i]>q[j] for i,j in combinations(range(len(I)),2))
  a+=sign*np.prod(np.stack([L[:,i,J[q[k]]] for k,i in enumerate(I)],axis=1),axis=1)
 return a%p
rng=np.random.default_rng(137)
S=list(combinations_with_replacement(range(5),2))
Q=rng.integers(0,p,(5,5,5));Q=(Q+Q.transpose(0,2,1))%p;Q[:,0,0]=0
hs=np.array([(1,)+z for z in product(range(6),repeat=4) if sum(z)<=5]);L=np.einsum('djk,hk->hdj',Q,hs)%p
_,pv=red(np.stack([Q[:,i,j]*(1+(i!=j)) for i,j in S],axis=1))
slots=[S[i] for i in range(15) if i not in pv]
pairs=list(combinations(range(5),2));j3=list(combinations(range(5),3));j4=list(combinations(range(5),4));J=np.stack([h*det(L,I,K) for I in j4 for K in j4 for h in hs.T],axis=1)%p
V=np.zeros((len(hs),len(slots),5),dtype='int64')
for a,(i,j) in enumerate(slots):
 V[:,a,i]+=hs[:,j];V[:,a,j]+=hs[:,i]
R,I=red(J.T);rk=len(I);print('ideal rank',rk,'slots',slots)
def project(B):
 return (B-R[:rk].T@B[I])%p
out=[]
for T in j3:
 K=np.stack([(-1)**(i+j-1)*det(L,T,[a for a in range(5) if a not in (i,j)]) for i,j in pairs],axis=1)%p
 row=[]
 for a,b in combinations(range(10),2):
  W=np.stack([V[:,a,i]*V[:,b,j]-V[:,a,j]*V[:,b,i] for i,j in pairs],axis=1)
  row.append((W*K).sum(axis=1)%p)
 out.append(project(np.array(row).T))
print('joint rank',len(red(np.vstack(out))[1]))
print('single rank',[len(red(x)[1]) for x in out])
