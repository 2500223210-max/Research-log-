"""Exact rational polygon coverage after shifts in both coordinates."""
from fractions import Fraction as F
from signed_cover_certificate import certificate, subtract, u, v, area

def fold_certificate(t):
    rem=certificate(t)
    p=u-2*t
    d=2+3*v-3*u+p
    x=2+2*v-2*u+p
    g=x/2-2*t
    zhi=x-p+4*g-(p+d)/2
    tests=[-p, v/2-t, 2*g-p, 4*g-p-d,
           zhi-(p+d)+4*g,zhi/6-p+4*g,zhi/6-d+4*g,
           4*g-5*(x-p-p)/6,4*g-5*(x-p-d)/6]
    rem=subtract(rem,tests)
    print("rectangular shifts", len(rem), float(sum(area(q) for q in rem)))
    return rem

if __name__=="__main__":
    left=fold_certificate(F(49,204))
    if left:
        print(left[:4])
        raise SystemExit("open region not yet covered")
