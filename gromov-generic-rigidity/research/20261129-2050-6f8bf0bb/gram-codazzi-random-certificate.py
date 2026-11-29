"""Generate the modular matrix used in gram-first-codazzi-eight-nine.md."""
import argparse
import itertools
from pathlib import Path

import numpy as np

PRIME = 101


def null_basis(matrix):
    matrix = matrix.copy() % PRIME
    rows, cols = matrix.shape
    pivots = []
    for j in range(cols):
        i = len(pivots)
        candidates = np.flatnonzero(matrix[i:, j])
        if not len(candidates):
            continue
        k = i + candidates[0]
        matrix[[i, k]] = matrix[[k, i]]
        matrix[i] = matrix[i] * pow(int(matrix[i, j]), -1, PRIME) % PRIME
        others = np.flatnonzero(matrix[:, j])
        others = others[others != i]
        matrix[others] = (matrix[others] - matrix[others, j, None] * matrix[i]) % PRIME
        pivots.append(j)
        if len(pivots) == rows:
            break
    # Match the pivot-free coordinate order used to freeze the witnesses.
    free = list(set(range(cols)) - set(pivots))
    result = np.zeros((cols, len(free)), dtype=int)
    result[free] = np.eye(len(free), dtype=int)
    result[pivots] = -matrix[:len(pivots), free]
    return result % PRIME


def generate(n, filename):
    rng = np.random.default_rng(5531)
    pairs = list(itertools.combinations_with_replacement(range(n), 2))
    triples = list(itertools.combinations_with_replacement(range(n), 3))
    index = {triple: i for i, triple in enumerate(triples)}
    annihilator = rng.integers(0, PRIME, (n + 1, len(pairs)))
    forms = null_basis(annihilator)
    r = forms.shape[1]
    h = np.zeros((n, n, r), dtype=int)
    for (i, j), row in zip(pairs, forms):
        h[i, j] = h[j, i] = row
    cubic_constraints = np.zeros((n + 1, n, len(triples)), dtype=int)
    for a, (i, j) in enumerate(pairs):
        for w in range(n):
            cubic_constraints[:, w, index[tuple(sorted((i, j, w)))]] += annihilator[:, a]
    cubics = null_basis(cubic_constraints.reshape(n * (n + 1), -1))
    z = np.zeros((n, n, n, cubics.shape[1]), dtype=int)
    c = np.zeros((n, n, n, r), dtype=int)
    for triple, row in zip(triples, cubics):
        value = rng.integers(0, PRIME, r)
        for order in itertools.permutations(triple):
            z[order] = row
            c[order] = value
    wedge_pairs = list(itertools.combinations(range(n), 2))
    slots = list(itertools.combinations_with_replacement(wedge_pairs, 2))
    nuisance_count = r * cubics.shape[1]
    triangle = np.triu_indices(r)
    def gram_columns(matrix):
        return (matrix + matrix.T)[triangle]
    def derivative(i, j, k, l, w, value):
        return (np.outer(h[i,k], value[j,l,w]) + np.outer(h[j,l], value[i,k,w])
                - np.outer(h[i,l], value[j,k,w]) - np.outer(h[j,k], value[i,l,w]))
    cols = nuisance_count + r * (r + 1) // 2
    print('rows cols nuisance:', len(slots) * (n + 1), cols, nuisance_count)
    with open(filename, 'wb') as out:
        for (i,j),(k,l) in slots:
            gram = gram_columns(np.outer(h[i,k],h[j,l]) - np.outer(h[i,l],h[j,k]))
            (np.r_[np.zeros(nuisance_count,dtype=int),gram] % PRIME).astype('<i2').tofile(out)
        for w in range(n):
            for (i,j),(k,l) in slots:
                values = np.r_[derivative(i,j,k,l,w,z).ravel(),gram_columns(derivative(i,j,k,l,w,c))]
                (values % PRIME).astype('<i2').tofile(out)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('dimension', type=int)
    parser.add_argument('matrix', type=Path)
    args = parser.parse_args()
    generate(args.dimension, args.matrix)
