"""Verify the two completed phases directly from the defining Gauss sums."""

from cmath import exp
from fractions import Fraction
from math import gcd, pi


def character_four(n):
    return (0, 1, 0, -1)[n % 4]


def phase(x):
    return exp(2j * pi * float(x % 1))


def gauss(c, b, d):
    return sum(phase(Fraction(c * u * u + b * u, d)) for u in range(d))


def check():
    counts = {"odd": 0, "divisible by four": 0}
    worst = 0.0
    for d in range(1, 49):
        if d % 4 == 2:
            continue
        for c in range(1, 12):
            if gcd(c, d) != 1:
                continue
            g = gauss(c, 0, d)
            j = 19
            for t in range(-10, 11):
                product = g * gauss(c, 2 * c * j - t, d) / d
                for tau in (Fraction(-1, 2), Fraction(0), Fraction(3, 11)):
                    radius = j + tau
                    raw = product * phase(c * radius**2 / d)
                    arch = (t + 2 * c * tau) * (j + tau / 2 - Fraction(t, 4 * c))
                    if d % 2:
                        inverse = pow(d, -1, 4 * c)
                        expected = character_four(d) * phase(Fraction(inverse * t**2, 4 * c) + arch / d)
                        branch = "odd"
                    else:
                        expected = 0j
                        if t % 2 == 0:
                            inverse = pow(d, -1, c)
                            v = t // 2
                            expected = 2j * character_four(c) * phase(Fraction(inverse * v**2, c) + arch / d)
                        branch = "divisible by four"
                    error = abs(raw - expected)
                    if error > 1e-10:
                        raise AssertionError((d, c, j, tau, t, raw, expected))
                    worst = max(worst, error)
                    counts[branch] += 1
    print(counts, 'largest absolute error', f'{worst:.3g}')


if __name__ == '__main__':
    check()
