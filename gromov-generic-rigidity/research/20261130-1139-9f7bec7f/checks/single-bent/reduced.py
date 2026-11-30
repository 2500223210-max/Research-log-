"""Finite local dual equations for the single chi=1 bent dual-anchor graph."""
from collections import defaultdict
from functools import lru_cache
from itertools import product
from math import comb
from pathlib import Path
import argparse
import sympy as sy
import subprocess

HERE=Path(__file__).resolve().parent


@lru_cache(None)
def weights(has_T):
    V,H,T=sy.symbols('V H T')
    T=T if has_T else sy.Integer(0)
    result={}
    for side in (0,1):  # fixed X, or fixed Y
        X,Y=(1,1+V) if side==0 else (1+V,1)
        R=Y-X-T
        Wi=2*T-H if side==0 else H
        Ms=(0,H-T,H-T-Y,T) if side==0 else (0,0,-X,H)
        As=(2*(H-1),X,X,Y-2)
        for term,(mi,ma) in enumerate(zip(Ms,As)):
            pol=sy.Poly(R*mi-Wi*ma,V,H,*([T] if has_T else []))
            result[side,term]=[(tuple(e)+( () if has_T else (0,) ),int(c))
                                for e,c in pol.terms() if c]
    return result


@lru_cache(None)
def multiply_binomial(d,power):
    coeffs={d:1}
    for _ in range(power):
        new=defaultdict(int)
        for index,a in coeffs.items():
            new[index]+=a*index
            new[index+1]+=a*(index+1)
        coeffs=new
    return list(coeffs.items())


def states(m,has_T):
    if m<0:return
    for d in range(m+1):
        for a in range(d+1):
            for b in range(d-a+1):
                if has_T:
                    for c in range(d-a-b+1):yield a,b,c,d-a-b-c
                else:yield a,b,d-a-b,0


def build(m,has_T):
    columns=[]; rows=set(); Ws=weights(has_T)
    for a,b,c,d in states(m,has_T):
        col=defaultdict(int)
        for side in (0,1):
            fixed,other=(a,b) if side==0 else (b,a)
            for term,(shift,shift_H) in enumerate(((0,0),(-1,1),(-1,3),(1,1))):
                value=comb(1+shift,fixed)
                if not value:continue
                for e in range(min(1+shift,other)+1):
                    for h in range(min(shift_H,c)+1):
                        scalar=value*comb(1+shift,e)*comb(shift_H,h)
                        for (pv,ph,pt),factor in Ws[side,term]:
                            for vout,vc in multiply_binomial(other-e,pv):
                                for hout,hc in multiply_binomial(c-h,ph):
                                    for tout,tc in multiply_binomial(d,pt):
                                        col[side,vout,hout,tout]+=scalar*factor*vc*hc*tc
        actual={t:v for t,v in col.items() if v}
        columns.append(actual);rows.update(actual)
    # Only nonzero rows, in descending total degree to reveal the bounded-width staircase.
    row_index={t:i for i,t in enumerate(sorted(rows,key=lambda t:(-sum(t[1:]),t[3],t[2],t[0],t[1])))}
    return len(row_index),[{row_index[t]:v for t,v in col.items()} for col in columns]


def rank_Q(m,has_T):
    nr,cols=build(m,has_T)
    data=[f'{nr} {len(cols)}']
    for col in reversed(cols):
        data.append(str(len(col))+' '+ ' '.join(f'{i} {v}' for i,v in col.items()))
    rank=int(subprocess.run([str(HERE/'qrank')],input='\n'.join(data)+'\n',text=True,
                            capture_output=True,check=True).stdout)
    return len(cols),rank


if __name__=='__main__':
    args=argparse.ArgumentParser()
    args.add_argument('n',type=int);args.add_argument('J',type=int)
    inp=args.parse_args()
    n,J=inp.n,inp.J
    m=J-n+2
    total=0
    if m>=0:
        for z in range(0,m+1 if n>4 else 1):
            dimensions,rank=rank_Q(m-z,n>=4)
            copies=comb(z+n-5,n-5) if n>=5 else 1
            null=dimensions-rank
            print('block',n,J,z,m-z,dimensions,rank,null,copies,flush=True)
            total+=copies*null
    print('exact char0 defect',n,J,total,flush=True)
