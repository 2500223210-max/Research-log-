"""Check one nonsingular quadratic relation in a generic-size system of quadrics.

Run with OPENBLAS_NUM_THREADS=2 python finite_gauss_full_relation.py 9 10 11.
All published witness coefficients are the PCG64 integers from seed 271828+n.
"""
from itertools import combinations_with_replacement
from math import comb
import sys

import numpy as np

from quinary_deformation_rank import P, rank


def verify(n):
    monomials = list(combinations_with_replacement(range(n), 2))
    quartics = list(combinations_with_replacement(range(n), 4))
    quartic_index = {monomial: index for index, monomial in enumerate(quartics)}
    count = next(m for m in range(len(monomials) + 1)
                 if comb(m + 1, 2) > len(quartics))
    rng = np.random.Generator(np.random.PCG64(271828 + n))
    quadrics = rng.integers(0, P, (count, len(monomials)), dtype=np.int32)
    assert rank(quadrics.astype(np.float32)) == count
    left, right = np.triu_indices(count)
    products = np.zeros((len(quartics), len(left)), np.int32)
    for a, first in enumerate(monomials):
        for b, second in enumerate(monomials):
            row = quartic_index[tuple(sorted(first + second))]
            products[row] += quadrics[left, a] * quadrics[right, b]
    products %= P
    kernel = rank(products.astype(np.float32), basis=True).astype(np.int32)
    assert kernel.shape[1] == len(left) - len(quartics)
    # Check the displayed candidate in the original multiplication matrix.
    for trial in range(32):
        coefficients = rng.integers(0, P, kernel.shape[1], dtype=np.int32)
        vector = kernel @ coefficients % P
        assert not np.any(products @ vector % P)
        symmetric = np.zeros((count, count), np.int32)
        symmetric[left, right] = vector
        symmetric = (symmetric + symmetric.T) % P
        if rank(symmetric.astype(np.float32)) == count:
            print(n, len(monomials) - count, count, len(quartics),
                  kernel.shape[1], trial, count, flush=True)
            return
    raise ValueError(f'No invertible relation in the tried pencils for n={n}')


if __name__ == '__main__':
    for dimension in map(int, sys.argv[1:]):
        verify(dimension)
