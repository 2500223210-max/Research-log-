"""Check the ordinary degree-two bending matrix and section at the same Vandermonde graph."""
from pathlib import Path
import os,sys,random
import numpy as np
from itertools import combinations_with_replacement
sys.path.insert(0,str(os.environ.get('SIXFOLD_PATH',Path(__file__).resolve().parents[1]/'20261130-0026-7bd9a842'/'sixfold')))
import field as ff
P=ff.P
n=8;L=28;e=10
N=np.array([[pow(i+1,j,P) for j in range(e)] for i in range(L)],dtype=np.int32)
piv,free,coef=ff.kernel(N.T)
A=np.zeros((L,len(free)),np.int32)
A[free,np.arange(len(free))]=1
A[piv]=coef.astype(np.int32)
assert not np.any(N.T@A%P)
rng=random.Random(642319)
lines=np.array([[rng.randrange(P) for _ in range(n)] for _ in range(L)],dtype=np.int32)
pairs=list(combinations_with_replacement(range(n),2))
square=np.stack([lines[:,i]*lines[:,j]%P for i,j in pairs])
section=square[[j<n-1 for i,j in pairs]]
section_rank=len(ff.echelon(section.astype(np.float32)))
assert section_rank==L
print('section',section.shape,section_rank)
H=square@A%P
d=2;mons=ff.mono(d,n);nxt=ff.mono(d+1,n);index={u:i for i,u in enumerate(mons)}
rows=len(pairs)*len(mons)
mat=np.zeros((rows,n*len(nxt)+A.shape[1]*len(mons)),np.float32)
for s,(i,j) in enumerate(pairs):
    for col,u in enumerate(nxt):
        for k,l in [(i,j),(j,i)]:
            if u[k]:
                v=list(u);v[k]-=1
                mat[s*len(mons)+index[tuple(v)],l*len(nxt)+col]+=u[k]
    r=np.arange(len(mons))
    for b,c in enumerate(H[s]):
        mat[s*len(mons)+r,n*len(nxt)+b*len(mons)+r]=int(c)
rank=len(ff.echelon(mat))
print('degree two',mat.shape,rank)
assert rank==rows
