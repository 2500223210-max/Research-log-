"""First-order obstruction on squarefree coefficient classes (t=1,2,3)."""
from itertools import combinations
import numpy as np
from codazzi_quotient_gradient import echelon

def test(k):
    rng=np.random.Generator(np.random.PCG64(49129+k))
    pairs=list(combinations(range(k),2))
    coeff=rng.integers(0,101,(k,len(pairs)),dtype=np.int32)
    for t in (1,2,3):
        cols=[(j,frozenset(w)) for j in range(k) for w in combinations(set(range(k))-{j},t-1)]
        rows=[(i,frozenset(u)) for i in range(k) for u in combinations(set(range(k))-{i},t+1)]
        ix={a:b for b,a in enumerate(rows)}
        mat=np.zeros((len(rows),len(cols)),dtype=np.int32)
        for h,(j,w) in enumerate(cols):
            for l,(a,b) in enumerate(pairs):
                c=coeff[j,l]
                if j in (a,b):continue
                if a not in w and b not in w:mat[ix[j,w|{a,b}],h]-=2*c
                for i,v in ((a,b),(b,a)):
                    if i not in w and v not in w:mat[ix[i,w|{j,v}],h]+=c
        _,piv=echelon(mat%101)
        print(k,t,mat.shape,len(piv),flush=True)
        assert len(piv)==len(cols)
if __name__=='__main__':
    import sys
    for k in list(map(int,sys.argv[1:])) or [8]:test(k)
