"""Exact mod-1009 left nullities for the coordinate-speed jet map R^n -> R^(n-1)."""

from itertools import combinations_with_replacement
from math import comb

import numpy as np

PRIME = 1009


def monomials(n, degree):
    return [tuple(indices.count(i) for i in range(n))
            for indices in combinations_with_replacement(range(n), degree)]


def cubic_model(n):
    """The first n-1 tangent columns are standard and the last is all ones."""
    seed = 71
    nonlinear = []
    for degree in (2, 3):
        for exponent in monomials(n, degree):
            values = []
            for _ in range(n-1):
                seed = 48271 * seed % 2147483647
                values.append(seed % 9 - 4)
            nonlinear.append((exponent, np.array(values, dtype=np.int64)))
    return nonlinear


def matrix_rank(matrix):
    matrix = matrix.copy() % PRIME
    row = 0
    for col in range(matrix.shape[1]):
        hits = np.flatnonzero(matrix[row:, col])
        if not len(hits):
            continue
        pivot = row + hits[0]
        matrix[[row, pivot]] = matrix[[pivot, row]]
        unit = pow(int(matrix[row, col]), -1, PRIME)
        normalized = matrix[row, col:] * unit % PRIME
        matrix[row+1:, col:] = (matrix[row+1:, col:]
                                 - matrix[row+1:, col, None] * normalized) % PRIME
        row += 1
        if row == len(matrix):
            break
    return row


def coefficient_index(exponent, i):
    return tuple(a - (i == j) for j, a in enumerate(exponent))


def consistency_matrix(n, order):
    q = n-1
    model = cubic_model(n)
    nfree = comb(order+1, n)
    relations = []
    dual = {}
    next_free = 0
    for degree in range(order+1, 0, -1):
        for alpha in monomials(n, degree):
            rhs = np.zeros((q, nfree), dtype=np.int64)
            for i, alpha_i in enumerate(alpha):
                if not alpha_i:
                    continue
                for exponent, vector in model:
                    if not exponent[i] or degree + sum(exponent)-2 > order:
                        continue
                    beta = list(map(sum, zip(alpha, exponent)))
                    beta[i] -= 2
                    rhs -= alpha_i * exponent[i] * vector[:, None] * dual[i, tuple(beta)]
            rhs %= PRIME

            # Contributions of the last tangent column to each coordinate are equal.
            missing = [i for i in range(q) if not alpha[i]]
            if alpha[q]:
                if missing:
                    last = rhs[missing[0]]
                    relations.extend(rhs[i] - last for i in missing[1:])
                else:
                    last = np.zeros(nfree, dtype=np.int64)
                    last[next_free] = 1
                    next_free += 1
                dual[q, coefficient_index(alpha, q)] = (
                    last * pow(alpha[q], -1, PRIME) % PRIME)
            else:
                last = np.zeros(nfree, dtype=np.int64)
                relations.extend(rhs[i] for i in missing)
            for i in range(q):
                if alpha[i]:
                    dual[i, coefficient_index(alpha, i)] = (
                        (rhs[i] - last) * pow(alpha[i], -1, PRIME) % PRIME)
    assert next_free == nfree
    return np.array(relations, dtype=np.int64).reshape(len(relations), nfree)


if __name__ == '__main__':
    for n, order, expected in ((3, 3, 0), (3, 4, 2), (4, 8, 0), (4, 9, 25)):
        matrix = consistency_matrix(n, order)
        left_nullity = matrix.shape[1] - matrix_rank(matrix)
        full_rows = n * comb(n+order, n)
        full_cols = (n-1) * comb(n+order+1, n)
        print(n, order, (full_rows, full_cols), matrix.shape, left_nullity, flush=True)
        assert left_nullity == expected
