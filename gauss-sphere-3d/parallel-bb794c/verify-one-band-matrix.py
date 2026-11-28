"""Rational certificate for the three fixed centers of the signed time test."""

from fractions import Fraction as Q
from math import isqrt


def sqrt_bracket(value):
    scale = 2**90
    lower = isqrt(value.numerator * scale**2 // value.denominator)
    return Q(lower, scale), Q(lower + 1, scale)


def weighted(coefficient, interval):
    first, second = (coefficient * endpoint for endpoint in interval)
    return min(first, second), max(first, second)


def add(left, right):
    return left[0] + right[0], left[1] + right[1]


def normalized_hurwitz(x, cutoff=128):
    """Enclose x^(-3/2) zeta(-1/2,1/(2x)) by Euler--Maclaurin."""
    a = 1 / (2 * x)
    y = cutoff + a

    def term(n):
        return weighted(1 / x**2, sqrt_bracket(x * n + Q(1, 2)))

    total = (Q(0), Q(0))
    for n in range(cutoff):
        total = add(total, term(n))
    # After B4 the remainder has magnitude at most y^(-5/2)/1920.
    # The B4 term itself is positive and equal to that bound.
    endpoint = term(cutoff)
    lower_coefficient = -Q(2, 3) * y + Q(1, 2) - 1 / (24 * y)
    upper_coefficient = lower_coefficient + 1 / (960 * y**3)
    return (
        total[0] + weighted(lower_coefficient, endpoint)[0],
        total[1] + weighted(upper_coefficient, endpoint)[1],
    )


def main():
    centers = [Q(5, 4), Q(3, 2), Q(7, 4)]
    second = [1 / x**2 for x in centers]
    third = [normalized_hurwitz(x) for x in centers]
    determinant = (Q(0), Q(0))
    for i, entry in enumerate(third):
        cofactor = second[(i + 2) % 3] - second[(i + 1) % 3]
        determinant = add(determinant, weighted(cofactor, entry))
    lower, upper = determinant
    assert Q(764835, 10**9) < lower <= upper < Q(764837, 10**9)
    print("0.000764835 < det < 0.000764837 (rational enclosure)")


if __name__ == "__main__":
    main()
