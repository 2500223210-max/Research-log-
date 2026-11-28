"""Numerical checks of notes 46 and 54; requires NumPy and SciPy."""
from math import isqrt, pi, sqrt
import numpy as np
from scipy.fft import ifft


def gaussian(t):
    if t > 40:
        return 0.0
    js = np.arange(1, isqrt(int(55 / (pi * t))) + 2, dtype=float)
    argument = pi * t * js ** 2
    return float(12 * t / pi * (np.exp(-argument) / (-np.expm1(-2 * argument))).sum())


def endpoint_terms(q, endpoints):
    all_a = np.arange(q, dtype=np.int64)
    quadratic_counts = np.bincount(all_a ** 2 % q, minlength=q)
    gauss = q * ifft(quadratic_counts)
    units = all_a[np.gcd(all_a, q) == 1]
    angles = 2j * pi * units / q
    coeffs = (gauss[units] / q) ** 3 / (-np.expm1(angles))
    return np.array([np.dot(coeffs, np.exp(-(n % q) * angles)).real for n in endpoints])


def exact_ball(n):
    radius = isqrt(n)
    return sum(2 * isqrt(n - a*a - b*b) + 1
               for a in range(-radius, radius + 1)
               for b in range(-isqrt(n - a*a), isqrt(n - a*a) + 1))


if __name__ == "__main__":
    endpoints = np.array([100, 271, 625, 1111, 1600, 2303])
    radii = np.sqrt(endpoints)
    scale = radii ** (3 / 7)
    sums = np.zeros((len(endpoints), 2))
    cutoff = int(23 * max(radii * scale)) + 1
    for q in range(2, cutoff):
        if q % 4 == 2:
            continue
        effective_q = q / (2 if q % 4 == 0 else 1)
        terms = endpoint_terms(q, endpoints)
        for j, (r, t) in enumerate(zip(radii, scale)):
            sums[j, 0] += terms[j] * gaussian(effective_q / (r * t))
            sums[j, 1] += terms[j] * gaussian(effective_q * t / r)
    print("N, true normalized error, observed residual (single), residual (both)")
    for n, r, t, (upper, lower) in zip(endpoints, radii, scale, sums):
        true = (exact_ball(int(n)) - 4*pi*r**3/3) / r
        single = pi + 2*pi*upper / (1 - 1/t)
        both = pi + 2*pi*(upper - lower/t) / (1 - 1/t)
        print(f"{n:4d} {true:12.7f} {true-single:12.7f} {true-both:12.7f}")
