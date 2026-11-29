"""Generate quartic double Poisson brackets from cubic and quartic graph jets."""
import argparse
from itertools import combinations, combinations_with_replacement

import numpy as np


def generate(n, filename, row_limit):
    prime = 101
    m = n + 1
    rng = np.random.default_rng(83411)
    monomials = [list(combinations_with_replacement(range(n), d)) for d in range(5)]
    indices = [{x: i for i, x in enumerate(basis)} for basis in monomials]

    def product(first, second):
        return np.array([[indices[first + second][tuple(sorted(a + b))]
                          for b in monomials[second]] for a in monomials[first]], dtype=int)

    pairs, triples, quartics = map(len, monomials[2:])
    x12, x13, x22 = product(1, 2), product(1, 3), product(2, 2)
    annihilator = rng.integers(0, prime, (m, pairs))
    cubic_jet = rng.integers(0, prime, (triples, pairs))
    quartic_jet = rng.integers(0, prime, (quartics, pairs))
    first = np.stack([-annihilator @ cubic_jet[x12[e]] % prime for e in range(n)], axis=1)
    second = np.empty((m, n, n, pairs), dtype=np.int32)
    for j in range(n):
        for k in range(j + 1):
            pair = indices[2][k, j]
            result = (-annihilator @ quartic_jet[x22[pair]]
                      - first[:, j] @ cubic_jet[x12[k]] - first[:, k] @ cubic_jet[x12[j]]) % prime
            second[:, j, k] = second[:, k, j] = result

    def polar(quad):
        out = np.zeros(quad.shape[:-1] + (n, n), dtype=int)
        for t, (a, b) in enumerate(monomials[2]):
            out[..., a, b] = out[..., b, a] = quad[..., t] * (1 + int(a == b))
        return out

    def collect(coefficients, product_index, size):
        return np.bincount(product_index.ravel(), weights=coefficients.ravel(),
                           minlength=size).astype(int) % prime

    grad = polar(annihilator)
    grad_first = polar(first)
    powers = np.array([[1 + int(a == b) + int(a == c) for b, c in monomials[2]]
                       for a in range(n)], dtype=int)
    count = 0
    with open(filename, 'wb') as out:
        # Each inner cubic and its base derivative are shared by all outside brackets.
        values = {}
        for a in range(m):
            for j, k in combinations(range(m), 2):
                if (j, k) not in values:
                    cubic = collect(grad[j] @ first[k] - grad[k] @ first[j], x12, triples)
                    base = np.array([collect(grad_first[j, e] @ first[k] + grad[j] @ second[k, e]
                                            - grad_first[k, e] @ first[j] - grad[k] @ second[j, e],
                                             x12, triples) for e in range(n)])
                    values[j, k] = (base, powers * cubic[x12])
                base, fiber = values[j, k]
                row = (collect(grad[a] @ base, x13, quartics)
                       - collect(fiber.T @ first[a], x22, quartics)) % prime
                row.astype('<i2').tofile(out)
                count += 1
                if count == row_limit:
                    return


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('dimension', type=int)
    parser.add_argument('output')
    parser.add_argument('row_count', type=int)
    args = parser.parse_args()
    generate(args.dimension, args.output, args.row_count)
