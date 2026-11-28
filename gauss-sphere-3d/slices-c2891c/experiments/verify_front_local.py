"""Check cubic Gauss, Ramanujan and odd square-divisor evaluations independently."""
from cmath import exp, pi
from math import gcd, isqrt
from sympy import divisors, factorint, jacobi_symbol, mobius

def root_count(q,k):
    return sum((r*r+k)%q==0 for r in range(q))

def odd_value(q,k):
    d=1
    for p,v in factorint(q).items():
        if v%2:
            d*=p
    b=isqrt(q//d)
    return sum(float(mobius(h))*int(jacobi_symbol(-h*(k//(b*b//h)),d))/(d*b*h)
               for h in divisors(b) if gcd(h,d)==1 and k%(b*b//h)==0)

worst=0
for q in range(1,129):
    units=[a for a in range(q) if gcd(a,q)==1]
    roots=[exp(2j*pi*t/q) for t in range(q)]
    gauss=[sum(roots[a*r*r%q] for r in range(q)) for a in units]
    for k in (1,2,3,4,7,8,9,16,25,27,36,49,64,72,81,121,144,256,675,1024):
        val=sum(g**3*roots[-a*k%q] for a,g in zip(units,gauss))/q**3
        sign=1 if q%2 else (0 if q%4 else -2)
        ram=sign*sum(int(mobius(q//b))*root_count(b,k) for b in divisors(q))/q
        worst=max(worst,abs(val-ram))
        assert abs(val-ram)<1e-11,(q,k,val,ram)
        if q%2:
            assert abs(val-odd_value(q,k))<1e-11
print('verified 2560 modulus-shell pairs; maximum absolute difference',worst)
