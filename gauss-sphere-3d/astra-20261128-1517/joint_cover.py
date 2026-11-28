from fractions import Fraction as F
from signed_cover_certificate import certificate, subtract, u, v, area
from fold_cover_certificate import fold_certificate
import contextlib
import io

def joint(t, with_fold=True):
    with contextlib.redirect_stdout(io.StringIO()):
        regions = (fold_certificate if with_fold else certificate)(t)
    p = u-2*t
    z = 2+2*v-2*u
    d = 2+3*v-3*u+p
    g = (z+p)/2-2*t
    tests=[-p,v-2*t,6*g-p,20*g-3*d,2*g-(z-d),8*g-(p+2*d-z),
           z+6*g-d+2*(p+v-u)]
    return subtract(regions,tests)

if __name__=='__main__':
  for sw in [False,True]:
    lo=F(23,100);hi=F(25,100)
    for _ in range(27):
        t=(hi+lo)/2
        if joint(t,sw):lo=t
        else:hi=t
    print(sw,float(hi),hi.limit_denominator(1000),float((1+hi)/2),[(float(a),float(b)) for a,b in joint(lo,sw)[0]])
