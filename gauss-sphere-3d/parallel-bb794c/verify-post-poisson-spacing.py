"""Exact polygon certificate. The clipping convention follows the neighboring
Research-log-/gauss-sphere-3d/astra-20261128-1517/signed_cover_certificate.py
(blob 53e49a6303dfc0dfb2cd6d48a79b34eaabbed62f). Only Python's standard
library is needed. A rule is a finite list of affine forms required to be <=0.
"""
from dataclasses import dataclass
from fractions import Fraction as F

@dataclass(frozen=True)
class Form:
    u: F = F(0)
    v: F = F(0)
    c: F = F(0)

    def __add__(self, other):
        if not isinstance(other, Form):
            other = Form(c=F(other))
        return Form(self.u+other.u, self.v+other.v, self.c+other.c)

    __radd__ = __add__

    def __mul__(self, number):
        return Form(self.u*number, self.v*number, self.c*number)

    __rmul__ = __mul__

    def __neg__(self): return (-1)*self
    def __sub__(self, other): return self+(-other)
    def __rsub__(self, other): return other+(-self)
    def __truediv__(self, number): return self*(F(1)/number)
    def __call__(self, pt): return self.u*pt[0]+self.v*pt[1]+self.c

def halfplane(poly, f):
    if not poly:
        return []
    out=[]
    for x,y in zip(poly,poly[1:]+poly[:1]):
        a,b=f(x),f(y)
        if a<=0:
            out.append(x)
        if a*b<0:
            out.append(tuple((b*xx-a*yy)/(b-a) for xx,yy in zip(x,y)))
    twice_area=sum(x[0]*y[1]-x[1]*y[0] for x,y in zip(out,out[1:]+out[:1]))
    return out if twice_area else []

def subtract(polys, tests):
    result=[]
    for poly in polys:
        for test in tests:
            if all(test(x)<=0 for x in poly):
                continue
            outside=halfplane(poly,-test)
            if outside:
                result.append(outside)
            poly=halfplane(poly,test)
            if not poly:
                break
    return result

def rules(t):
    u=Form(u=F(1));v=Form(v=F(1))
    s=u-2*t
    k=2+2*v-2*u
    b=v+k+s-u
    g=(k+s)/2-2*t
    kap,lam=F(13,84),F(55,84)
    first=((1-kap-2*lam)*u+(kap+3*lam-1)*v+2*kap+2*lam)/(2*(2*kap+lam+2))
    yield 'trivial',[u/2-t]
    yield 'I',[u/2-v-t]
    yield 'II',[1-u+v/2-t]
    yield 'one signed shift',[v/2-t,(1+v-u)/2-t,first-t]
    yield 'old periodic A step',[v/2-t,(1+v+u)/7-t]
    yield 'bilateral shifts',[-s,v/2-t,6*g-s,20*g-3*b,2*g-k+b,
                               8*g-s-2*b+k,k+6*g-b+2*(s+v-u)]
    e=4*g
    w=k+6*g-b
    p=4*g+w/2-b
    yield 'post-Poisson signed shifts',[
        -s,v/2-t,2*g-s,4*g-b,F(1,100)-k+b,
        4*p-s,4*p-e-w+b,4*p-w+s,4*p-2*s-e+b,
        6*p-3*s-e+b+4*g,4*p-2*s+4*g,10*p-3*s-e+b,
        w+2*p-s+2*(e-b),w+2*p-s+2*(s+v-u)]

def remaining(t):
    polys=[[(F(0),F(0)),(F(1),F(0)),(F(1),F(1))]]
    for name,tests in rules(t):
        polys=subtract(polys,tests)
    return polys

if __name__=='__main__':
    t=F(11,46)
    assert not remaining(t)
    assert remaining(t-F(1,10**9))
    pt=(F(16,23),F(5,46))
    for name,tests in rules(t):
        print(name,max(test(pt) for test in tests))
    print('covered exponent',t,'squared-radius exponent',(1+t)/2)
