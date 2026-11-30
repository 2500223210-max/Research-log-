"""Test the same target's first single-F obstruction independently at ordinary order 6."""
from math import comb
from pathlib import Path
import sys
import numpy as np
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'dense-reconstruction'))
from check_dense import compositions, one_end_compatibility_at_center

n=6
seed=21130026
lex=[a for k in range(n+1) for a in compositions(k,n)]
def colex(a):
    total=0
    index=0
    for j,power in enumerate(a):
        total+=power
        index+=comb(total+j,j+1)
    return index
order=np.array([colex(a) for a in lex],dtype=np.int64)
assert sorted(order)==list(range(comb(2*n,n)))
for p in [1009,1013]:
    data={}
    for i in range(n):
        for j in range(i,n):
            rng=np.random.default_rng(np.random.SeedSequence([seed,i,j]))
            # Require exact identity with the actual run's degree-33 generation,
            # independent of random-number-generator vectorization conventions.
            full=rng.integers(-24000,24000,comb(n+33,n),dtype=np.int16)
            data[i,j]=full[order]%p
    value=one_end_compatibility_at_center(n,p,data)
    print(f'n={n} q=20 p={p} seed={seed} single_F_obstruction={value}')
    assert value
