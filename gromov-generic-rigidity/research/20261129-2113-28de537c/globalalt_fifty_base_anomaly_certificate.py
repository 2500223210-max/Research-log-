import sys
from pathlib import Path
D=Path(__file__).resolve().parent
exec((D/'globalalt_corank_two_50_certificate.py').read_text())
from collections import Counter
def exps(d):
 return list(combinations_with_replacement(range(5),d))
T=exps(3); sq=exps(2);four=exps(4)
rows=5*len(sq)+len(four); cols=5*len(T)
O=np.zeros((rows,cols),dtype='int64')
for j in range(5):
 for m,I in enumerate(T):
  c=j*len(T)+m;O[5*len(sq)+four.index(tuple(sorted((j,)+I))),c]=1
  for i,k in Counter(I).items():
   L0=list(I);L0.remove(i);ir=sq.index(tuple(L0))
   for a in range(5):
    O[a*len(sq)+ir,c]+=k*Q[a,i,j]
H=np.stack([Q[:,i,j]*(1+(i!=j)) for i,j in S],axis=1)
rh,pv=red(H);free=[j for j in range(15) if j not in pv];comps=np.zeros((15,10),dtype='int64');comps[free]=np.eye(10,dtype='int64');comps[pv]=-rh[:,free]
B=np.zeros((rows,9),dtype='int64')
for j in range(1,5):
 for i in range(5):
  ir=sq.index((0,i));sf=S.index(tuple(sorted((i,j))))
  for a in range(5):B[a*len(sq)+ir]+=2*Q[a,0,j]*comps[sf,1:]
print('base and all translates',len(red(O)[1]),len(red(np.hstack((O,B)))[1]))
