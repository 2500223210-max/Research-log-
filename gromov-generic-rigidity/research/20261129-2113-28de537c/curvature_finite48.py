"""Finite graph-jet test for (n,q)=(4,8), in ordinary monomials, mod 101."""
from itertools import combinations_with_replacement, product
import sys
import numpy as np

prime = 101
dimension = 4
normal_dimension = int(sys.argv[2]) if len(sys.argv) > 2 else 4
order = int(sys.argv[1]) if len(sys.argv) > 1 else 5
coordinate_pairs = list(combinations_with_replacement(range(dimension), 2))


def monomials(degree):
    return [a for a in product(range(degree + 1), repeat=dimension)
            if sum(a) == degree]


def reduced_kernel(matrix):
    matrix = matrix.astype(np.int32) % prime
    pivots = []
    for column in range(matrix.shape[1]):
        row = len(pivots)
        candidates = np.flatnonzero(matrix[row:, column])
        if not candidates.size:
            continue
        pivot = row + candidates[0]
        matrix[[row, pivot]] = matrix[[pivot, row]]
        inverse = pow(int(matrix[row, column]), -1, prime)
        matrix[row] = matrix[row] * inverse % prime
        factors = matrix[:, column].copy()
        factors[row] = 0
        matrix = (matrix - factors[:, None] * matrix[row]) % prime
        pivots.append(column)
        if len(pivots) == matrix.shape[0]:
            break
    free = sorted(set(range(matrix.shape[1])) - set(pivots))
    kernel = np.zeros((matrix.shape[1], len(free)), dtype=np.int32)
    kernel[free] = np.eye(len(free), dtype=np.int32)
    kernel[pivots] = -matrix[:len(pivots), free] % prime
    return len(pivots), kernel


def quadratic_monomial(i, j):
    powers = [0] * dimension
    powers[i] += 1
    powers[j] += 1
    return tuple(powers)


def verify():
    rng = np.random.default_rng(0)
    h = rng.integers(0, prime, (normal_dimension, len(coordinate_pairs)))
    degrees = range(2, order + 1)
    terms = [a for degree in degrees for a in monomials(degree)]
    rows = {(ij, a): index for index, (ij, a)
            in enumerate(product(coordinate_pairs, terms))}
    tangent = [(i, a) for i in range(dimension) for degree in degrees
               for a in monomials(degree + 1)]
    normal = list(product(range(normal_dimension), terms))
    matrix = np.zeros((len(rows), len(tangent) + len(normal)), dtype=np.int32)
    for column, (i, powers) in enumerate(tangent):
        for j, exponent in enumerate(powers):
            if exponent:
                a = list(powers)
                a[j] -= 1
                matrix[rows[tuple(sorted((i, j))), tuple(a)], column] += exponent * (1 + (i == j))
    hessian_terms = [[] for _ in range(normal_dimension)]
    for s in range(normal_dimension):
        for ij, entry in zip(coordinate_pairs, h[s]):
            hessian_terms[s].append((ij, (0,) * dimension, entry))
        for degree in range(3, order + 1):
            for powers in monomials(degree):
                coefficient = int(rng.integers(0, prime))
                for i, j in coordinate_pairs:
                    factor = powers[i] * (powers[j] - (i == j))
                    if factor:
                        a = list(powers)
                        a[i] -= 1
                        a[j] -= 1
                        hessian_terms[s].append(((i, j), tuple(a), coefficient * factor % prime))
    for column, (s, a) in enumerate(normal, len(tangent)):
        for ij, b, value in hessian_terms[s]:
            if sum(a) + sum(b) <= order:
                powers = tuple(i + j for i, j in zip(a, b))
                matrix[rows[ij, powers], column] = value
    rank, kernel = reduced_kernel(matrix)
    vector = kernel @ np.arange(1, kernel.shape[1] + 1) % prime
    k = np.array([[vector[len(tangent) + normal.index((s, quadratic_monomial(i, j)))]
                   * (1 + (i == j)) for i, j in coordinate_pairs]
                  for s in range(normal_dimension)])
    restriction = [z for z, (i, j) in enumerate(coordinate_pairs) if j < 3]
    frame_rank, _ = reduced_kernel(np.vstack((h, k))[:, restriction])
    if len(sys.argv) > 3 and sys.argv[3] == "stress":
        _, stresses = reduced_kernel(matrix.T)
        top_rows = np.array([
            stresses[[rows[ij, a] for ij in coordinate_pairs], s]
            for s in range(stresses.shape[1]) for a in monomials(order)
        ])
        stress_rank, _ = reduced_kernel(top_rows)
        print("Conormal dimension and top coefficient rank:", stresses.shape[1], stress_rank)
    return matrix.shape, rank, frame_rank


if __name__ == "__main__":
    print(verify())
