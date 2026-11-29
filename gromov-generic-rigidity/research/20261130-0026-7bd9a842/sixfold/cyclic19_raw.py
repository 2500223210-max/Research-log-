"""Direct uncompressed metric Jacobian in ordinary monomials for small windows."""
from collections import defaultdict
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
import random
import sys

import numpy as np

from field import echelon

WEIGHTS = (1, 8, 7, 18, 11, 12)
NORMAL_EDGES = tuple(combinations(range(6), 2))
TENSOR = tuple(combinations_with_replacement(range(6), 2))


@lru_cache(None)
def monomials(degree):
    if degree < 0:
        return ()
    return tuple(sorted(tuple(t.count(i) for i in range(6))
                        for t in combinations_with_replacement(range(6), degree)))


def weight(power):
    return sum(k*w for k, w in zip(power, WEIGHTS)) % 19


def rotate(power, steps):
    return tuple(power[(i-steps) % 6] for i in range(6))


def hessians():
    cubic = {}
    for gap in (1, 2, 3):
        rng = random.Random(72803 + gap)
        base = {}
        for u in monomials(3):
            if weight(u) != (WEIGHTS[0] + WEIGHTS[gap]) % 19:
                continue
            opposite = rotate(u, 3)
            if gap == 3 and opposite < u:
                continue
            coefficient = rng.choice((-5, -3, -2, -1, 1, 2, 3, 5))
            base[u] = coefficient
            if gap == 3:
                base[opposite] = coefficient
        cubic[gap] = base

    edge_polynomials = {}
    for i, j in NORMAL_EDGES:
        gap = j-i
        step = i if gap <= 3 else j
        terms = {rotate(u, step): c for u,c in cubic[min(gap, 6-gap)].items()}
        power = [0]*6
        power[i] = power[j] = 1
        terms[tuple(power)] = 1
        edge_polynomials[i,j] = terms

    normal = []
    for i,j in NORMAL_EDGES:
        if (i,j) == (0,3):
            continue
        terms = defaultdict(int, edge_polynomials[i,j])
        if j-i == 3:
            for u,c in edge_polynomials[0,3].items():
                terms[u] -= c
        derivatives = []
        for u,c in terms.items():
            for a,b in TENSOR:
                factor = c*u[a]*(u[b]-(a == b))
                if factor:
                    v = list(u)
                    v[a] -= 1
                    v[b] -= 1
                    derivatives.append((a,b,tuple(v),factor))
        normal.append(((WEIGHTS[i]+WEIGHTS[j]) % 19, derivatives))
    return normal


def raw(order, cut, character):
    rows = {}
    for degree in range(cut, order+1):
        for u in monomials(degree):
            for i, j in TENSOR:
                if (weight(u)+WEIGHTS[i]+WEIGHTS[j]) % 19 == character:
                    rows[i,j,u] = len(rows)

    columns = []
    for degree in range(cut+1, order+2):
        for u in monomials(degree):
            for i in range(6):
                if (weight(u)+WEIGHTS[i]) % 19 != character:
                    continue
                entries = []
                for j, power in enumerate(u):
                    if power:
                        v = list(u)
                        v[j] -= 1
                        row = rows[min(i,j),max(i,j),tuple(v)]
                        entries.append((row, power*(1+(i == j))))
                columns.append(entries)

    normal = hessians()
    for degree in range(cut, order+1):
        for u in monomials(degree):
            for normal_weight, derivatives in normal:
                if (weight(u)+normal_weight) % 19 != character:
                    continue
                entries = []
                for i,j,v,coefficient in derivatives:
                    power = tuple(a+b for a,b in zip(u,v))
                    if sum(power) <= order:
                        entries.append((rows[i,j,power], -2*coefficient))
                columns.append(entries)

    transpose = np.zeros((len(columns),len(rows)), dtype=np.float32)
    for k, entries in enumerate(columns):
        for row, coefficient in entries:
            transpose[k,row] += coefficient
    transpose %= 97
    pivots = echelon(transpose)
    return len(rows), len(columns), len(pivots), len(rows)-len(pivots)


if __name__ == '__main__':
    from cyclic19 import configure, nonzero_weight
    configure()
    order, cut = map(int, sys.argv[1:3])
    for character in map(int, sys.argv[3:]):
        direct = raw(order, cut, character)
        _, remaining = nonzero_weight(order, (character,), cut=cut)
        print("primal check",order,cut,character,direct,remaining,flush=True)
        assert direct[-1] == remaining
