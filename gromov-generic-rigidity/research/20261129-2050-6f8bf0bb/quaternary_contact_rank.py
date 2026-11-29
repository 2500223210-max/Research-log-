"""Hessian test for the 41 principal conormals of metric order 14."""

import math

import numpy as np

from quaternary_rank import (
    P, equations, index, model, monomials, pair, polynomial_add,
    polynomial_determinant, rank,
)


def kernel_rows(matrix):
    """Forward elimination and back-substitution, with one row per free variable."""
    a = matrix.copy() % P
    pivots = []
    for j in range(a.shape[1]):
        r = len(pivots)
        candidates = np.flatnonzero(a[r:, j])
        if not len(candidates):
            continue
        h = r + candidates[0]
        a[[r, h]] = a[[h, r]]
        a[r, j:] = a[r, j:]*pow(int(a[r, j]), -1, P) % P
        a[r+1:, j:] = (a[r+1:, j:] - a[r+1:, j, None]*a[r, j:]) % P
        pivots.append(j)
        if len(pivots) == len(a):
            break
    free = [j for j in range(a.shape[1]) if j not in pivots]
    out = np.zeros((a.shape[1], len(free)), dtype=np.int32)
    out[free] = np.eye(len(free), dtype=np.int32)
    for row, j in reversed(list(enumerate(pivots))):
        # Use 64 bits for the accumulated inner products before modular reduction.
        out[j] = (-a[row, j+1:].astype(np.int64) @ out[j+1:].astype(np.int64)) % P
    return out.T


def highest_tensor_rows():
    residual = equations(14)
    coefficients = kernel_rows(residual)
    assert len(coefficients) == 41
    pencil_basis = model()[-2]
    unit = [tuple(int(k == i) for k in range(4)) for i in range(4)]
    columns = [[{unit[i]: int(pencil_basis[j, k, i]) for i in range(4)
                 if pencil_basis[j, k, i]} for j in range(5)] for k in range(4)]
    minors = [polynomial_determinant([[r[j] for j in range(5) if j != k]
                                      for r in columns]) for k in range(5)]
    highest = monomials(4, 14)
    high_index = index(4, 14)
    multipliers = monomials(4, 10)
    tensors = np.zeros((10, 41, len(highest)), dtype=np.int32)
    for h, (i, j) in enumerate(pair):
        generator = {}
        for k in range(5):
            generator = polynomial_add(generator, minors[k],
                                       (-1)**k*int(pencil_basis[k, i, j]))
        # The first d_10 parameters are the multiplier of the top cofactor.
        for v, scalar in generator.items():
            target = [high_index[tuple(x+y for x, y in zip(v, u))]
                      for u in multipliers]
            tensors[h][:, target] += int(scalar)*coefficients[:, :len(multipliers)]
    # Translate the adjoint-polynomial representation to ordinary Taylor duals.
    for col, u in enumerate(highest):
        scale = math.prod(math.factorial(x) for x in u) % P
        tensors[:, :, col] = (tensors[:, :, col] % P)*scale % P
    return tensors


def hessian_rank(tensors, t):
    unknowns = monomials(4, t+2)
    weights = monomials(4, 14-t)
    high_index = index(4, 14)
    blocks = []
    for mu in weights:
        block = np.zeros((41, len(unknowns)), dtype=np.int32)
        for col, gamma in enumerate(unknowns):
            for h, (i, j) in enumerate(pair):
                weight = gamma[i]*(gamma[j]-(i == j))*(1+(i != j))
                if weight:
                    u = [x+y for x, y in zip(mu, gamma)]
                    u[i] -= 1
                    u[j] -= 1
                    block[:, col] += weight*tensors[h, :, high_index[tuple(u)]]
        blocks.append(block % P)
        if len(blocks)*41 > 3*len(unknowns) and len(blocks) % 5 == 0:
            value = rank(np.vstack(blocks))
            if value == len(unknowns):
                return value   # A full-column minor already exists.
    return rank(np.vstack(blocks))


if __name__ == '__main__':
    top = highest_tensor_rows()
    expected = [20, 35, 56, 84, 120, 165]
    for t, want in enumerate(expected, start=1):
        value = hessian_rank(top, t)
        print('Hessian degree, rank, columns:', t, value, want, flush=True)
        assert value == want
