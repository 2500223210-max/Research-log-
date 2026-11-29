"""Exact small finite-field witnesses for four-block mixed quartics."""
from itertools import combinations, product

import numpy as np


def check(block_size, edge_count):
    modulus = 101
    state = 2026
    indices = range(block_size)
    monomials = list(product(indices, repeat=4))
    rows = []
    for first, second in combinations(range(4), 2):
        left, right = [i for i in range(4) if i not in (first, second)]
        for _ in range(edge_count):
            quadric = np.empty((block_size, block_size), dtype=np.int64)
            for i, j in product(indices, repeat=2):
                state = (1664525 * state + 1013904223) % (2**32)
                quadric[i, j] = (state >> 12) % modulus
            for a, b in product(indices, repeat=2):
                rows.append([
                    quadric[m[first], m[second]]
                    if m[left] == a and m[right] == b else 0
                    for m in monomials
                ])
    matrix = np.array(rows)
    rank = 0
    for col in range(len(monomials)):
        candidates = np.flatnonzero(matrix[rank:, col])
        if candidates.size == 0:
            continue
        pivot = rank + int(candidates[0])
        matrix[[rank, pivot]] = matrix[[pivot, rank]]
        inv = pow(int(matrix[rank, col]), -1, modulus)
        factors = (matrix[rank + 1:, col] * inv) % modulus
        matrix[rank + 1:] = (matrix[rank + 1:] - factors[:, None] * matrix[rank]) % modulus
        rank += 1
    print(block_size, edge_count, matrix.shape, rank)
    assert rank == len(monomials)


if __name__ == "__main__":
    check(3, 2)
    check(4, 3)
