import itertools
import random
import numpy as np
from ordinary_small_rank import rank
P=1009;n=6;N=10; rng=random.Random(19); shifts=28
v=np.array([[pow(i+1,j,P) for j in range(n)]for i in range(N)])
p=np.array([[rng.randrange(P) for j in range(n)] for a in range(shifts)])
W=np.array([[[rng.randrange(P) for j in range(n)]for k in range(n)] for a in range(shifts)])
W=(W+W.transpose(0,2,1))%P
C=np.array(list(itertools.combinations(range(N),7)))
coef=np.ones_like(C)
for k,c in enumerate(C):
 for j,i in enumerate(c):
  val=1
  for l in c:
   if i!=l:val=val*(int(i)-int(l))%P
  coef[k,j]=pow(val,-1,P)
def vec(S):
 c=[1]
 for i in S: c=[(a-(i+1)*b)%P for a,b in zip([0]+c,c+[0])]
 return np.array(c)
out=[];lp=p@v.T%P
for S in itertools.combinations(range(N),5):
 tau=vec(S);eta=vec(set(range(N))-set(S)); weight=eta@W@tau%P
 for t in range(1,9):
  X=(t*tau+p)%P;L=X@v.T%P; tmp=np.zeros((shifts,len(C)),dtype=np.int64)
  for j in range(7):
   m=coef[:,j][None,:]*(lp[:,C[:,j]]**2%P)%P
   for i in range(7):
    if i!=j:m=m*L[:,C[:,i]]%P
   tmp+=m
  Y=tmp*weight[:,None]%P
  out.append(np.column_stack((Y.sum(0)%P,Y.T@X%P)).reshape(-1))
print('evaluated matrix',np.shape(out),flush=True)
result = rank(np.array(out))
print('rank', result, flush=True)
assert result == 570
