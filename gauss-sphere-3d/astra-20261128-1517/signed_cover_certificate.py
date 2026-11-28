"""Rational polygon certificate for the signed two-dimensional shift bound."""
from fractions import Fraction as F
from dataclasses import dataclass

@dataclass(frozen=True)
class Linear:
    a:F=F(0)
    b:F=F(0)
    c:F=F(0)
    def __call__(self,p):return self.a*p[0]+self.b*p[1]+self.c
    def __add__(self,o):
        if not isinstance(o,Linear):o=Linear(c=F(o))
        return Linear(self.a+o.a,self.b+o.b,self.c+o.c)
    __radd__=__add__
    def __neg__(self):return -1*self
    def __sub__(self,o):return self+(-o)
    def __rsub__(self,o):return -self+o
    def __mul__(self,o):return Linear(self.a*o,self.b*o,self.c*o)
    __rmul__=__mul__
    def __truediv__(self,o):return self*(1/F(o))

u,v=Linear(a=F(1)),Linear(b=F(1))
initial=[(F(0),F(0)),(F(1),F(0)),(F(1),F(1))]

def area(poly):
    return abs(sum(p[0]*q[1]-q[0]*p[1] for p,q in zip(poly,poly[1:]+poly[:1])))/2

def clip(poly,form):
    """Intersect a convex polygon with form <= 0."""
    out=[]
    for p,q in zip(poly,poly[1:]+poly[:1]):
        fp,fq=form(p),form(q)
        if fp<=0:out.append(p)
        if fp*fq<0:out.append(tuple((fq*x-fp*y)/(fq-fp) for x,y in zip(p,q)))
    return out if out and area(out)>0 else []

def subtract(regions,tests):
    remaining=[]
    for region in regions:
        for test in tests:
            if not any(test(pt)>0 for pt in region):continue
            outside=clip(region,-test)
            if outside:remaining.append(outside)
            region=clip(region,test)
            if not region:break
    return remaining

def certificate(t):
    h=u-2*t
    z=2+2*v-2*u
    d=2+3*v-3*u+h
    x=z+h
    gamma=x/2-2*t
    rules=[('trivial',[u/2-t]),('GRH numerator',[u/2-v-t]),
           ('GRH after B',[1-u+v/2-t])]
    for k,l in [(F(1,14),F(11,14)),(F(1,30),F(13,15))]:
        rules.append(('progression',[2*k+(l-2*k-F(1,2))*u+(1+2*k-l)*v-t]))
    for k,l in [(F(13,84),F(55,84)),(F(1,6),F(2,3))]:
        val=((1-k-2*l)*u+(k+3*l-1)*v+2*k+2*l)/(2*(2*k+l+2))
        rules.append(('one variable',[v/2-t,(1+v-u)/2-t,val-t]))
    # A nonstationary k-block in the first Poisson step costs less than the stated bound.
    for name,L in [('d',d),('p',h)]:
        rules.append(('two dimensions '+name,[
            -h,v/2-t,2*gamma-h,4*gamma-L,4*gamma-h,4*gamma-d,
            10*gamma-(2*h+d+L-x),4*gamma-(x-h-L)]))
    regions=[initial]
    for name,rule in rules:
        regions=subtract(regions,rule)
        print(name,len(regions),float(sum(area(p) for p in regions)))
    return regions

if __name__=='__main__':
    remaining=certificate(F(25,104))
    for p in remaining[:3]:print(p)
    if remaining:raise SystemExit('uncovered positive-area polygon')
