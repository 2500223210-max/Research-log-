"""Fourfold in target eight. Run from any directory with NumPy installed.
Uses the sibling fourfold-seven-rank.py for monomial ordering and elimination.
All kernel operations are exact modulo 1009.
"""
from itertools import combinations_with_replacement as comb
import math
import numpy as np
import importlib.util
from pathlib import Path
s=importlib.util.spec_from_file_location('old',Path(__file__).with_name('fourfold-seven-rank.py'))
old=importlib.util.module_from_spec(s);s.loader.exec_module(old)
P=1009
def shell(d):return [x for x in old.terms(d) if sum(x)==d]
def ker(A):return old.eliminate(A,kernel=True)[1].astype('int32')
I=old.PAIRS
seed=23
coef={}
for b in range(4):
 for e in old.terms(3):
  seed=48271*seed%2147483647
  if sum(e)>=2:coef[b,e]=seed%13-6
def matrix(j):
 # Homogeneous strain of (alpha_{j+1}, v_j), plus Hessian cubic times v_{j-1}.
 J=shell(j);T=shell(j+1);V=shell(j-1) if j else []
 ix={e:i for i,e in enumerate(J)}
 A=np.zeros((10*len(J),4*(len(T)+len(J))),dtype='int32')
 C=np.zeros((len(A),4*len(V)),dtype='int32')
 for h,(i,k) in enumerate(I):
  for axis,comp in [(i,k),(k,i)]:
   for p,e in enumerate(T):
    if e[axis]:
     u=list(e);u[axis]-=1;A[h*len(J)+ix[tuple(u)],comp*len(T)+p]+=e[axis]
  for (b,e),val in coef.items():
   u=list(e);fac=u[i];u[i]-=1;fac*=u[k];u[k]-=1
   if fac==0:continue
   if sum(u)==0:
    jj=np.arange(len(J));A[h*len(J)+jj,4*len(T)+b*len(J)+jj]-=2*val*fac
   else:
    for v,ev in enumerate(V):
     w=tuple(np.add(ev,u)); C[h*len(J)+ix[w],b*len(V)+v]-=2*val*fac
 return A,C
V=np.empty((0,4),dtype='int32') # initial free constant covectors
low=np.eye(4,dtype='int32')
for j in range(8):
 A,C=matrix(j);B=np.column_stack((C@V%P,A))%P
 K=ker(B);oldcols=V.shape[1]
 # Retain exactly the components of the original two-jet projection.
 if j<=1:low=np.vstack((low@K[:oldcols]%P,K[oldcols:]))
 elif j==2:low=np.vstack((low@K[:oldcols]%P,K[-4*len(shell(j)):]))
 else:low=low@K[:oldcols]%P
 V=K[-4*len(shell(j)):]
 deficient=len(B)-B.shape[1]+K.shape[1]
 print(j, 'hom kernel',A.shape[1]-old.eliminate(A), 'full kernel',K.shape[1], 'low rank',old.eliminate(low),'new conormal',deficient,flush=True)
 assert K.shape[1]==[14,30,50,70,84,84,60,56][j]
 assert old.eliminate(low)==[14,30,50,50,50,50,40,36][j]
 assert deficient==[0,0,0,0,0,0,0,56][j]
 if j==7:
  L=ker(B.T);print('top span',old.eliminate(L.T.reshape(-1,10,len(shell(j))).transpose(0,2,1).reshape(-1,10)),flush=True)
assert old.eliminate(L.T.reshape(-1,10,len(shell(7))).transpose(0,2,1).reshape(-1,10))==6
for j in range(3,8):
 y=shell(j);s7=shell(7); idx={e:i for i,e in enumerate(s7)}
 S=np.zeros((L.shape[1],len(shell(9-j)), len(y)),dtype='int32')
 for p,v in enumerate(shell(9-j)):
  for i,e in enumerate(y):
   for h,(a,b) in enumerate(I):
    u=list(e);fac=u[a];u[a]-=1;fac*=u[b];u[b]-=1
    if fac:S[:,p,i]+=fac*L[h*len(s7)+idx[tuple(np.add(u,v))]]
 print('scalar',j,old.eliminate(S.reshape(-1,len(y))),len(y),flush=True)
 assert old.eliminate(S.reshape(-1,len(y)))==[20,35,56,84,100][j-3]
