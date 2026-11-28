"""Verify the local coefficients and the complete dyadic identity against direct Gauss sums."""
from cmath import exp, pi
from functools import lru_cache
from math import gcd


@lru_cache(None)
def divisors(n):
    return [d for d in range(1,n+1) if n%d==0]


@lru_cache(None)
def mu(n):
    if n==1: return 1
    return -sum(mu(d) for d in divisors(n) if d<n)


@lru_cache(None)
def rho(q,D):
    return sum((x*x-D)%(4*q)==0 for x in range(2*q))


def zeta_removed(D,q):
    # Coefficient of L_D(s)/zeta(2s) = rho_D * mu.
    return sum(mu(q//d)*rho(d,D) for d in divisors(q))


def spectral(q,k):
    # F = ((1+2x²) Z_(-4k) - 6x² Z_(-k))/(1-x²), x=2^-s.
    val=zeta_removed(-4*k,q)
    part=q
    while part%4==0:
        part//=4
        val+=3*zeta_removed(-4*k,part)-6*zeta_removed(-k,part)
    return val


for q in range(1,99):
    roots=[exp(2j*pi*m/q) for m in range(q)]
    weights=[(a,sum(roots[(a*x*x)%q] for x in range(q))**3)
             for a in range(q) if gcd(a,q)==1]
    for k in range(1,81):
        direct=sum(G3*roots[(-a*k)%q] for a,G3 in weights)/q**2
        assert abs(direct-spectral(q,k))<1e-8,(q,k,direct,spectral(q,k))
print("7840 complete Gauss coefficients agreed, including even and imprimitive moduli.")
