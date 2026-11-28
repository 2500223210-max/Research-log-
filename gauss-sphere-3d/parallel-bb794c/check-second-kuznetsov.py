"""Check the two exact completed coefficient formulas at all small moduli."""
from cmath import exp, pi
from math import gcd


def character_4(integer):
    return 0 if integer % 2 == 0 else (-1) ** ((integer - 1) // 2)


def verify_modulus(q):
    roots = [exp(2j * pi * left / q) for left in range(q)]
    units = [h for h in range(q) if gcd(q, h) == 1]
    gauss = {
        h: sum(roots[h * a * a % q] for a in range(q))
        for h in units
    }
    for m in (1, 3, 4, 8, 9, 15, 26):
        original = [
            sum(gauss[h].conjugate() ** 3 * roots[h * (a * a - m) % q]
                for h in units) / q**3
            for a in range(q)
        ]
        for k in range(q):
            left = sum(original[a] * roots[k * a % q] for a in range(q)) / q
            if q % 2:
                inv4 = pow(4, -1, q)
                right = character_4(q) * sum(
                    roots[(-m * h - k * k * inv4 * pow(h, -1, q)) % q]
                    for h in units
                ) / q**2
            elif q % 4 == 0 and k % 2 == 0:
                right = -4j * sum(
                    character_4(h) * roots[(-m*h - (k//2)**2 * pow(h, -1, q)) % q]
                    for h in units
                ) / q**2
            else:
                right = 0
            assert abs(left - right) < 2e-10, (q, m, k, left, right)


if __name__ == "__main__":
    for modulus in range(1, 81):
        verify_modulus(modulus)
    print("Verified all 22,680 completed coefficients at moduli 1 through 80.")
