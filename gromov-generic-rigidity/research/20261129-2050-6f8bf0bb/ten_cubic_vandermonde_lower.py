"""Test the degree-three strain symbol at a Vandermonde graph in ten variables."""
from itertools import combinations_with_replacement
from pathlib import Path
import os
import sys

import numpy as np

sys.path.insert(0, str(os.environ.get('SIXFOLD_PATH', Path(__file__).resolve().parents[1] /
                                     '20261130-0026-7bd9a842' / 'sixfold')))
import field as ff


def null(matrix):
    pivots, free, coefficients = ff.kernel(matrix)
    basis = np.zeros((matrix.shape[1], len(free)), np.int32)
    basis[free, np.arange(len(free))] = 1
    basis[pivots] = coefficients
    assert not np.any(matrix.astype(np.int64) @ basis % ff.P)
    return basis


def verify(r, seed):
    n = 10
    section_size = 45
    excess = section_size - r
    points = np.array([[pow(i + 1, j, ff.P) for j in range(excess)]
                       for i in range(section_size)], np.int32)
    coefficients = null(points.T)
    rng = np.random.Generator(np.random.PCG64(seed))
    lines = rng.integers(0, ff.P, (section_size, n), dtype=np.int32)
    pairs = list(combinations_with_replacement(range(n), 2))
    squares = np.stack([lines[:, i] * lines[:, j] % ff.P for i, j in pairs])
    section = squares[[j < n - 1 for i, j in pairs]]
    assert len(ff.echelon(section.astype(np.float32))) == section_size
    span = squares @ coefficients % ff.P
    normal = null(span.T)
    cubics = ff.mono(3, n)
    quartics = ff.mono(4, n)
    where = {monomial: i for i, monomial in enumerate(quartics)}
    matrix = np.zeros((n * len(quartics), normal.shape[1] * len(cubics)), np.float32)
    for slot, (i, j) in enumerate(pairs):
        row = normal[slot] * (1 if i == j else pow(2, -1, ff.P)) % ff.P
        for a, b in ((i, j),) if i == j else ((i, j), (j, i)):
            for k, monomial in enumerate(cubics):
                raised = list(monomial)
                raised[b] += 1
                matrix[a * len(quartics) + where[tuple(raised)], k::len(cubics)] += row
    value = len(ff.echelon(matrix % ff.P))
    print(n, r, seed, matrix.shape, value, flush=True)
    assert value == matrix.shape[1]


if __name__ == '__main__':
    for r in map(int, sys.argv[1:]):
        verify(r, 91283)
