"""Check all source-block multidegrees of the cubic stress equation S(x)x=0."""
import itertools
import random

import numpy as np

PRIME = 101
PARTITIONS = ((5,), (4, 1), (3, 2), (3, 1, 1),
              (2, 2, 1), (2, 1, 1, 1), (1, 1, 1, 1, 1))


def monomials(dimensions, degrees):
    if min(degrees) < 0:
        return ()
    factors = [itertools.combinations_with_replacement(range(size), degree)
               for size, degree in zip(dimensions, degrees)]
    return itertools.product(*factors)


def blocks(dimensions, seed):
    rng = random.Random(seed)
    result = {}
    for i, left in enumerate(dimensions):
        for j in range(i, len(dimensions)):
            right = dimensions[j]
            if i == j:
                count = 2 if left == 2 else 3
            else:
                count = left * right // 2
            entries = [rng.randrange(PRIME) for _ in range(count * left * right)]
            matrices = np.array(entries, dtype=np.int64).reshape(count, left, right)
            if i == j:
                matrices = (matrices + matrices.transpose(0, 2, 1)) % PRIME
            result[i, j] = matrices
    return result


def multiply_word(word, block, coordinate):
    new_word = list(word)
    new_word[block] = tuple(sorted(word[block] + (coordinate,)))
    return tuple(new_word)


def matrix(dimensions, degrees, seed):
    rows = {}
    for output, size in enumerate(dimensions):
        remaining = list(degrees)
        remaining[output] -= 1
        for word in monomials(dimensions, remaining):
            for coordinate in range(size):
                rows[output, coordinate, word] = len(rows)

    columns = []
    for (i, j), matrices in blocks(dimensions, seed).items():
        remaining = list(degrees)
        remaining[i] -= 1
        remaining[j] -= 1
        for word in monomials(dimensions, remaining):
            columns.extend((i, j, word, form) for form in matrices)

    result = np.zeros((len(rows), len(columns)), dtype=np.int64)
    for col, (i, j, word, form) in enumerate(columns):
        for a in range(dimensions[i]):
            for b in range(dimensions[j]):
                ij = rows[i, a, multiply_word(word, j, b)]
                result[ij, col] += form[a, b]
                if i != j:
                    ji = rows[j, b, multiply_word(word, i, a)]
                    result[ji, col] += form[a, b]
    return result


def rank(matrix):
    result = matrix.copy() % PRIME
    pivot = 0
    for col in range(result.shape[1]):
        candidates = np.flatnonzero(result[pivot:, col])
        if not len(candidates):
            continue
        selected = pivot + candidates[0]
        result[[pivot, selected]] = result[[selected, pivot]]
        inverse = pow(int(result[pivot, col]), -1, PRIME)
        factors = result[pivot+1:, col:col+1] * inverse % PRIME
        result[pivot+1:, col:] = (result[pivot+1:, col:] - factors * result[pivot, col:]) % PRIME
        pivot += 1
        if pivot == len(result):
            break
    return pivot


if __name__ == '__main__':
    for partition in PARTITIONS:
        for special_degree in (None, *sorted(set(partition))):
            sizes = [2] * len(partition)
            if special_degree is not None:
                sizes[partition.index(special_degree)] = 3
            test = matrix(sizes, partition, 20261130)
            actual = rank(test)
            print(partition, special_degree, test.shape, actual)
            assert actual == test.shape[1]
