"""Check the ordinary, positive-degree metric variation at a ternary graph modulo 1009."""
from itertools import combinations_with_replacement, product

import numpy as np


PRIME = 1009
DIMENSION = 3


def monomials(low, high):
    return [
        alpha
        for degree in range(low, high + 1)
        for alpha in product(range(degree + 1), repeat=DIMENSION)
        if sum(alpha) == degree
    ]


def graph_coefficients():
    state = 0xAE5398C2
    graph = []
    for _ in range(2):
        coefficients = {}
        for alpha in monomials(2, 6):
            state = (1664525 * state + 1013904223) % (1 << 32)
            coefficients[alpha] = (state >> 12) % PRIME
        graph.append(coefficients)
    return graph


def metric_differential():
    pairs = list(combinations_with_replacement(range(DIMENSION), 2))
    row = {
        (alpha, pair): index
        for index, (alpha, pair) in enumerate(product(monomials(1, 6), pairs))
    }
    tangents = list(product(range(DIMENSION), monomials(2, 7)))
    normals = list(product(range(2), monomials(2, 6)))
    matrix = np.zeros((len(row), len(tangents) + len(normals)), dtype=np.int64)
    for col, (component, alpha) in enumerate(tangents):
        for derivative in range(DIMENSION):
            if alpha[derivative]:
                out = list(alpha)
                out[derivative] -= 1
                pair = tuple(sorted((component, derivative)))
                factor = 2 if derivative == component else 1
                matrix[row[tuple(out), pair], col] += factor * alpha[derivative]
    graph = graph_coefficients()
    for normal_col, (component, beta) in enumerate(normals):
        col = len(tangents) + normal_col
        for alpha, coefficient in graph[component].items():
            if sum(alpha) + sum(beta) > 8:
                continue
            for i, j in pairs:
                multiplicity = alpha[i] * (alpha[j] - (i == j))
                if multiplicity:
                    out = [a + b for a, b in zip(alpha, beta)]
                    out[i] -= 1
                    out[j] -= 1
                    matrix[row[tuple(out), (i, j)], col] -= 2 * coefficient * multiplicity
    fixed_hessian = list(range(len(tangents))) + [
        len(tangents) + index for index, (_, beta) in enumerate(normals) if sum(beta) >= 3
    ]
    return matrix, fixed_hessian


def modular_rank(matrix):
    values = matrix.copy() % PRIME
    pivot = 0
    for col in range(values.shape[1]):
        candidates = np.flatnonzero(values[pivot:, col])
        if candidates.size == 0:
            continue
        selected = pivot + int(candidates[0])
        values[[pivot, selected]] = values[[selected, pivot]]
        inv = pow(int(values[pivot, col]), -1, PRIME)
        factors = values[pivot + 1:, col:col + 1] * inv % PRIME
        values[pivot + 1:, col:] -= factors * values[pivot, col:]
        values[pivot + 1:, col:] %= PRIME
        pivot += 1
        if pivot == values.shape[0]:
            break
    return pivot


if __name__ == '__main__':
    matrix, restricted = metric_differential()
    full_rank = modular_rank(matrix)
    restricted_rank = modular_rank(matrix[:, restricted])
    hessian_projection = 12 - full_rank + restricted_rank
    print(f'full matrix {matrix.shape}, rank {full_rank} mod {PRIME}')
    print(f'fixed-Hessian columns {len(restricted)}, rank {restricted_rank} mod {PRIME}')
    print(f'real Hessian projection rank at least {hessian_projection} on a generic open')
    assert full_rank == matrix.shape[0] == 498
    assert hessian_projection > 1
