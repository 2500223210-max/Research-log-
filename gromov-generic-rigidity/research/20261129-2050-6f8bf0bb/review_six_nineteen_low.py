"""Direct low homogeneous ranks for the fixed six-by-nineteen graph."""
from pathlib import Path
import os
import sys,itertools
import numpy as np
BASE=Path(os.environ.get('SIXFOLD_PATH',Path(__file__).resolve().parents[1]/'20261130-0026-7bd9a842'/'sixfold'))
sys.path.insert(0,str(BASE))
import field as ff
P=ff.P
edges=list(itertools.combinations(range(6),2))
pairs=list(itertools.combinations_with_replacement(range(6),2))
opposite=[(0,3),(1,4),(2,5)]
normal=[[p] for p in edges if p not in opposite]+[opposite]
beta=[3,5,7,-1,-3,11]
for d in (0,1,2):
  mons=ff.mono(d); nxt=ff.mono(d+1); index={u:i for i,u in enumerate(mons)}
  cols=6*len(nxt)+13*len(mons)
  a=np.zeros((len(pairs)*len(mons),cols),np.float32)
  for s,(i,j) in enumerate(pairs):
    for v,u in enumerate(nxt):
      for k,l in [(i,j),(j,i)]:
        if u[k]:
          z=list(u);z[k]-=1
          a[s*len(mons)+index[tuple(z)],l*len(nxt)+v]+=u[k]
    for h,group in enumerate(normal):
      val=int((i,j) in group)*2
      if i==j:
        val+=sum(-4*beta[i] for k,l in group if k%2==l%2==i%2 and i not in (k,l))
      if val:
        ix=np.arange(len(mons))
        a[s*len(mons)+ix,6*len(nxt)+h*len(mons)+ix]=val%P
  print(d,a.shape,len(ff.echelon(a)))
