"""Verify full ordinary metric jet ranks for the nonmaximal targets in the note."""
from functools import lru_cache
import hashlib
from itertools import combinations_with_replacement, product
import numpy as np

PRIME = 1009


@lru_cache(None)
def homogeneous_indices(n, degree):
    if n == 1:
        return [(degree,)]
    return [(i,) + tail for i in range(degree + 1)
            for tail in homogeneous_indices(n - 1, degree - i)]


def indices(n, order):
    return [a for degree in range(order + 1) for a in homogeneous_indices(n, degree)]


def coefficient(normal, alpha):
    key = ",".join(map(str, (normal,) + alpha)).encode("ascii")
    return int.from_bytes(hashlib.sha256(key).digest()[:4], "big") % PRIME


def matrix(n, r, order):
    # Taylor coefficients in ordinary monomials. Rows use twice the half-strain.
    tangent = indices(n, order + 1)
    normal = indices(n, order)
    tangent_id = {a: i for i, a in enumerate(tangent)}
    normal_id = {a: i for i, a in enumerate(normal)}
    pairs = list(combinations_with_replacement(range(n), 2))
    arr = np.zeros((len(pairs) * len(normal), n * len(tangent) + r * len(normal)), dtype=np.int64)
    coefficients = [{a: coefficient(b, a) for a in indices(n, order + 2) if sum(a) >= 2}
                    for b in range(r)]
    for e, (i, j) in enumerate(pairs):
        for z, alpha in enumerate(normal):
            row = arr[e * len(normal) + z]
            for component, direction in ((i, j), (j, i)):
                beta = list(alpha)
                beta[direction] += 1
                row[component * len(tangent) + tangent_id[tuple(beta)]] += beta[direction]
            for h in product(*(range(a + 1) for a in alpha)):
                beta = [a - b for a, b in zip(alpha, h)]
                beta[i] += 1
                factor = beta[i]
                beta[j] += 1
                factor *= beta[j]
                for b in range(r):
                    col = n * len(tangent) + b * len(normal) + normal_id[h]
                    row[col] = -2 * factor * coefficients[b][tuple(beta)] % PRIME
    return arr


def rank(arr):
    height, width = arr.shape
    pivot = 0
    for col in range(width):
        nonzero = np.flatnonzero(arr[pivot:, col])
        if not len(nonzero):
            continue
        pos = pivot + nonzero[0]
        arr[[pivot, pos]] = arr[[pos, pivot]]
        row = arr[pivot, col:]
        row[:] = row * pow(int(row[0]), -1, PRIME) % PRIME
        for start in range(pivot + 1, height, 64):
            block = arr[start:start + 64, col:]
            block[:] = (block - block[:, 0, None] * row) % PRIME
        pivot += 1
        if pivot == height:
            break
    return pivot


if __name__ == "__main__":
    for n, r, order in [(4, 3, 3), (4, 4, 6), (5, 4, 2), (5, 5, 3), (5, 6, 4),
                        (6, 6, 2), (6, 8, 3), (6, 9, 4), (7, 8, 2), (7, 11, 3), (8, 11, 2)]:
        arr = matrix(n, r, order)
        result = rank(arr)
        print(n, r, order, arr.shape, result, flush=True)
        assert result == arr.shape[0]
