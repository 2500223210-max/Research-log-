"""Full and projected kernels of sparse scalar leaf systems, modulo 1009."""

import itertools
import math

import numpy as np

P = 1009


def monomials(n, order):
    return [tuple(indices.count(i) for i in range(n))
            for degree in range(order+1)
            for indices in itertools.combinations_with_replacement(range(n), degree)]


def rank(matrix):
    matrix = matrix.copy() % P
    row = 0
    for col in range(matrix.shape[1]):
        hits = np.flatnonzero(matrix[row:, col])
        if not len(hits):
            continue
        pivot = row + hits[0]
        matrix[[row, pivot]] = matrix[[pivot, row]]
        normalized = matrix[row, col:] * pow(int(matrix[row, col]), -1, P) % P
        matrix[row+1:, col:] = (
            matrix[row+1:, col:] - matrix[row+1:, col, None] * normalized) % P
        row += 1
        if row == len(matrix):
            break
    return row


def model(n, edges, terms):
    q = n + len(edges)
    lookup = {a: j for j, a in enumerate(terms)}
    coeff = np.zeros((q, len(terms)), dtype=np.int64)
    seed = 93
    for b in range(q):
        for j, a in enumerate(terms):
            if sum(a) >= 2:
                seed = seed * 48271 % 2147483647
                coeff[b, j] = seed % 17 - 8
    for i in range(n):
        coeff[i, lookup[tuple(int(i == j) for j in range(n))]] = 1
    for b in range(n, q):
        for edge_index, edge in enumerate(edges):
            a = tuple(edge.count(i) for i in range(n))
            coeff[b, lookup[a]] = int(edge_index == b-n)
        for i in range(n):
            coeff[b, lookup[tuple(2*int(i == j) for j in range(n))]] = 0
    return coeff


def kernel_dimensions(n, edges, order):
    q = n + len(edges)
    terms = monomials(n, order)
    tests = monomials(n, order-2)
    col = {a: i for i, a in enumerate(terms)}
    test = {a: i for i, a in enumerate(tests)}
    f = model(n, edges, terms)
    frame = [(i,) for i in range(n)] + list(edges)
    pure = [(i, i) for i in range(n)]

    def derivative(indices, exponent):
        total = tuple(x + indices.count(i) for i, x in enumerate(exponent))
        weight = math.prod(math.factorial(v)//math.factorial(u)
                           for u, v in zip(exponent, total))
        return col[total], weight

    # B(x) contains the first and selected mixed derivative rows of f.
    # D(x) contains its pure second derivative rows. Compute T(x)B(x)=D(x).
    frame_series = np.zeros((len(tests), q, q), dtype=np.int64)
    pure_series = np.zeros((len(tests), n, q), dtype=np.int64)
    for a, k in test.items():
        for i, indices in enumerate(frame):
            j, weight = derivative(indices, a)
            frame_series[k, i] = weight * f[:, j] % P
        for i, indices in enumerate(pure):
            j, weight = derivative(indices, a)
            pure_series[k, i] = weight * f[:, j] % P
    inverse = frame_series[0].copy()
    inverse[n:, :n] *= -1  # B(0) has identity diagonal blocks and zero upper right.
    inverse %= P
    assert np.array_equal(frame_series[0] @ inverse % P, np.eye(q))

    coefficients = np.zeros_like(pure_series)
    for a, k in test.items():
        remaining = pure_series[k].copy()
        for b in itertools.product(*(range(x+1) for x in a)):
            if b == a:
                continue
            c = tuple(x-y for x, y in zip(a, b))
            remaining -= coefficients[test[b]] @ frame_series[test[c]]
        coefficients[k] = (remaining % P) @ inverse % P

    matrix = np.zeros((len(tests)*n, len(terms)), dtype=np.int64)
    for a, k in test.items():
        for i, indices in enumerate(pure):
            j, weight = derivative(indices, a)
            matrix[n*k+i, j] += weight
        for b in itertools.product(*(range(x+1) for x in a)):
            c = tuple(x-y for x, y in zip(a, b))
            for i, indices in enumerate(frame):
                j, weight = derivative(indices, c)
                matrix[n*k:n*k+n, j] -= coefficients[test[b], :, i] * weight
    full_rank = rank(matrix)
    high = [i for i, a in enumerate(terms) if sum(a) > 3]
    image_at_three = len(terms) - len(high) - full_rank + rank(matrix[:, high])
    return len(terms) - full_rank, image_at_three


def edge_graphs(n):
    all_edges = list(itertools.combinations(range(n), 2))
    representatives = set()
    for count in range(len(all_edges)+1):
        for edges in itertools.combinations(all_edges, count):
            canonical = min(tuple(sorted(tuple(sorted((p[i], p[j]))) for i, j in edges))
                            for p in itertools.permutations(range(n)))
            representatives.add(canonical)
    return sorted(representatives, key=lambda edges: (len(edges), edges))


if __name__ == '__main__':
    for n in (3, 4):
        for edges in edge_graphs(n):
            affine = n + len(edges) + 1
            if n == 3:
                expected = [(8, 8), (max(5, affine), max(5, affine)), (affine, affine)]
            else:
                expected = [(15, 15), (max(10, affine+1), max(9, affine)),
                            (max(6, affine), affine), (affine, affine)]
            measured = [kernel_dimensions(n, edges, order)
                        for order in range(3, 3+len(expected))]
            print(n, edges, measured, flush=True)
            assert measured == expected
