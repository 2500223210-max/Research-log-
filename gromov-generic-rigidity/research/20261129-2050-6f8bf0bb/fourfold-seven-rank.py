"""Raw integer cubic model: metric jets of maps R^4 -> R^7, modulo 1009."""

from itertools import combinations_with_replacement
import numpy as np

P = 1009
DIM = 4
TARGET = 7
PAIRS = list(combinations_with_replacement(range(DIM), 2))


def terms(order):
    return [tuple(indices.count(i) for i in range(DIM))
            for degree in range(order+1)
            for indices in combinations_with_replacement(range(DIM), degree)]


def eliminate(matrix, kernel=False):
    matrix = matrix.copy() % P
    pivots = []
    for col in range(matrix.shape[1]):
        row = len(pivots)
        hits = np.flatnonzero(matrix[row:, col])
        if not len(hits):
            continue
        hit = row + hits[0]
        matrix[[row, hit]] = matrix[[hit, row]]
        matrix[row, col:] = matrix[row, col:] * pow(int(matrix[row, col]), -1, P) % P
        matrix[row+1:, col:] = (
            matrix[row+1:, col:] - matrix[row+1:, col, None]*matrix[row, col:]) % P
        pivots.append(col)
        if len(pivots) == len(matrix):
            break
    if not kernel:
        return len(pivots)
    free = [j for j in range(matrix.shape[1]) if j not in pivots]
    vectors = np.zeros((matrix.shape[1], len(free)), dtype=np.int64)
    vectors[free] = np.eye(len(free), dtype=np.int64)
    for i, j in reversed(list(enumerate(pivots))):
        vectors[j] = (-matrix[i, j+1:].astype(np.int64) @ vectors[j+1:]) % P
    return len(pivots), vectors


def raw_jacobian(order):
    inputs, outputs = terms(order+1), terms(order)
    index = {a: j for j, a in enumerate(outputs)}
    matrix = np.zeros((len(PAIRS)*len(outputs), TARGET*len(inputs)), dtype=np.int32)
    seed = 23
    for component in range(TARGET):
        for u in terms(3):
            if not sum(u):
                continue
            seed = 48271*seed % 2147483647
            if component < DIM:
                coefficient = int(sum(u) == 1 and u[component] == 1)
            else:
                coefficient = seed % 13 - 6 if sum(u) >= 2 else 0
            if not coefficient:
                continue
            for j, v in enumerate(inputs):
                if sum(u)+sum(v) > order+2:
                    continue
                for h, (i, k) in enumerate(PAIRS):
                    weight = coefficient * (u[i]*v[k] + u[k]*v[i])
                    if weight:
                        exponent = list(map(sum, zip(u, v)))
                        exponent[i] -= 1
                        exponent[k] -= 1
                        matrix[h*len(outputs)+index[tuple(exponent)],
                               component*len(inputs)+j] += weight
    return inputs, outputs, matrix


if __name__ == '__main__':
    inputs, outputs, matrix = raw_jacobian(3)
    high = [i for i in range(matrix.shape[1]) if sum(inputs[i % len(inputs)]) > 2]
    result = matrix.shape, eliminate(matrix), eliminate(matrix[:, high])
    print('order three: shape, rank, high rank', result)
    assert result == ((350, 490), 350, 280)

    inputs, outputs, matrix = raw_jacobian(4)
    rank, left = eliminate(matrix.T, kernel=True)
    dual = left.T.reshape(-1, len(PAIRS), len(outputs))
    top = [i for i, e in enumerate(outputs) if sum(e) == 4]
    top_rows = dual[:, :, top].transpose(0, 2, 1).reshape(-1, len(PAIRS))
    result = matrix.shape, rank, len(left.T), eliminate(top_rows)
    print('order four: shape, rank, left nullity, top constant-slot rank', result)
    assert result == ((700, 882), 686, 14, 7)
