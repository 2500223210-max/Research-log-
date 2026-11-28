"""Independent finite checks of the parity factor and its normalized Fourier transform."""
from cmath import exp, pi
from math import gcd, sqrt
from sympy import jacobi_symbol

def e(x):
    return exp(2j*pi*x)

def eps(n):
    return 1 if n%4==1 else 1j

def jac(n,d):
    return int(jacobi_symbol(n,d))

def xi(q,r,d):
    if q%2:
        reciprocity=(-1)**(((d-1)//2)*((q-1)//2))
        return eps(q)**3 * jac(r,q) * reciprocity
    if r>1 or q%4:
        return 0
    return ((1+1j)/eps(d))**3

maxerr=0
for r in (1,2,4,8):
    for d in (1,3,5,7,15,21):
        for b in (1,3,5,9):
            a=r*d*b*b
            for q in range(1,97):
                g=sum(e((a*x*x%q)/q) for x in range(q)) if gcd(a,q)==1 else 0
                actual=g**3/q**1.5
                pred=xi(q,r,d)*jac(q,d)*(gcd(q,b)==1)
                maxerr=max(maxerr,abs(actual-pred))
                assert abs(actual-pred)<1e-10,(a,q,r,d,b,actual,pred)
        for h in (1,3,5):
            if gcd(h,d)>1:
                continue
            for j in range(-8,17):
                # Poisson convention: e(+jm/(8d)) in the completed finite sum.
                actual=sum(xi(h*m,r,d)*jac(h*m,d)*e((j*m%(8*d))/(8*d)) for m in range(8*d))/(8*d)
                arch8=sum(xi(h*v,r,d)*e((j*v*pow(d,-1,8)%8)/8) for v in range(8))/8
                pred=arch8*eps(d)*jac(8*j*h,d)/sqrt(d)
                maxerr=max(maxerr,abs(actual-pred))
                assert abs(actual-pred)<1e-10,(d,h,j,actual,pred)
print('maximum absolute difference',maxerr)
