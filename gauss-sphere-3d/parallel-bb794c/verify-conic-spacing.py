"""Exact full-triangle certificate for conic-gap-spacing.md. Place alongside
verify-curved-spacing.py and its dependencies. Only the standard library is used.
All affine forms in the last branch are required to be nonpositive.
"""
from fractions import Fraction as F
from pathlib import Path
import importlib.util
import sys
path = Path(__file__).with_name('verify-curved-spacing.py')
spec = importlib.util.spec_from_file_location("curved_probe", path)
curved = importlib.util.module_from_spec(spec)
sys.modules[spec.name] = curved
spec.loader.exec_module(curved)
base = curved.base


def forms(rho, margin=F(0)):
    u = base.Form(u=F(1))
    v = base.Form(v=F(1))
    s = u-2*rho
    k = 2+2*v-2*u
    b = v+k+s-u
    g = (k+s)/2-2*rho
    d,e = 2*g,4*g
    w = k+d+e-b
    p = 4*g+w/2-b
    a=2*p
    j = a+4*p+b-2*s-e
    z=w+a-s
    result = [-s,v/2-rho,d-s,e-b,F(1,100)-k+b,4*p-s,4*p-e-w+b,4*p-w+s,
              w+2*p-s+2*(e-b),w+2*p-s+2*(s+v-u),j-a-d,j-s,
              j+2*d-2*s,j+2*a-2*s,2*d+2*j-z,2*a+2*j-z]
    for short in (d,a):
        mu=2*short-2*s
        result.extend(t+margin for t in [15*j+6*mu-7*s,10*j+3*mu-2*s-z,
                      2*mu+3*j-s,j-s,s+5*j+2*mu-z])
    return result


def remaining(rho,margin=F(0)):
    return base.subtract(curved.remaining(rho), forms(rho,margin))


if __name__ == "__main__":
    rho = F(565,2368)
    assert not remaining(rho)
    assert remaining(rho-F(1,10**9))
    # The strict local bounds use an arbitrarily small positive change of rho.
    assert not remaining(rho+F(1,10**9), F(1,10**9))
    # For readers preferring a decimal with a fixed positive analytic margin.
    assert not remaining(F(1193,5000), F(1,10**5))
    print("Squared-radius exponent", (1+rho)/2, "and strict-margin checks passed")
