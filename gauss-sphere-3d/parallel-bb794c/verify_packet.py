"""Check numerator reciprocity using independently computed finite Gauss sums."""
from math import gcd
import numpy as np

def e(x):
    return np.exp(2j * np.pi * x)

def bump(z):
    z = np.asarray(z, dtype=float)
    value = np.zeros_like(z)
    active = (1 < z) & (z < 2)
    value[active] = np.exp(4 - 1 / ((z[active]-1)*(2-z[active])))
    return value

def gauss(a, q):
    return sum(e((a*np.arange(q)**2 % q)/q))

def packet(a,H,T):
    M = (H*T)**2 + .5
    T = np.sqrt(M)/H
    qs = np.arange(a*H+1,2*a*H)
    qs = np.array([q for q in qs if gcd(a,int(q))==1])
    eta = np.array([(gauss(a,int(q))/np.sqrt(q))**3 for q in qs])
    lhs = sum(bump(2*a*H/qs) * (eta*e(-a*M/qs)).imag / (a*np.sqrt(qs)))
    den = 4*a
    js = np.array([j for j in range(den) if gcd(a,j)==1])
    cs = np.array([(gauss(-int(j),den)/den)**3 for j in js])
    ns = np.arange(1, int(4*T*T)+1)
    projection = np.real(e(np.outer(ns,js)/den) @ cs)
    rhs = sum(projection*bump(np.sqrt(ns)/T)*np.cos(2*np.pi*np.sqrt(M*ns))/np.sqrt(ns))
    return lhs,rhs,np.sqrt(a*M)*(lhs-rhs)


def jacobi(n, s):
    if s == 1:
        return 1
    n %= s
    sign = 1
    while n:
        while n % 2 == 0:
            n //= 2
            if s % 8 in (3, 5):
                sign *= -1
        if n % 4 == s % 4 == 3:
            sign *= -1
        n, s = s % n, n
    return sign if s == 1 else 0

def square_factor_check():
    # Deliberately include odd exponents above one, mixed primes, and overlap.
    selections = [(3,1,[3]),(5,1,[5]),(3,3,[3]),(3,5,[3]),
                  (5,3,[5]),(9,3,[3]),(15,1,[3,5]),(3,15,[3])]
    total = 0
    for v,s,primes in selections:
        d = v*v*s
        residues = [j for j in range(d) if gcd(j,d) == 1]
        gauss_coeffs = np.array([(gauss(-j,d)/d)**3 for j in residues])
        ms = np.arange(1,2*d+1)
        actual = e(np.outer(ms,residues)/d) @ gauss_coeffs
        predicted = []
        for m in ms:
            terms = [(1,1)]
            for prime in primes:
                if s % prime:
                    terms += [(h*prime,-mu) for h,mu in terms]
            wave = 0
            for h,mu in terms:
                divisor = v*v//h
                if m % divisor == 0:
                    wave += mu/h * jacobi(-h*(m//divisor),s)
            predicted.append(wave/(v*s))
        assert max(abs(actual-np.array(predicted))) < 2e-12
        total += len(ms)
    return total

if __name__=="__main__":
    print(f"Square-factor identities verified for {square_factor_check()} modulus-norm pairs.")
    print("a H T   rational packet     dual packet      sqrt(aM)*error")
    for H,T in [(8,4),(32,6),(64,8),(128,8),(256,8)]:
        for a in (1,2,3,4,5,6,8,9):
            left,right,err=packet(a,H,T)
            print(f"{a:2d} {H:3d} {T:2d}   {left: .8f}       {right: .8f}      {err: .5f}")
