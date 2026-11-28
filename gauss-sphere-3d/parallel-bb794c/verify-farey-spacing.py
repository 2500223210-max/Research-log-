"""Extend the standalone post-Poisson certificate by signed Farey spacing.
Keep this file next to verify-post-poisson-spacing.py.
"""
import importlib.util
import sys
from pathlib import Path
from fractions import Fraction as F

path=Path(__file__).with_name('verify-post-poisson-spacing.py')
spec=importlib.util.spec_from_file_location('post_poisson_certificate',path)
prev=importlib.util.module_from_spec(spec)
sys.modules[spec.name]=prev
spec.loader.exec_module(prev)

def remaining(t, mode):
    polys=prev.remaining(t)
    u=prev.Form(u=F(1));v=prev.Form(v=F(1))
    h=u-2*t;k=2+2*v-2*u;b=v+k+h-u;g=(k+h)/2-2*t
    d=2*g;e=4*g;w=k+d+e-b;p=4*g+w/2-b
    base=[-h,v/2-t,2*g-h,4*g-b,F(1,100)-k+b,4*p-h,4*p-e-w+b,4*p-w+h,
          w+2*p-h+2*(e-b),w+2*p-h+2*(h+v-u)]
    polys=prev.subtract(polys,base+[4*p-2*h-e+b,2*p+d-h])
    if mode>=2:
        polys=prev.subtract(polys,base+[6*p-2*h-e-d+b,2*p+d-h,2*d-h])
    if mode>=3:
        polys=prev.subtract(polys,base+[4*p-2*h-e-d+b,6*p-3*h+d-e+b,8*p-3*h-e+b])
    return polys

if __name__=='__main__':
    for mode,t in enumerate((F(87,364),F(43,180),F(16,67)),1):
        assert not remaining(t,mode)
        assert remaining(t-F(1,10**9),mode)
        print(mode,t,(1+t)/2)
