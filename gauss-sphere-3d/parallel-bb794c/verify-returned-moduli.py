"""Finite checks for the two cusp-pair Kloosterman identifications."""
import cmath
import math


def e_mod(h, modulus):
    return cmath.exp(2j * math.pi * (h % modulus) / modulus)


def chi4(h):
    return 0 if h % 2 == 0 else (1 if h % 4 == 1 else -1)


def gauss(h, k, modulus):
    return sum(e_mod(h * a * a + k * a, modulus) for a in range(modulus))


def kloo(m, n, modulus, twisted=False):
    return sum((chi4(a) if twisted else 1)
               * e_mod(m * a + n * pow(a, -1, modulus), modulus)
               for a in range(modulus) if math.gcd(a, modulus) == 1)


def verify():
    largest_error = 0
    cases = 0
    for q in range(3, 53):
        units = [a for a in range(q) if math.gcd(a, q) == 1]
        for k in range(1, 9):
            numerators = [(a, gauss(-a, 0, q) ** 3 * gauss(a, k, q))
                          for a in units]
            for m in range(1, 9):
                direct = sum(g * e_mod(-a * m, q)
                             for a, g in numerators) / q**2
                if q % 2:
                    cross_cusp = 0j
                    for b in units:
                        # ad - 4bc = 1 with d=q, precisely g W_4.
                        c = (-pow(4 * b, -1, q)) % q
                        cross_cusp += chi4(q) * e_mod(-m * b + k*k * c, q)
                    predicted = cross_cusp
                elif q % 4 == 0 and k % 2 == 0:
                    predicted = -4j * kloo(-m, -(k//2)**2, q, twisted=True)
                else:
                    predicted = 0j
                largest_error = max(largest_error, abs(predicted - direct))
                cases += 1
    assert largest_error < 2e-10, largest_error
    print(f"{cases} completed Gauss/cusp pairs; max error {largest_error:.3g}")


if __name__ == "__main__":
    verify()
