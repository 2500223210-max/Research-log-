"""Rational coverage for an exponent pair on the dual coordinate after 2D Poisson."""
import contextlib
import io
from fractions import Fraction as F
from signed_cover_certificate import certificate, subtract, u, v

EXPONENT_PAIRS = [
    (F(13,84),F(55,84)), (F(1,6),F(2,3)), (F(1,2),F(1,2)),
    (F(1,14),F(11,14)), (F(1,30),F(13,15)),
]

def cover_dual(regions, target):
    p = u-2*target
    d = 2+3*v-3*u+p
    x = 2+2*v-2*u+p
    gain = x/2-2*target
    for length in (d,p):
        low = x-p-length
        high = low+6*gain
        for first,second in [(p,d),(d,p)]:
            for k,l in EXPONENT_PAIRS:
                tests = [-p, v/2-target, 2*gain-p, 4*gain-length, F(1,100)-low,
                         l*high+(k-l)*first-second+4*gain]
                regions = subtract(regions, tests)
    return regions

if __name__=='__main__':
    target = F(1931,8060)
    with contextlib.redirect_stdout(io.StringIO()):
        base = certificate(target)
    remaining = cover_dual(base,target)
    print('Radius-normalized exponent:',target)
    print('Squared-radius exponent:',(1+target)/2)
    print('Remaining full-dimensional polygons:',len(remaining))
    if remaining:
        raise SystemExit('uncovered polygon')
