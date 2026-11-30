"""Square high-only centered Taylor blocks, one Boolean harmonic chain at a time."""
import argparse
from collections import defaultdict
from math import comb


def states(m, j, minimum, maximum):
    return sorted(((s,a,b) for s in range(m+1) for a in (0,1) for b in (0,1)
                   if minimum <= j+s+a+b <= maximum), key=lambda t:(sum(t), t))


def column(j, s, a, b):
    out=defaultdict(int)
    ell=j+s
    out[s,a,b] += ell*(ell-1)
    out[s-1,a,b] += 2*s*(ell-1)
    out[s-2,a,b] += s*(s-1)
    if a:
        for x in (0,1):
            out[s,x,b] -= ell
            out[s-1,x,b] -= s
    if a and b:
        for x in (0,1):
            for y in (0,1):
                out[s,x,y] += 1
    return out


def block(k,j):
    m=k-2*j
    ins=states(m,j,4,k)
    outs=states(m,j,2,k-2)
    assert len(ins)==len(outs)
    row={t:i for i,t in enumerate(outs)}
    return [{row[t]:v for t,v in column(j,*s).items() if t in row and v} for s in ins]


def det_mod(columns,p):
    """Sparse column elimination, retaining permutation sign of leading rows."""
    pivots={}
    permutation=[]
    value=1
    for col in columns:
        vec={i:v%p for i,v in col.items() if v%p}
        while vec:
            i=min(vec)
            factor=vec[i]
            if i not in pivots:
                value=value*factor%p
                inv=pow(factor,-1,p)
                pivots[i]={r:c*inv%p for r,c in vec.items()}
                permutation.append(i)
                break
            for r,c in pivots[i].items():
                v=(vec.get(r,0)-factor*c)%p
                if v:
                    vec[r]=v
                else:
                    vec.pop(r,None)
        else:
            return 0
    visited=set()
    for i in range(len(permutation)):
        if i not in visited:
            curr=i
            length=0
            while curr not in visited:
                visited.add(curr)
                length+=1
                curr=permutation[curr]
            if length%2==0:
                value=-value
    return value%p


def run(kmax, primes):
    print('k n j trivial_or_computed dimension '+ ' '.join(f'det_mod_{p}' for p in primes))
    for k in range(3,kmax+1):
        # j>=4 is covered in every dimension by the triangular spectral proof.
        for j in range(min(3,k//2)+1):
            M=block(k,j)
            values=[det_mod(M,p) for p in primes]
            assert any(values),(k,j,values)
            print(k,k+2,j,'computed',len(M),*values)
        if k>=8:
            print(k,k+2,'4..floor(k/2)','nonzero_by_diagonal_spectrum','-','-','-')


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--kmax',type=int,default=120)
    ap.add_argument('--primes',type=int,nargs='+',default=[1000000007,1000000009])
    args=ap.parse_args()
    run(args.kmax,args.primes)
