"""Exact coverage for the curvature refinement, using the preceding certificates."""
import importlib.util
import sys
from fractions import Fraction as F
from pathlib import Path

path=Path(__file__).with_name('verify-farey-spacing.py')
spec=importlib.util.spec_from_file_location('farey_spacing_certificate',path)
farey=importlib.util.module_from_spec(spec)
sys.modules[spec.name]=farey
spec.loader.exec_module(farey)
base= farey.prev

def remaining(rho):
    polys=farey.remaining(rho,3)
    u=base.Form(u=F(1));v=base.Form(v=F(1))
    s=u-2*rho;k=2+2*v-2*u;b=v+k+s-u;g=(k+s)/2-2*rho
    d=2*g;e=4*g;w=k+d+e-b;p=4*g+w/2-b;a=2*p
    j=a+4*p+b-2*s-e
    z=w+a-s
    return base.subtract(polys,[
        -s,v/2-rho,d-s,e-b,F(1,100)-k+b,4*p-s,4*p-e-w+b,4*p-w+s,
        w+2*p-s+2*(e-b),w+2*p-s+2*(s+v-u),
        j-a-d,j-s,3*j+2*d-3*s,3*j+2*a-3*s,
        j+2*d-2*s,j+2*a-2*s,2*d+2*j-z,2*a+2*j-z])

if __name__=='__main__':
    rho=F(95,398)
    assert not remaining(rho)
    assert remaining(rho-F(1,10**9))
    print('covered exponent',rho,'squared-radius exponent',(1+rho)/2)
