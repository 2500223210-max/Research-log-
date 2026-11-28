"""Independent finite checks for the reflected completed three-square kernel."""
from fractions import Fraction
from functools import cache
from math import exp, isqrt, pi, sqrt

from sympy import factorint, kronecker_symbol


@cache
def chi(discriminant, integer):
    return int(kronecker_symbol(discriminant, integer))


def field_data(m):
    factors = factorint(m)
    generator = -1
    for prime, valuation in factors.items():
        if valuation % 2:
            generator *= prime
    discriminant = generator if generator % 4 == 1 else 4 * generator
    conductor = isqrt(4 * m // abs(discriminant))
    assert abs(discriminant) * conductor ** 2 == 4 * m
    return discriminant, conductor, factors


def local_poly(p, a, twist):
    coefficients = {}
    def add(power, coefficient):
        n = p ** power
        coefficients[n] = coefficients.get(n, 0) + coefficient
    if p > 2 or not twist:
        for j in range(a + 1):
            add(2 * j, p ** j)
        for j in range(a):
            add(2 * j + 1, -(2 if p == 2 else twist) * p ** j)
    elif twist == -1:
        add(0, 1)
        add(2 * (a + 1), 2 ** (a + 1))
        for j in range(a + 1):
            add(2 * j + 1, -2 ** j)
    else:
        for j in range(a + 1):
            for power, coefficient in enumerate((1, -3, 2)):
                add(2 * j + power, coefficient * 2 ** j)
    return coefficients


def correction(m, discriminant, factors):
    poly = {1: 1}
    for p in sorted(set(factors) | {2}):
        values = local_poly(p, factors.get(p, 0) // 2, chi(discriminant, p))
        poly = {n * k: c * v for n, c in poly.items() for k, v in values.items()}
    return poly


@cache
def linear_character_sum(discriminant):
    return sum(i * chi(discriminant, i) for i in range(1, -discriminant))


def residue(m, discriminant, conductor, poly):
    local = sum(Fraction(v, n) for n, v in poly.items())
    return Fraction(-conductor * linear_character_sum(discriminant), -2 * discriminant) * local


def j_value(m, discriminant, y, poly):
    decay = pi / (sqrt(m) * y)
    cutoff = int(55 / decay) + 2
    coefficients = [0] * (cutoff + 1)
    for d in range(1, cutoff + 1):
        weight = chi(discriminant, d)
        for k in range(d, cutoff + 1, d):
            coefficients[k] += weight
    return sum(value * sum(coefficients[k] * exp(-decay * n * k)
                           for k in range(1, 1 + cutoff // n))
               for n, value in poly.items())


def representation_counts(limit):
    counts = [0] * (limit + 1)
    for a in range(-isqrt(limit), isqrt(limit) + 1):
        for b in range(-isqrt(limit - a*a), isqrt(limit - a*a) + 1):
            maximum = isqrt(limit - a*a - b*b)
            for c in range(0, maximum + 1):
                counts[a*a + b*b + c*c] += 1 if c == 0 else 2
    return counts


if __name__ == "__main__":
    counts = representation_counts(256)
    largest = 0
    for m in range(1, len(counts)):
        discriminant, conductor, factors = field_data(m)
        poly = correction(m, discriminant, factors)
        r = residue(m, discriminant, conductor, poly)
        assert 24 * r == counts[m], (m, 24 * r, counts[m])
        if m % 7 == 0 or m in (1, 2, 3, 4, 8, 12, 16, 32, 64, 128, 256):
            for y in (.53, 1.78, 3.1):
                error = abs(j_value(m, discriminant, y, poly)
                            - y * j_value(m, discriminant, 1 / y, poly)
                            - float(r) * (y - 1))
                largest = max(largest, error)
    print("256 exact residues; maximum reflection error", largest)
    assert largest < 1e-10
