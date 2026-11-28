"""Portable exact-halfplane certificate for the conditional 3985/6437 joint sphere bound.

Run with Python 3. No third-party packages or companion files are needed.
The initial polygon is 0 <= v <= u <= 1. Each named rule is an intersection
of closed affine halfplanes, given by left sides required to be <= 0.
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

def conditions(rho):
    u, v = Form(u=F(1)), Form(v=F(1))
    s = u - 2*rho
    k = 2 + 2*v - 2*u
    b = v + k + s - u
    g = (k+s)/2 - 2*rho
    d, e = 2*g, 4*g
    w = k+d+e-b
    p = 4*g+w/2-b
    ell = w-b

    yield 'I', [u/2-v-rho]
    yield 'II', [1-u+v/2-rho]

    yield 'old periodic A step', [v/2-rho,(1+v+u)/7-rho]

    common = [-s,v/2-rho,2*g-s,4*g-b,F(1,100)-k+b]
    c = 2*p
    local = common + [
        2*p-s,4*p-2*s-d-e+b,2*p-s-d,4*p-e-w+b,2*p-w+s,
        w+2*p-s+2*(e-b),w+2*p-s+2*(s+v-u),
    ]
    for size in (d,c):
        for floor in (4*size-4*s,size-5*s/2,2*size-3*s,
                      (2*size-7*s-c-d)/4,(2*size-d)/3-2*s,
                      (2*size-c)/3-2*s):
            local.extend([6*p-s-e+b+floor,4*p+floor])
    yield 'exact curvature partition', local

    # A difference on the dual integer ell, keeping the first Legendre correction.
    z = w+2*p-ell
    correction = z+2*(e-b)
    terminal = [4*p-s-d,8*g-b,2*p-w+ell,4*p+w-ell-s-d-e-ell]
    yield 'dual-index shift with first correction', common + [
        5*d-3*s,10*p-3*ell,z+4*(e-b),z+2*(s+v-u),
    ] + terminal + [q+correction for q in terminal]

    # Unmerged product, two ordinary differences on the long smooth factor.
    long_index = k+s-u
    tests = [-s,v/2-rho,F(1,100)-k-s+2*long_index,2*e-long_index,
             s+v-long_index,8*g+k-v-3*long_index]
    for shift in (2*g,8*g-s-v,4*g+2*long_index-k-s):
        scale = k+s+shift+e-2*long_index
        correction = scale+2*shift-2*long_index
        tests.extend([2*shift-long_index,scale+4*(shift-long_index),
                      scale+2*(s+v-u),correction-e,
                      correction-(long_index-e),correction+2*(e-long_index),
                      8*g+k-v-3*long_index+correction])
    yield 'unmerged two-component terminal', tests



    # The following rule comes from parallel-bb794c, ratio-strip-spacing.md
    # blob 2ca745eeebf53bb3cf40b91d5d7f9a193f6986ce and verify-strip-cover.py
    # blob 368d8b4152e45a06643ff55e3bb4e71ff16a399f (git hash-object).
    # At s=u-2*rho, (3*s+k-2*u)/2 equals the g defined above.
    a=2*p
    j=a+4*p+b-2*s-e
    z=w+a-s
    strip=common+[4*p-s,4*p-e-w+b,4*p-w+s,
                  w+2*p-s+2*(e-b),w+2*p-s+2*(s+v-u)]
    strip.extend([j-a-d,j-s])
    for size in (d,a):
        gamma=2*size-2*s
        strip.extend([j+gamma,2*size+2*j-z])
    for size in (d,a):
        gamma=2*size-2*s
        need=(15*j+6*gamma-7*s)/4
        noise=10*j+3*gamma-2*s-z
        strip.extend([2*gamma+3*j-s,j-s,2*s+gamma+2*j-z,
                      need-a,need-d,j+need-a-d,2*a-2*d+need])
        for gain in (j,j+noise/5):
            strip.extend([gain-s,9*gain+4*gamma-5*s,4*gain+gamma-z])
    yield 'ratio strip',strip


def uncovered(rho):
    pieces=[[(F(0),F(0)),(F(1),F(0)),(F(1),F(1))]]
    for _,tests in conditions(rho):
        pieces=subtract(pieces,tests)
    return pieces


if __name__=='__main__':
    rho=F(1533,6437)
    pt=(F(4382,6437),F(658,6437))
    assert (1+rho)/2==F(3985,6437)
    assert not uncovered(rho)
    # A missed point has a relatively open neighborhood since each of the
    # finitely many successful rule sets is closed. Every such neighborhood
    # in the closed full-dimensional triangle has positive planar area.
    # Hence the discarded zero-area pieces cannot conceal a missed point.
    tight={'I':0,'dual-index shift with first correction':16,'ratio strip':41}
    for name,forms in conditions(rho):
        slack=max(f(pt) for f in forms)
        print(name,slack)
        if name in tight:
            assert slack==0 and forms[tight[name]](pt)==0
        else:
            assert slack>0
    # All three active rows turn positive at the fixed contact as rho drops.
    # The remaining rules already fail strictly and continue to do so locally.
    assert all(max(f(pt) for f in forms)>0
               for _,forms in conditions(rho-F(1,10**12)))
    for name,i in tight.items():
        assert dict(conditions(rho-F(1)))[name][i](pt)>0
    print('rho',rho,'X exponent',(1+rho)/2,'contact',pt)
