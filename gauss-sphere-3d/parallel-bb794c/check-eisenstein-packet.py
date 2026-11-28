"""Finite norm congruence checks for the two cusp packet series."""
from math import gcd


def chi(n):
    return (0, 1, 0, -1)[n % 4]


def local_count(p, k, d):
    q = p**k
    if p == 2:
        v = 0
        while d % 2 == 0:
            v += 1
            d //= 2
        return q if k <= v else 2 * q * (d % 4 == 3)
    v = 0
    while d % p == 0:
        v += 1
        d //= p
    result = 0
    for j in range(min(k, v) + 1):
        base = 1 if j == k else p ** (k - j) - chi(p) * p ** (k - j - 1)
        result += (chi(p) * p) ** j * base
    return result


def predicted(a, d):
    p = 2
    result = 1
    while p <= a:
        k = 0
        while a % p == 0:
            k += 1
            a //= p
        if k:
            result *= local_count(p, k, d)
        p += 1
    return result


def counts(m):
    row = [0] * m
    for b in range(m):
        for c in range(m):
            row[(b*b + c*c) % m] += 1
    return row


for a in range(1, 101):
    first = counts(2*a)
    second = counts(a) if a % 2 == 0 else None
    for d in range(1, 101):
        assert first[(a*a - d) % (2*a)] == 2 * predicted(a, d), (a, d)
        if second:
            assert second[(-d) % a] == 2 * predicted(a // 2, d), (a, d)
print("Both cusp coefficient identities hold for 1 <= a,d <= 100.")
