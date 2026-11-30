"""Integer co-kernel calculation for the chi=1 rotating end. Ordinary Newton bases."""
from collections import defaultdict
from functools import lru_cache
from itertools import product
from math import comb, prod
import argparse
import sympy as sp
import time
from exact import rank_integer

@lru_cache(None)
def exps(dim,d):
    if dim==0:return [()] if d==0 else []
    return [(i,)+j for i in range(d+1) for j in exps(dim-1,d-i)]
def upto(dim,d):
    return [b for j in range(d+1) for b in exps(dim,j)]

def coefficients(use_y):
    X,A,B,Y,Z=sp.symbols('X A B Y Z')
    WA=B-X-Y
    FA=[2*(A-1),X,X,X+Y-2]
    FX=[0,A-Y,A-Y-B,A-Y]
    FB=[0,0,-X,0]
    result=[]
    for wr,fr,restriction in [(2*Y-A,FX,{X:1,B:Z+1}),(A,FB,{B:1,X:Z+1})]:
        group=[]
        for a,f in zip(FA,fr):
            v=(wr*a-WA*f).subs(restriction)
            if not use_y:v=v.subs(Y,0)
            group.append([(mon,int(co)) for mon,co in sp.Poly(v,Z,A,Y).terms() if co])
        result.append(group)
    return result
@lru_cache(None)
def falling(k,i):
    return prod(range(k-i+1,k+1)) if i<=k else 0
@lru_cache(None)
def shifted_fall(i,h):
    return [(i-j,comb(i,j)*falling(h,j)) for j in range(min(i,h)+1)]
@lru_cache(None)
def power_times(i,e):
    ans={i:1}
    for _ in range(e):
        d=defaultdict(int)
        for j,c in ans.items():
            d[j]+=j*c;d[j+1]+=c
        ans=d
    return [(j,c) for j,c in ans.items() if c]
@lru_cache(None)
def shifted_times(i,shift,e):
    ans=defaultdict(int)
    for j,c in shifted_fall(i,shift):
        for k,b in power_times(j,e):ans[k]+=c*b
    return list(ans.items())

def build(n,J):
    assert n in (3,4)
    d=J-n+2
    if d<0:return [],0
    cols=upto(n,d)
    co=coefficients(n==4)
    rows=defaultdict(lambda:defaultdict(int))
    for idx,mon in enumerate(cols):
        X,A,B=mon[:3];Y=mon[3] if n==4 else 0
        for side, (restricted,other) in enumerate([(X,B),(B,X)]):
            if restricted>2:continue
            for sh,(h,ah) in enumerate([(0,0),(-1,1),(-1,3),(1,1)]):
                v=falling(1+h,restricted)
                if not v:continue
                for (ez,ea,ey),c in co[side][sh]:
                    for (iz,vz),(ia,va),(iy,vy) in product(shifted_times(other,1+h,ez),
                            shifted_times(A,ah,ea),power_times(Y,ey)):
                        rows[(side,iz,ia,iy)][idx]+=v*c*vz*va*vy
    rows=[v for k,v in sorted(rows.items(),key=lambda kv:(sum(kv[0][1:]),kv[0]))]
    return rows,len(cols)

if __name__=='__main__':
    cli=argparse.ArgumentParser()
    cli.add_argument('n',type=int);cli.add_argument('orders',type=int,nargs='+')
    cli.add_argument('--ascending',action='store_true')
    args=cli.parse_args()
    for J in args.orders:
        tm=time.monotonic();rows,N=build(args.n,J)
        if not args.ascending:
            rows=[{N-1-j:v for j,v in r.items()} for r in reversed(rows)]
        rank,bits=rank_integer(rows)
        print('n,J,rows,columns,rank,cokernel,bits,seconds',args.n,J,len(rows),N,rank,N-rank,bits,round(time.monotonic()-tm,2),flush=True)
