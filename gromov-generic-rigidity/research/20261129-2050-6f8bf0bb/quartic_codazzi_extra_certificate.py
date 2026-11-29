"""Emit degree-four monomial coefficients for the eliminated Codazzi test."""
import argparse
from itertools import combinations, combinations_with_replacement

import numpy as np


def generate(dimension, extra, filename):
    n = dimension
    generator_count = n + extra
    prime = 101
    rng = np.random.default_rng(83411)
    monomials = [list(combinations_with_replacement(range(n), d)) for d in range(5)]
    indices = [{monomial: i for i, monomial in enumerate(basis)} for basis in monomials]

    def products(first_degree, second_degree):
        index = indices[first_degree + second_degree]
        return np.array([
            [index[tuple(sorted(a + b))] for b in monomials[second_degree]]
            for a in monomials[first_degree]
        ], dtype=np.int32)

    pairs, triples, quartics = map(len, monomials[2:])
    degree12 = products(1, 2)
    degree13 = products(1, 3)
    degree22 = products(2, 2)
    quadrics = rng.integers(0, prime, (generator_count, pairs))
    lifted_cubics = rng.integers(0, prime, (triples, pairs))
    contractions = np.stack(
        [quadrics @ lifted_cubics[degree12[e]] % prime for e in range(n)], axis=1
    )
    # Gradients of the quadratic polynomials (two times the tensor entries).
    polar = np.zeros((generator_count, n, n), dtype=int)
    for t, (a, b) in enumerate(monomials[2]):
        polar[:, a, b] = polar[:, b, a] = quadrics[:, t] * (1 + (a == b))

    with open(filename, 'wb') as output:
        def write_multiple(indices_for_multiple, coefficients):
            row = np.zeros(quartics, dtype='<i2')
            row[indices_for_multiple] = coefficients
            row.tofile(output)

        for quadric in quadrics:
            for k in range(pairs):
                write_multiple(degree22[k], quadric)
        for i, j in combinations(range(generator_count), 2):
            coefficient = (polar[j] @ contractions[i] - polar[i] @ contractions[j]) % prime
            # Collect equal cubic monomials; the small integer totals are exact in double.
            cubic = np.bincount(degree12.ravel(), weights=coefficient.ravel(),
                                minlength=triples).astype(int) % prime
            for a in range(n):
                write_multiple(degree13[a], cubic)

    row_count = generator_count * pairs + n * generator_count * (generator_count - 1) // 2
    print(row_count, quartics)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('dimension', type=int)
    parser.add_argument('extra', type=int)
    parser.add_argument('filename')
    args = parser.parse_args()
    generate(args.dimension, args.extra, args.filename)
