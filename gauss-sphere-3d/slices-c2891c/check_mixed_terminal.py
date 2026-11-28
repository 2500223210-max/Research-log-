"""Exact coverage for two partial Poisson transforms with two intervening shifts."""
from contextlib import redirect_stdout
from fractions import Fraction as F
from io import StringIO
from pathlib import Path
import sys

nearby_group = Path(__file__).resolve().parent.parent / "astra-20261128-1517"
sys.path.insert(0, str(nearby_group))
from signed_cover_certificate import certificate, subtract, u, v
from dual_exponent_certificate import EXPONENT_PAIRS, cover_dual

additional = (F(10089,51284), F(47947,76926))
def remaining(t):
    with redirect_stdout(StringIO()):
        base = certificate(t)
    old = list(EXPONENT_PAIRS)
    try:
        EXPONENT_PAIRS.append(additional)
        rem = cover_dual(base,t)
    finally:
        EXPONENT_PAIRS[:] = old
    m=u-2*t
    d=2+3*v-3*u+m
    x=2+2*v-2*u+m
    g=x/2-2*t
    low=x-m-d
    hi=low+6*g
    s=4*g+hi/2-d
    k0,l0=additional
    cut=(d-(k0-l0)*m-4*g)/l0
    k,l=F(13,84),F(55,84)
    last=(F(1,2)+k)*(hi-2*m+6*s)-m+(l-k-1)*(hi-d)+4*s
    return subtract(rem,[-m,v/2-t,2*g-m,4*g-d,F(1,100)-low,
                         d-cut,2*m+F(1,100)-cut,hi-d-m,4*s-m,last])
if __name__ == "__main__":
    target=F(4427,18484)
    assert not remaining(target)
    assert remaining(target-F(1,10**9))
    print("normalized radius exponent",target)
    print("squared-radius exponent",(1+target)/2)
    print("remaining positive-area polygons",len(remaining(target)))
