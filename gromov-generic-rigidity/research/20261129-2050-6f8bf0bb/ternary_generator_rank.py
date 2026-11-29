"""Exact modular witnesses for the seven-jet ternary metric relations."""

from itertools import combinations_with_replacement
from math import factorial

import numpy as np


PRIME = 1009
PAIRS = list(combinations_with_replacement(range(3), 2))
GRAPH = (
    {(1, 0, 0): 1},
    {(0, 1, 0): 1},
    {(0, 0, 1): 1},
    {(2, 0, 0): 1, (0, 2, 0): 1, (0, 0, 2): 1, (1, 1, 1): 1},
    {(2, 0, 0): 1, (0, 2, 0): 2, (0, 0, 2): 3, (0, 0, 3): 1},
)


def monomials(order, homogeneous=False):
    degrees = [order] if homogeneous else range(order + 1)
    return [(i, j, d-i-j) for d in degrees
            for i in range(d + 1) for j in range(d-i + 1)]


def metric_jacobian(order):
    rows = monomials(order)
    cols = monomials(order+1)
    row_index = {a: i for i, a in enumerate(rows)}
    matrix = np.zeros((6*len(rows), 5*len(cols)), dtype=np.int64)
    for component, polynomial in enumerate(GRAPH):
        for j, v in enumerate(cols):
            for u, coefficient in polynomial.items():
                if sum(u) + sum(v) > order+2:
                    continue
                for h, (s, t) in enumerate(PAIRS):
                    weight = (u[s]*v[t] + u[t]*v[s])*coefficient
                    if weight:
                        w = [u[k]+v[k] for k in range(3)]
                        w[s] -= 1
                        w[t] -= 1
                        matrix[h*len(rows)+row_index[tuple(w)],
                               component*len(cols)+j] += weight
    return matrix % PRIME


def rref(matrix):
    matrix = matrix.copy() % PRIME
    pivots = []
    for col in range(matrix.shape[1]):
        row = len(pivots)
        candidates = np.flatnonzero(matrix[row:, col])
        if not len(candidates):
            continue
        pivot = row + candidates[0]
        matrix[[row, pivot]] = matrix[[pivot, row]]
        matrix[row] = matrix[row]*pow(int(matrix[row, col]), -1, PRIME) % PRIME
        factors = matrix[:, col].copy()
        factors[row] = 0
        matrix = (matrix-factors[:, None]*matrix[row]) % PRIME
        pivots.append(col)
        if len(pivots) == matrix.shape[0]:
            break
    return matrix, pivots


def right_kernel(matrix):
    reduced, pivots = rref(matrix)
    free = [j for j in range(matrix.shape[1]) if j not in pivots]
    basis = np.zeros((len(free), matrix.shape[1]), dtype=np.int64)
    basis[:, free] = np.eye(len(free), dtype=np.int64)
    basis[:, pivots] = -reduced[:len(pivots), free].T
    return basis % PRIME


def rank(matrix):
    return len(rref(matrix)[1])


if __name__ == '__main__':
    jet = monomials(7)
    point = {a: i for i, a in enumerate(jet)}
    normals = right_kernel(metric_jacobian(7).T)
    quartics = monomials(4, homogeneous=True)
    coefficients = np.zeros((len(normals), len(quartics)), dtype=np.int64)
    # Diagonal 11 of the cubic cofactor generator is a nonzero multiple of xyz.
    # The Jacobian uses Taylor coefficients. Convert to derivative symbols.
    for k, u in enumerate(quartics):
        a = tuple(x+1 for x in u)
        a_factorial = factorial(a[0])*factorial(a[1])*factorial(a[2])
        coefficients[:, k] = normals[:, point[a]]*pow(a_factorial, -1, PRIME) % PRIME

    quintics = monomials(5, homogeneous=True)
    index5 = {v: j for j, v in enumerate(quintics)}
    multiples = np.zeros((3*len(normals), len(quintics)), dtype=np.int64)
    restricted = np.zeros((len(normals), 5), dtype=np.int64)
    for k, u in enumerate(quartics):
        restricted[:, u[0]] += coefficients[:, k]  # substitute z=y
        for j in range(3):
            v = list(u)
            v[j] += 1
            multiples[j*len(normals):(j+1)*len(normals), index5[tuple(v)]] += coefficients[:, k]
    result = (len(normals), rank(coefficients), rank(multiples), rank(restricted))
    print('left nullity, quartic rank, quintic multiples, binary quartics:', result)
    assert result == (6, 6, 15, 5)

    # Additional witness check, independent of the Hilbert propagation argument.
    # The singular pencil points of diag(1,2,3) paired with I split over F_1009.
    characteristic_points = []
    for i in range(3):
        j, k = [a for a in range(3) if a != i]
        for t in range(PRIME):
            if ((j-i)*t*t+k-i) % PRIME == 0:
                pt = [0, 0, 0]
                pt[j], pt[k] = 1, t
                characteristic_points.append(tuple(pt))
    assert len(characteristic_points) == 6
    for pt in characteristic_points:
        values = np.array([np.prod([pow(z, d, PRIME) for z, d in zip(pt, a)])
                           for a in quartics], dtype=np.int64)
        assert not np.any((coefficients @ values) % PRIME)
    print('six characteristic zeros at the modular witness:', characteristic_points)
