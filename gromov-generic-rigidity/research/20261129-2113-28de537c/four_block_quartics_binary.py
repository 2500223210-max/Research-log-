"""Rank over F_2 of mixed quadratic products on four disjoint equal variable blocks."""
import argparse
import itertools
import random

def span_rank(block_size, generators_per_edge, seed):
    b=block_size
    rng=random.Random(seed)
    powers=[b**3,b**2,b,1]
    pivots={}
    rows=0
    for i,j in itertools.combinations(range(4),2):
        k,l=[x for x in range(4) if x not in (i,j)]
        for _ in range(generators_per_edge):
            vector=rng.getrandbits(b*b)
            pattern=sum(1 << (s*powers[i]+t*powers[j])
                        for s,t in itertools.product(range(b),repeat=2)
                        if (vector >> (s*b+t)) & 1)
            for u,v in itertools.product(range(b),repeat=2):
                row=pattern << (u*powers[k]+v*powers[l])
                rows+=1
                while row:
                    col=row.bit_length()-1
                    prior=pivots.get(col)
                    if prior is None:
                        pivots[col]=row
                        break
                    row^=prior
    return rows,b**4,len(pivots)
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('size',type=int)
    p.add_argument('edge',type=int)
    p.add_argument('seeds',type=int,nargs='+')
    args=p.parse_args()
    for seed in args.seeds:
        rows,cols,rank=span_rank(args.size,args.edge,seed)
        print('b',args.size,'t',args.edge,'seed',seed,'rows',rows,'columns',cols,'F2 rank',rank,flush=True)

