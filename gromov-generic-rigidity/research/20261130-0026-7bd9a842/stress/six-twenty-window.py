"""Window powers of the C19 monomial minors inside the rotation-invariant character."""
from functools import lru_cache
from itertools import combinations_with_replacement
from importlib.util import spec_from_file_location,module_from_spec
from pathlib import Path
import numpy as np
spec=spec_from_file_location("counts",Path(__file__).with_name("six-twenty-character-count.py"))
m=module_from_spec(spec);spec.loader.exec_module(m)
@lru_cache(None)
def mons(d,n):
    if n==1:return [(d,)]
    return [(i,)+v for i in range(d+1) for v in mons(d-i,n-1)]
gens=[np.ones(6,dtype=int)]
for i in range(6):
    v=np.ones(6,dtype=int);v[i]-=1;v[(i+3)%6]+=1;gens.append(v)
@lru_cache(None)
def igens(b):return np.unique([sum(gens[i] for i in t) for t in combinations_with_replacement(range(7),b)],axis=0)
@lru_cache(None)
def irep(h,b,c):
    if h<6*b:return 0
    us=np.array(mons(h,6),dtype=np.int16)
    vv=us[(us@np.array(m.weights))%19==0];good=np.zeros(len(vv),bool)
    for v in igens(b):good|=np.all(vv>=v,axis=1)
    v=vv[good];f=[0]+[int(np.sum(np.all(v==np.roll(v,s,axis=1),axis=1))) for s in (1,2,3)]
    a,b1,c1,d=f[1],f[2],f[3],len(v)
    orbit={1:a,2:(b1-a)//2,3:(c1-a)//3,6:(d-b1-c1+a)//6}
    return sum(q for L,q in orbit.items() if L*c%6==0)
def best(K,c):
    off=0
    for d in range(K,2,-1):
        k=m.ch(d-6,c)
        obstruction=m.h(d+1,-1)-m.h(d,-2)-m.ch(d,c)+k
        guaranteed=sum(irep(j-6,j-d,c) for j in range(d+1,K+1))
        off=k+max(off-obstruction,guaranteed)
    return off
if __name__=='__main__':
    for K in (31,32,33):
        print(K,[best(K,c) for c in range(6)],flush=True)
