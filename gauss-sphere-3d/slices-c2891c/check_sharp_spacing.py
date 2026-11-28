"""Exact rational check for the localized short-difference spacing rule."""
import importlib.util
from pathlib import Path
from fractions import Fraction as F
import sys
def load_spacing():
    root=Path(__file__).resolve().parent
    upstream=root.parent/'parallel-bb794c'/'verify-post-poisson-spacing.py'
    if not upstream.exists():upstream=root/'upstream_post_spacing.py'
    spec=importlib.util.spec_from_file_location("neighbor_sphere_spacing",upstream)
    module=importlib.util.module_from_spec(spec)
    sys.modules[spec.name]=module
    spec.loader.exec_module(module)
    return module
base=load_spacing()
def remaining(t):
    u=base.Form(u=F(1));v=base.Form(v=F(1))
    s=u-2*t;k=2+2*v-2*u;b=v+k+s-u;g=(k+s)/2-2*t
    d=2*g;e=4*g;w=k+d+e-b;p=4*g+w/2-b
    tests=[-s,v/2-t,2*g-s,4*g-b,F(1,100)-k+b,
           2*p-s,4*p-2*s-d-e+b,2*p-s-d,4*p-e-w+b,2*p-w+s,
           6*p-3*s-e+b+F(2,3)*d,F(22,3)*p-3*s-e+b,4*p-2*s+F(2,3)*d,F(16,3)*p-2*s,
           6*p-5*s-e+b+4*d,14*p-5*s-e+b,4*p-4*s+4*d,12*p-4*s,w+2*p-s+2*(e-b),w+2*p-s+2*(s+v-u)]
    return base.subtract(base.remaining(t),tests)

if __name__ == "__main__":
    target=F(95,398)
    print("new endpoint remaining",len(remaining(target)))
    assert not remaining(target)
    assert remaining(target-F(1,10**9))
    print("squared-radius exponent",(1+target)/2)
