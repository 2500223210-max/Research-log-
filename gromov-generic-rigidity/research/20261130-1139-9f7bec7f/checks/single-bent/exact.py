"""Exact integer row-space reduction at x=A=B=1, of the rotating 3->5 endpoint."""
from collections import defaultdict
from functools import reduce
from math import comb,gcd
import sys,time

def mon(d):
    return [(x,a,j-x-a) for j in range(d+1) for x in range(j+1) for a in range(j-x+1)]
# Outputs: B (symgrad v)_AB - x (symgrad v)_xA;
# 2B(d_A - Bx) v_A - AB (symgrad v)_xB + (1+B^2 x^2+A^2)(symgrad v)_xA.
# term=(output, input component, derivative index or -1, coefficient, exponents of x,A,B)
terms=[]
def term(out,component,derivative,co,exp):terms.append((out,component,derivative,co,exp))
def sym(out,i,j,co,exp):
    term(out,i,j,co,exp);term(out,j,i,co,exp)
sym(0,1,2,1,(0,0,1));sym(0,0,1,-1,(1,0,0))
term(1,1,1,2,(0,0,1));term(1,1,-1,-2,(1,0,2))
sym(1,0,2,-1,(0,1,1))
for a in [(0,0,0),(2,0,2),(0,2,0)]:sym(1,0,1,1,a)

def primitive(row):
    row={i:v for i,v in row.items() if v}
    g=reduce(gcd,row.values(),0)
    if g>1:return {i:v//g for i,v in row.items()}
    return row

def rank_integer(rows):
    basis={}
    bits=0
    for row in rows:
        w=primitive(row)
        while w:
            i=min(w)
            if i not in basis:
                basis[i]=w;bits=max(bits,max(abs(x).bit_length() for x in w.values()));break
            u=basis[i];g=gcd(w[i],u[i]);a,b=u[i]//g,w[i]//g
            w=primitive({j:a*w.get(j,0)-b*u.get(j,0) for j in w.keys()|u.keys()})
    return len(basis),bits

def run(K):
    dest=mon(K);ix={u:i for i,u in enumerate(dest)};inp=mon(K+1)
    cols=[(v,b) for b in inp for v in range(3) if v==1 or b[v]==0]
    rows=[defaultdict(int) for _ in range(2*len(dest))]
    for j,(v,b) in enumerate(cols):
        for out,c,d,e,h in terms:
            if c!=v or (d>=0 and not b[d]):continue
            delta=list(b);z=e
            if d>=0:z*=b[d];delta[d]-=1
            for i in range(h[0]+1):
                for a in range(h[1]+1):
                    for t in range(h[2]+1):
                        destkey=(delta[0]+i,delta[1]+a,delta[2]+t)
                        if destkey in ix:
                            rows[out*len(dest)+ix[destkey]][j]+=z*comb(h[0],i)*comb(h[1],a)*comb(h[2],t)
    then=time.monotonic();rank,bits=rank_integer(rows)
    print(K,len(rows),len(cols),rank,len(rows)-rank,'max pivot bits',bits,'secs',round(time.monotonic()-then,2),flush=True)
if __name__=='__main__':
    for K in map(int,sys.argv[1:]):run(K)
