"""Independent numerical checks of zero-frequency phases and the resonant prefix."""
from math import gcd, isqrt, log, pi, sqrt
from fractions import Fraction

import numpy as np
from scipy.integrate import quad

from verify_packet import bump, e, gauss

def phi(n):
    return sum(gcd(k, n) == 1 for k in range(1, n+1))

def zero_packet(a):
    u = isqrt(a)
    if u*u != a:
        return 0.
    j = 0
    while u % 2 == 0:
        u //= 2
        j += 1
    weight = phi(u)/u**2
    return weight/2 if j == 0 else -weight/2**(j+1)

def verify_neighbors():
    # Farey determinants, with signs checked directly from primitive Gauss sums.
    count = 0
    table = {(a,q): (gauss(a,q)/sqrt(q))**3
             for q in range(1,36,2) for a in range(q) if gcd(a,q)==1}
    for (a,q),z in table.items():
        for (b,r),v in table.items():
            if a*r-b*q==1:
                expected = 1 if q%4==r%4 else -1j
                assert abs(z*v.conjugate()-expected)<1e-12
                count += 1
    return count

def check_profile(H,A,beta):
    # At a common multiple all q-phases depend only on beta, an exact identity.
    total = 0.
    nonsquares = 0.
    for a in range(1,A+1):
        period = 4*a
        eta = np.array([(gauss(a,q)/sqrt(q))**3 if gcd(a,q)==1 else 0.
                        for q in range(1,period+1)])
        expected_zero = e(3/8)*sqrt(a/2)*zero_packet(a)
        assert abs(eta.mean()-expected_zero)<1e-12
        q = np.arange(a*H+1,2*a*H)
        row = sum(bump(2*a*H/q)*(eta[(q-1)%period]*e(-a*beta/q)).imag/(a*np.sqrt(q)))
        total += row
        if isqrt(a)**2!=a:
            nonsquares += row
    def integrand(v):
        return bump(2/v)*(e(3/8-beta/(H*v))).imag/sqrt(v)
    shape = quad(integrand,1,2,epsabs=2e-14)[0]
    leading = sqrt(H/2)*sum(zero_packet(a) for a in range(1,A+1))*shape
    return total,leading,nonsquares

if __name__=="__main__":
    print("Farey neighbor pairs checked:", verify_neighbors())
    print("H A beta/H  exact          profile        nonsquare")
    for H,A in ((16,12),(32,20),(64,30),(128,50)):
        for beta in (Fraction(1,2),Fraction(3*H,4)+Fraction(1,2)):
            value,leading,other = check_profile(H,A,float(beta))
            print(f"{H:3} {A:2} {float(beta)/H:.4f}  {value: .8f}  {leading: .8f}  {other: .3e}")
    print("Predicted zero coefficient limit:", 4*log(2)/pi**2)
