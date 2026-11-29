"""Exact graded multiplication and a nonsingular relation at the strict Gauss bound."""
from itertools import combinations_with_replacement
from math import comb
import sys

import numpy as np

from quinary_deformation_rank import P, rank


def slots(n, m, blocks, bound, rng):
    capacity = np.array([len(part) for part in blocks])
    best = None
    # An approximately uniform fraction in each quadratic weight balances products.
    target = m * capacity / capacity.sum()
    lower = np.floor(target).astype(int)
    for _ in range(200):
        dims = lower.copy()
        need = m - sum(dims)
        if need:
            probabilities = target - lower
            dims[rng.choice(n, need, replace=False, p=probabilities / probabilities.sum())] += 1
        weights = np.repeat(np.arange(n), dims)
        left, right = np.triu_indices(m)
        counts = np.bincount((weights[left] + weights[right]) % n, minlength=n)
        score = int(min(counts - bound))
        if best is None or score > best[0]:
            best = (score, dims)
        if score >= 1:
            break
    return best


def try_dimension(n, order, trial):
    quartics = list(combinations_with_replacement(range(n), 4))
    quadrics = list(combinations_with_replacement(range(n), 2))
    m = next(k for k in range(len(quadrics) + 1) if comb(k + 1, 2) > len(quartics))
    rng = np.random.Generator(np.random.PCG64(730001 * n + 101 * order + trial))
    weights = np.arange(n) % order
    blocks = [[pair for pair in quadrics if sum(weights[list(pair)]) % order == w]
              for w in range(order)]
    targets = [[] for _ in range(order)]
    for monomial in quartics:
        targets[sum(weights[list(monomial)]) % order].append(monomial)
    score, dims = slots(order, m, blocks, np.array(list(map(len, targets))), rng)
    if score < 0:
        return None
    bases = [rng.integers(0, P, (size, len(part)), dtype=np.int32)
             for size, part in zip(dims, blocks)]
    if any(rank(matrix.astype(np.float32)) != size for size, matrix in zip(dims, bases)):
        return None
    offsets = np.r_[0, np.cumsum(dims)]
    relation = np.zeros((m, m), np.int32)
    for weight, monomials in enumerate(targets):
        row_index = {monomial: i for i, monomial in enumerate(monomials)}
        rows = []
        columns = []
        for a in range(order):
            b = (weight - a) % order
            if a > b:
                continue
            if a == b:
                left, right = np.triu_indices(dims[a])
            else:
                left, right = np.indices((dims[a], dims[b])).reshape(2, -1)
            matrix = np.zeros((len(monomials), len(left)), np.int32)
            for i, first in enumerate(blocks[a]):
                for j, second in enumerate(blocks[b]):
                    row = row_index[tuple(sorted(first + second))]
                    matrix[row] += bases[a][left, i] * bases[b][right, j]
            rows.append(matrix % P)
            columns.extend(zip(left + offsets[a], right + offsets[b]))
        matrix = np.hstack(rows)
        kernel = rank(matrix.astype(np.float32), basis=True).astype(np.int32)
        if kernel.shape[1] != len(columns) - len(monomials):
            return None
        # Accumulate a single relation whose double is tested nonsingular globally.
        coefficients = rng.integers(0, P, kernel.shape[1], dtype=np.int32)
        vector = kernel @ coefficients % P
        assert not np.any(matrix.astype(np.int64) @ vector % P)
        for (i, j), value in zip(columns, vector):
            relation[i, j] += value
            relation[j, i] += value
    if rank((relation % P).astype(np.float32)) != m:
        return None
    return (n, len(quadrics) - m, len(quartics), m, comb(m + 1, 2) - len(quartics),
            order, trial, list(map(int, dims)))


if __name__ == '__main__':
    if sys.argv[1:2] == ['--witness']:
        n, order, trial = map(int, sys.argv[2:])
        result = try_dimension(n, order, trial)
        if result is None:
            raise SystemExit('This seed does not certify the two required ranks')
        print(*result)
        raise SystemExit(0)
    for n in map(int, sys.argv[1:]):
        orders = [n] + [d for d in [11, 7, 5, 3, 2, 1] if d < n]
        found = False
        for degree in orders:
            for trial in range(3):
                answer = try_dimension(n, degree, trial)
                if answer is not None:
                    print(*answer, flush=True)
                    found = True
                    break
            if found:
                break
        if not found:
            print('unresolved', n, flush=True)
