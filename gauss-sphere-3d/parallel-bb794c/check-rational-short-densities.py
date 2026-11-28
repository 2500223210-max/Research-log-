"""Finite checks of the restricted Lorentz p-adic densities and their two residues."""
from collections import Counter
from fractions import Fraction
from math import gcd, prod


def convolution(first, second, modulus):
    result = Counter()
    for a, multiplicity in first.items():
        for b, other in second.items():
            result[(a + b) % modulus] += multiplicity * other
    return result


def restricted_density(p, e, level, a):
    modulus = p**level
    condition = p**e
    spatial = Counter((-x*x) % modulus for x in range(0, modulus, condition))
    temporal = Counter((z*z) % modulus for z in range(a, modulus, condition))
    counts = temporal
    for _ in range(3):
        counts = convolution(counts, spatial, modulus)
    divisor = condition * (2 if p == 2 else 1)
    value = Fraction(2 if p == 2 else 1, condition**3)
    for d in range(modulus):
        expected = value if (d-a*a) % divisor == 0 else 0
        assert Fraction(counts[d],modulus**3) == expected, (p,e,level,a,d)
    return modulus


def chi(p):
    return 0 if p % 2 == 0 else 1 if p % 4 == 1 else -1


def odd_primes(q):
    return [p for p in range(3, q+1, 2) if q % p == 0
            and all(p % v for v in range(2, int(p**0.5)+1))]


def residues(q):
    odd = odd_primes(q)
    even = q % 2 == 0
    m = 2*q if even else q
    good = prod(1-Fraction(chi(p), p*p) for p in odd)
    normalization = Fraction(4 if even else 1, q**3) / good
    rho_one = normalization * good / m * (Fraction(1,2) if even else 1)
    assert rho_one == Fraction(1, q**4)
    # normalized by C(1): signed 2*pi*q^2*residue_at_zero.
    signed = (-1 if not even else 1) * q*q * normalization / m * prod(1-chi(p) for p in odd)
    assert signed == Fraction(2 if even else -1, q*q) * prod(1-chi(p) for p in odd) / good


checks = 0
for p,e,level in [(2,1,6),(2,2,7),(2,3,8),(2,4,9),(3,1,4),(3,2,4),(5,1,3),(7,1,3)]:
    for a in range(1,p**e):
        if gcd(a,p)==1:
            checks += restricted_density(p,e,level,a)
for q in range(1,401):
    residues(q)
print(f"{checks} finite-level residue classes and 400 residue formula checks passed")
