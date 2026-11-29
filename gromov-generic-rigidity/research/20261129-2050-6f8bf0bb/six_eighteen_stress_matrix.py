"""Write the (6,18) obstruction matrix as native-order unsigned 16-bit rows."""
import argparse
from itertools import combinations
from math import prod
import random

import numpy as np

PRIME = 101
N = 6
DIRECTIONS = 9
ORDER = 10
SAMPLE_POINTS = 52
FREQUENCIES = 32


def homogeneous_indices(variables, degree):
    if variables == 1:
        yield (degree,)
        return
    for first in range(degree + 1):
        for tail in homogeneous_indices(variables - 1, degree - first):
            yield (first,) + tail


def root_coefficients(indices):
    result = [1]
    for index in sorted(indices):
        result = [(x - (index + 1) * y) % PRIME
                  for x, y in zip([0] + result, result + [0])]
    return np.array(result)


def write_matrix(path):
    rng = random.Random(61)
    direction_ids = range(DIRECTIONS)
    directions = np.array([[pow(i + 1, j, PRIME) for j in range(N)] for i in direction_ids])
    frequencies = np.array([[rng.randrange(PRIME) for _ in range(N)] for _ in range(FREQUENCIES)])
    raw = np.array([[[rng.randrange(PRIME) for _ in range(N)] for _ in range(N)]
                    for _ in range(FREQUENCIES)])
    normal_forms = (raw + raw.transpose(0, 2, 1)) % PRIME
    circuits = np.array(list(combinations(direction_ids, N + 1)))
    coefficients = np.array([[pow(prod(int(i - k) for k in c if i != k) % PRIME, -1, PRIME)
                              for i in c] for c in circuits])
    monomials = np.array([a for d in range(ORDER - N + 1) for a in homogeneous_indices(N, d)])
    columns = [(j, k) for j, c in enumerate(circuits) for k, a in enumerate(monomials)
               if not np.any(a[:c[-1] - c[0] - N])]
    circuit_ids, multiplier_ids = map(np.array, zip(*columns))
    flats = list(combinations(direction_ids, DIRECTIONS - N + 1))
    shape = (len(flats) * SAMPLE_POINTS, len(columns))
    assert shape == (6552, 3612)
    matrix = np.memmap(path, mode="w+", dtype=np.uint16, shape=shape)
    powers = np.array([[pow(x, j, PRIME) for j in range(ORDER - N + 1)] for x in range(PRIME)])
    shift_values = frequencies @ directions.T % PRIME

    for flat_index, subset in enumerate(flats):
        roots = root_coefficients(subset)
        basis = np.array([np.r_[roots, 0], np.r_[0, roots]])
        eta = root_coefficients(set(direction_ids) - set(subset))
        tau = np.array([[rng.randrange(PRIME), rng.randrange(PRIME)]
                        for _ in range(SAMPLE_POINTS)]) @ basis % PRIME
        normal_weights = tau @ (eta @ normal_forms).T % PRIME
        points = (tau[:, None, :] + frequencies[None, :, :]) % PRIME
        values = points @ directions.T % PRIME
        for start in range(0, SAMPLE_POINTS, 8):
            sample = points[start:start + 8]
            linear = values[start:start + 8]
            stress = np.zeros((len(sample), FREQUENCIES, len(circuits)), dtype=np.int64)
            for slot in range(N + 1):
                term = coefficients[:, slot] * (shift_values[:, circuits[:, slot]] ** 2 % PRIME) % PRIME
                for other in range(N + 1):
                    if other != slot:
                        term = term * linear[:, :, circuits[:, other]] % PRIME
                stress += term
            stress = stress % PRIME * normal_weights[start:start + len(sample), :, None] % PRIME
            products = np.ones((len(sample), FREQUENCIES, len(monomials)), dtype=np.int64)
            for i in range(N):
                products = products * powers[sample[:, :, i, None], monomials[:, i]] % PRIME
            tests = stress.transpose(0, 2, 1) @ products % PRIME
            row = flat_index * SAMPLE_POINTS + start
            matrix[row:row + len(sample)] = tests[:, circuit_ids, multiplier_ids]
    matrix.flush()
    print(shape)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("output")
    write_matrix(parser.parse_args().output)
