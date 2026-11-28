from fractions import Fraction
from functools import cache

@cache
def counts(q):
    sq = [0] * q
    for x in range(q):
        sq[x*x % q] += 1
    pair = [0] * q
    for i, ni in enumerate(sq):
        for j, nj in enumerate(sq):
            pair[(i+j) % q] += ni*nj
    triple = [0] * q
    for i, ni in enumerate(pair):
        for j, nj in enumerate(sq):
            triple[(i+j) % q] += ni*nj
    return sq, triple

def density(q, h):
    return Fraction(counts(q)[1][h % q], q*q)

def chi4(n):
    return 0 if n % 2 == 0 else (1 if n % 4 == 1 else -1)

checks = 0
for h in range(1, 65):
    for p, max_k in [(3, 4), (5, 3), (7, 2), (11, 2)]:
        prev = 1
        for k in range(1, max_k+1):
            q = p**k
            roots = counts(q)[0][h % q]
            diff = density(q,h) - density(q//p,h)
            assert diff == Fraction(chi4(p)**k * (roots-prev), q)
            prev = roots
            checks += 1
    for k in range(2, 9):
        q = 2**k
        val = 0
        for x in range(q):
            d = x*x - h
            if d % (q//4) == 0:
                val += chi4(d//(q//4))
        assert density(q,h)-density(q//2,h) == -Fraction(val, q)
        checks += 1
    for j in range(1, 51):
        assert density(2*j,h+j*j) == density(2*j,h)
        checks += 1
print(f"{checks} exact local checks passed.")
