"""Check the quadratic completions, reciprocity, and common-prime local sums."""
import cmath
import math


def e(t):
    return cmath.exp(2j * math.pi * (t % 1))


def gauss(a, k, modulus):
    return sum(e((a*x*x + k*x) / modulus) for x in range(modulus))


def check_completion():
    worst = 0.0
    tests = 0
    for q in range(3, 36):
        if q % 4 == 2:
            continue
        for h in range(1, 12):
            if math.gcd(q, h) != 1:
                continue
            a = -h
            base = gauss(-a, 0, q) ** 3 * gauss(a, 0, q) / q**2
            for k in range(-7, 8):
                mixed = gauss(-a, 0, q)**3 * gauss(a, k, q) / q**2
                if q % 4 == 0 and k % 2:
                    expected = 0
                elif q % 2:
                    expected = base * e(-k*k * pow(q, -1, 4*h) / (4*h))
                else:
                    expected = base * e(-(k//2)**2 * pow(q, -1, h) / h) if h > 1 else base
                measured = mixed * e(-k*k / (4*h*q))
                worst = max(worst, abs(measured-expected))
                tests += 1
    assert worst < 2e-10
    return tests, worst


def check_shared_primes():
    largest_ratio = 0
    tests = 0
    for prime in (2, 3, 5):
        for power in range(1, 5):
            modulus = prime ** power
            for denominator, numerator in [(prime, 1), (prime**2, 1), (2*prime, 1)]:
                q0, k0 = 1, 0
                inverse_phase = [
                    -((k0+numerator*z)**2) * pow(q0+denominator*z, -1, modulus)
                    for z in range(modulus)
                ]
                for shift in range(min(21, modulus)):
                    total = sum(e((term+shift*z)/modulus) for z, term in enumerate(inverse_phase))
                    largest_ratio = max(largest_ratio, abs(total)/math.sqrt(modulus))
                    tests += 1
    assert largest_ratio < 3
    return tests, largest_ratio


if __name__ == "__main__":
    tests, error = check_completion()
    print(f"Exact odd/even joint completion comparisons: {tests}; maximum residual {error:.3e}")
    tests, ratio = check_shared_primes()
    print(f"Shared-prime progression checks: {tests}; maximum normalized complete sum {ratio:.5f}")
