"""Fraction-free sparse rational ranks of the same raw integer matrices."""
from functools import reduce
from math import gcd
from sheared_four_rank import build_derivatives, matrix, N

def exact_rank(a):
    piv={}
    for rr in a:
        row={int(j):int(rr[j]) for j in rr.nonzero()[0]}
        while row:
            j=min(row)
            if j not in piv:
                piv[j]=row
                break
            other=piv[j]
            x,y=row[j],other[j]
            d=gcd(x,y); x//=d; y//=d
            new={k:y*v for k,v in row.items()}
            for k,v in other.items():
                new[k]=new.get(k,0)-x*v
                if not new[k]: del new[k]
            if new:
                g=reduce(gcd,new.values())
                row={k:v//g for k,v in new.items()} if g!=1 else new
            else:
                row={}
    return len(piv)

if __name__=="__main__":
    good,faulty=build_derivatives()
    for D in (3,4,6):
        full,nu,na=matrix(D,good); wrong,_,_=matrix(D,faulty)
        for tag,A in [('full',full),('no-first',full[N*na:]),('no-chain',wrong)]:
            r=exact_rank(A); ra=exact_rank(A[:,nu:])
            print(D,tag,'QQ rank',r,'multiplier rank',ra,'kernel',A.shape[1]-r,
                  'scalar projection',nu-r+ra,flush=True)
