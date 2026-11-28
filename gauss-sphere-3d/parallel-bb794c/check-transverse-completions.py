"""Check the arithmetic normalizations for zero and nonzero transverse frequencies."""
from cmath import exp, pi
from functools import cache
from math import gcd, sqrt
from sympy import jacobi_symbol


def E(k, m):
    return exp(2j * pi * (k % m) / m)


def eps(a):
    return 1 if a % 4 == 1 else 1j


@cache
def jac(a, m):
    return int(jacobi_symbol(a, m))


def complete(h, N, v):
    q = 4 * h
    return sum(jac(h, a) / eps(a) * E(N*a + pow(a, -1, q)*v*v, q)
               for a in range(1, q, 2) if gcd(a, q) == 1)


def check(h, N):
    hodd, a = h, 0
    while hodd % 2 == 0:
        hodd //= 2
        a += 1
    q2 = 2**(a + 2)
    gauss = sum(jac(b, hodd)*E(N*b, hodd) for b in range(hodd))
    two = sum(jac(2, b)**a / eps(b)*E(N*b, q2) for b in range(1, q2, 2))
    assert abs(complete(h, N, 0) - two * eps(hodd) * gauss) < 1e-8
    if h % 2 == 0:
        return
    c = (1 - 1j) * (1 if N % 4 in [0, 3] else -1)
    for w in [1, 2, 3, 5]:
        long = eps(h) * sum(jac(b, h)*E(N*b + pow(4*b, -1, h)*w*w, h)
                            for b in range(h) if gcd(b, h) == 1)
        assert abs(complete(h, N, 2*w) - c * long) < 1e-8
        if gcd(w, h) == 1:
            roots = sum(E(w*b, h) for b in range(h) if (b*b-N) % h == 0)
            assert abs(long - eps(h)**2 * sqrt(h) * roots) < 1e-8


for h in range(1, 97):
    for N in range(1, 42):
        check(h, N)
print("All 3,936 pairs passed, including nonsquarefree and even moduli.")
