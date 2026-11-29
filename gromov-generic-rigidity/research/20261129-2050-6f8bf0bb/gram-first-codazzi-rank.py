import numpy as np,itertools as it,sys
n=int(sys.argv[1]); P=101
def piv(a,ret=False):
 a=a.copy()%P; m,k=a.shape;i=0;pcs=[]
 for j in range(k):
  rr=np.flatnonzero(a[i:,j])
  if not len(rr):continue
  t=i+rr[0];a[[i,t]]=a[[t,i]];a[i]=a[i]*pow(int(a[i,j]),-1,P)%P
  rows=np.flatnonzero(a[:,j]);rows=rows[rows!=i]
  a[rows,j:]=(a[rows,j:]-a[rows,j,None]*a[i,j:])%P
  pcs.append(j);i+=1
  if i==m:break
 if not ret:return i
 free=list(set(range(k))-set(pcs));out=np.zeros((k,len(free)),int);out[free]=np.eye(len(free),dtype=int);out[pcs]=-a[:i,free];return out%P
def basis(d):
 ss=list(it.combinations(range(n),d));tt=list(it.combinations(range(n),d-2)); a=np.array([[set(t)<=set(s) for s in ss] for t in tt],int)
 b=piv(a,True);out=np.zeros((n,)*d+(b.shape[1],),dtype=int)
 for i,s in enumerate(ss):
  for t in it.permutations(s):out[t]=b[i]
 return out
h=basis(2);z=basis(3); E=list(it.combinations(range(n),2))
rows=[]
for w in range(n):
 for a,(i,j) in enumerate(E):
  for k,l in E[a:]:
   rows.append((np.outer(h[i,k],z[j,l,w])+np.outer(h[j,l],z[i,k,w])-np.outer(h[i,l],z[j,k,w])-np.outer(h[j,k],z[i,l,w])).ravel())
a=np.array(rows);print(a.shape,piv(a),flush=True)
