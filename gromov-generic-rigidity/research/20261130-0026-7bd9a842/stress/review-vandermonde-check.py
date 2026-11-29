"""Independent small-field certificates for the n=4, e=2,3 witnesses."""
from itertools import combinations_with_replacement, product
import numpy as np

prime = 1009


def reduce_matrix(matrix):
    result = np.asarray(matrix, dtype=np.int64).copy() % prime
    pivots = []
    for col in range(result.shape[1]):
        index = len(pivots)
        if index == result.shape[0]:
            break
        choices = np.flatnonzero(result[index:, col])
        if not len(choices):
            continue
        pivot = index + choices[0]
        result[[index, pivot]] = result[[pivot, index]]
        result[index] *= pow(int(result[index, col]), -1, prime)
        result[index] %= prime
        factors = result[:, col].copy()
        factors[index] = 0
        result = (result - factors[:, None] * result[index]) % prime
        pivots.append(col)
    return result, pivots


def null_rows(matrix):
    reduced, pivots = reduce_matrix(matrix)
    columns = reduced.shape[1]
    rows = []
    for free in sorted(set(range(columns)) - set(pivots)):
        row = np.zeros(columns, dtype=np.int64)
        row[free] = 1
        row[pivots] = -reduced[:len(pivots), free] % prime
        rows.append(row)
    return np.asarray(rows)


def monomials(n, d):
    return [values for values in product(range(d + 1), repeat=n) if sum(values) == d]


def verify(e):
    n, length, d = 4, 6, 3
    pairs = list(combinations_with_replacement(range(n), 2))
    times = np.arange(1, length + 1)
    vandermonde = np.column_stack([times**j for j in range(e)]) % prime
    shape_coefficients = null_rows(vandermonde.T)
    rank = lambda matrix: len(reduce_matrix(matrix)[1])
    comparison_count = length // e - 1
    weights = []
    for value in times.tolist():
        product_difference = 1
        for other in times.tolist():
            if value != other:
                product_difference *= value - other
        weights.append(pow(product_difference % prime, -1, prime))
    columns = []
    for index in range(comparison_count):
        diagonal = np.asarray(weights) * times**(index * e) % prime
        transformed = diagonal[:, None] * vandermonde % prime
        assert not np.any(vandermonde.T @ transformed % prime)
        columns.append(transformed)
    combined_rank = rank(np.hstack(columns))
    assert combined_rank == comparison_count * e

    # Fixed general covectors, identical for both coranks.
    rng = np.random.default_rng(1129)
    forms = rng.integers(-9, 10, size=(length, n))
    squares = np.array([[row[i] * row[j] for i, j in pairs] for row in forms])
    restricted_cols = [index for index, (i, j) in enumerate(pairs) if j < n - 1]
    assert rank(squares[:, restricted_cols]) == length
    contraction_weights = np.array([1 if i == j else 2 for i, j in pairs])
    normal_rows = shape_coefficients @ squares % prime
    stress_rows = null_rows(normal_rows * contraction_weights)
    matrices = np.zeros((len(stress_rows), n, n), dtype=np.int64)
    for index, (i, j) in enumerate(pairs):
        matrices[:, i, j] = stress_rows[:, index]
        matrices[:, j, i] = stress_rows[:, index]

    inputs, outputs = monomials(n, d), monomials(n, d + 1)
    output_index = {value: index for index, value in enumerate(outputs)}
    symbol = np.zeros((n * len(outputs), len(matrices) * len(inputs)), dtype=np.int64)
    for element, basis in enumerate(matrices):
        for col, exponent in enumerate(inputs):
            for j in range(n):
                shifted = list(exponent)
                shifted[j] += 1
                row = output_index[tuple(shifted)] * n
                symbol[row:row + n, element * len(inputs) + col] += basis[:, j]
    symbol_rank = rank(symbol)
    assert symbol_rank == symbol.shape[1]
    return symbol.shape, symbol_rank, combined_rank


if __name__ == "__main__":
    for corank in (2, 3):
        print(corank, verify(corank))
