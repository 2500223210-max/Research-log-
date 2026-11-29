"""Rank witnesses for recovering higher jets of arbitrary ternary partners."""
import numpy as np
from ternary_generator_rank import PAIRS, metric_jacobian, monomials, rank, right_kernel


def marked_test(normals, metric_order, t):
    raw_metric = monomials(metric_order)
    index = {a: i for i, a in enumerate(raw_metric)}
    scalar_inputs = monomials(t+2, homogeneous=True)
    multipliers = monomials(metric_order-t, homogeneous=True)
    nrows = len(normals)
    tests = np.zeros((nrows*len(multipliers), len(scalar_inputs)), dtype=np.int64)
    for j, alpha in enumerate(scalar_inputs):
        for i, beta in enumerate(multipliers):
            for h, (s, v) in enumerate(PAIRS):
                factor = alpha[s]*(alpha[v] - int(s == v))
                if not factor:
                    continue
                powers = [a+b for a, b in zip(alpha, beta)]
                powers[s] -= 1
                powers[v] -= 1
                column = h*len(raw_metric) + index[tuple(powers)]
                tests[nrows*i:nrows*(i+1), j] += factor*normals[:, column]
    return tests


if __name__ == '__main__':
    k = 7
    rows = right_kernel(metric_jacobian(k).T)
    assert len(rows) == 6
    expected = [4, 10, 15, 21, 22, 18, 0, 0]
    for t, value in enumerate(expected):
        matrix = marked_test(rows, k, t)
        observed = rank(matrix)
        print(t, matrix.shape, observed, flush=True)
        assert observed == value
