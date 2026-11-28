"""Check the KL resolvent, all three finite cusp rows, and the divisor projector."""
from cmath import exp, pi as pi_complex
from math import ceil, cosh, exp as rexp, gcd, isclose, isqrt, log, pi, sqrt
from scipy.integrate import quad
from scipy.special import i0e, iv, j0, kv
from sympy import mobius


def chi(value):
    return (0, 1, 0, -1)[value % 4]


def additive(x):
    return exp(2j * pi_complex * x)


def ramanujan(q, z):
    return sum(a * int(mobius(q // a)) for a in range(1, gcd(q, z) + 1)
               if q % a == 0 and z % a == 0)


def units(q):
    return [a for a in range(q) if gcd(a, q) == 1]


def original(q, d, g, L, N):
    c = 2 * q
    limit = ceil(sqrt(2 * N * 16))
    total = 0j
    for v in range(-limit, limit + 1):
        for w in range(-limit, limit + 1):
            m = v*v + w*w
            if q % 2 == 0:
                kloosterman = sum(chi(a) * additive((-d*a+m*pow(a,-1,c))/c)
                                  for a in units(c))
                total += kloosterman * rexp(-pi*m/N) * j0(2*pi*sqrt(m)*L/c)
                continue
            zero = chi(q) * sum(additive((-d*a+m*pow(4*a,-1,q))/q)
                                  for a in units(q))
            total += 1j * zero * rexp(-pi*m/N) * j0(2*pi*sqrt(m)*L/c)
            if m % 2 == 1:
                half = 0j
                for a in units(c):
                    h = pow(a, -1, c)
                    half += chi(h)*additive((-d*a+m*h/2)/c)
                total += (-1)**g * half * rexp(-pi*m/(2*N))*j0(2*pi*sqrt(m/2)*L/c)
    return total


def predicted(q, d, g, L, N):
    radius = L/2
    limit = ceil(radius+6*q/sqrt(N))
    total = 0.0
    for a in range(-limit, limit+1):
        for b in range(-limit, limit+1):
            norm = a*a+b*b
            z = d+norm
            weight = ramanujan(2*q,z) if q % 2 == 0 else (1+(-1)**(g+z))*ramanujan(q,z)
            r = sqrt(norm)
            kernel = N*rexp(-pi*N*(r-radius)**2/q**2)*i0e(2*pi*N*r*radius/q**2)
            total += weight*kernel
    return 1j*total/q


for (x,y,s) in [(1.,3.,3.),(4.,2.,3.),(0.5,2.,4.)]:
    start=abs(log(x/y))
    actual=quad(lambda u: rexp(-s*u)*j0(sqrt(max(0, 2*x*y*cosh(u)-x*x-y*y)))/2,
                start,11,epsabs=1e-13,limit=500)[0]
    assert isclose(actual, iv(s,min(x,y))*kv(s,max(x,y)), abs_tol=2e-12)
for q in range(1,10):
    for d,g in [(2,3),(3,2),(4,1)]:
        actual=original(q,d,g,5.7,2.5)
        expected=predicted(q,d,g,5.7,2.5)
        assert abs(actual-expected)<3e-11,(q,d,g,actual,expected)

for H in range(1,77):
    for z in range(1,97):
        total=sum(ramanujan(2*q,z) if q%2==0 else (1+(-1)**(H//q+z))*ramanujan(q,z)
                  for q in range(1,H+1) if H%q==0)
        assert total == (2*H if z%H==0 and (z//H-H)%2==0 else 0)
print("KL resolvent on three tuples, 27 full three-cusp Gaussian rows, 7296 divisor projector checks passed.")
