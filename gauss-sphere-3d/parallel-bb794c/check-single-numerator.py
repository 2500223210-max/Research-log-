"""Numerically check the integrated identity before and after one-unit reciprocity."""
from math import ceil, gcd, pi, sqrt
import numpy as np
from scipy.special import j0, roots_legendre


def e(a):
    return np.exp(2j*pi*a)


def chi(a):
    return (0,1,0,-1)[a%4]


def test(c,g,a,d,t):
    Q=g*c
    q=c//2
    v0=Q/4+d/Q
    limit=3200
    coords=np.arange(-int(sqrt(limit)),int(sqrt(limit))+1)
    xx,yy=np.meshgrid(coords,coords)
    norms=(xx*xx+yy*yy).ravel()
    multiplicity=np.bincount(norms[norms<=limit], minlength=limit+1)
    m=np.nonzero(multiplicity)[0]
    if q%2==0:
        scalar=chi(a)*e((-a*d+pow(a,-1,c)*m)/c)/c
        n=m
    elif a%2==0:
        b=a//2
        scalar=1j*chi(q)*e((-b*d+pow(4*b,-1,q)*m)/q)/c
        n=m
    else:
        m=m[m%2==1]
        h=pow(a,-1,c)
        scalar=(-1)**g*chi(h)*e((-d*a+m*h/2)/c)/c
        n=m/2

    # s = v0+r^2 removes the propagation front from the quadrature.
    v,w=roots_legendre(2400)
    r=(v+1)*sqrt(t+9-v0)/2
    sw=w*sqrt(t+9-v0)*r
    sw*=np.exp(-(v0+r*r-t)**2)
    transform=j0(4*pi*sqrt(Q)*np.sqrt(n)[:,None]*r[None,:]/c)@sw
    actual=np.sum(scalar*multiplicity[m]*transform)
    jmax=ceil(sqrt(max(0,(t+9-v0)*Q)))
    j=np.arange(-jmax,jmax+1)
    x,y=np.meshgrid(j,j)
    s=v0+(x*x+y*y)/Q
    expected=1j/(2*pi*Q)*np.sum(np.exp(-(s-t)**2)*e(-g*a*s))
    assert abs(actual-expected)<3e-9,(c,g,a,d,actual,expected)


for c,g,a in [(4,2,1),(4,2,-1),(8,1,3),(6,2,-1),(6,3,2),(10,1,2),(10,1,3),(2,2,0),(2,2,1)]:
    test(c,g,a,3,9)
for Q in range(2,160,2):
    found=[]
    for c in range(2,Q+1,2):
        if Q%c: continue
        g=Q//c
        for a in range(-c//2+1,c//2+1):
            if gcd(a, c if c%4==0 else c//2)==1:
                found.append(g*a)
    assert sorted(found)==list(range(-Q//2+1,Q//2+1))
print('9 absolute complex one-unit identities and all centered numerator systems for even Q<160 passed.')
