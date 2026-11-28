"""Exact vertex and exponent checks for the one-extra-coordinate sphere estimate."""
from fractions import Fraction as F
from itertools import combinations

k, l = F(3316, 8695), F(914, 1739)
rho = F(491, 2000)


def old_bounds(u, v):
    return (
        u / 2 - v,
        (k * (1 + v) + (l - 2 * k) * u / 2) / (1 + k),
        (l * (1 + v) + (k - 2 * l) * u / 2) / (1 + k),
    )


def triangle():
    planes = []
    for i, constant in enumerate(old_bounds(F(0), F(0))):
        a = old_bounds(F(1), F(0))[i] - constant
        b = old_bounds(F(0), F(1))[i] - constant
        planes.append((a, b, rho - constant))
    for (a, b, c), (d, e, f) in combinations(planes, 2):
        det = a * e - b * d
        u, v = (c * e - b * f) / det, (a * f - c * d) / det
        assert min(old_bounds(u, v)) == rho
        yield u, v


def check(u, v):
    k0 = 2 + 2 * v - 2 * u
    s = u - 2 * rho
    s0 = (2 * u - k0) / 3
    assert min(s, u - v - s, k0, s0, k0 + s0 - u) > 0
    g = (3 * s + k0 - 2 * u) / 2
    b = v + k0 + s - u
    xi = 2 * s + k0 - 2
    cost = max(0, k0 + 2 * g + xi)
    margins = [
        s - 8 * g - cost,
        2 * b - 8 * g - cost,
        k0 - 8 * g - cost,
        s + 2 * b - k0 - 2 * g - 8 * g - cost,
        -k0 - 2 * g - 2 * xi,
    ]
    assert min(margins) > 0
    return margins


if __name__ == "__main__":
    from math import lcm

    for u, v in triangle():
        margins = check(u, v)
        den = lcm(*(x.denominator for x in margins))
        print(u, v, [int(den * x) for x in margins], den)
    print("squared-radius exponent", (1 + rho) / 2)
