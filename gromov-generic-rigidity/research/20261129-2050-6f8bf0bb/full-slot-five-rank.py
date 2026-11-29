"""Raw five-dimensional scalar-row system including the all-ones direction."""
import importlib.util
from itertools import combinations, product
from math import factorial, prod
from pathlib import Path

import numpy as np

path = Path(__file__).with_name('sparse-scalar-rank.py')
spec = importlib.util.spec_from_file_location('sparse_scalar_rank', path)
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)


def raw_nullity(n, edges, order):
    q = n + len(edges)
    terms = base.monomials(n, order)
    tests = base.monomials(n, order-2)
    term_index = {a: j for j, a in enumerate(terms)}
    test_index = {a: j for j, a in enumerate(tests)}
    f = base.model(n, edges, terms)
    slots = [[(i,)] for i in range(n)] + [[edge] for edge in edges]
    slots += [[(i, i)] for i in range(n)]
    slots.append([edge for edge in combinations(range(n), 2) if edge not in edges])

    def differentiated(exponent, indices):
        powers = tuple(v + indices.count(i) for i, v in enumerate(exponent))
        factor = prod(factorial(v)//factorial(w) for v, w in zip(powers, exponent))
        return term_index[powers], factor

    # Unknowns are the scalar jet and all ambient coefficient-field jets up to L-2.
    # Rows are the Taylor coefficients of measured derivatives of u - a·(derivatives of f).
    naux = len(tests)
    matrix = np.zeros((len(slots)*naux, len(terms)+q*naux), dtype=np.int64)
    for slot_index, indices_list in enumerate(slots):
        for exponent, test_row in test_index.items():
            row = matrix[slot_index*naux + test_row]
            for indices in indices_list:
                col, weight = differentiated(exponent, indices)
                row[col] += weight
            for a in product(*(range(v+1) for v in exponent)):
                remaining = tuple(v-w for v, w in zip(exponent, a))
                offset = len(terms) + test_index[a]*q
                for indices in indices_list:
                    col, weight = differentiated(remaining, indices)
                    row[offset:offset+q] -= weight * f[:, col]
    # The selected frame is invertible, so no nonzero solution has u=0.
    return matrix.shape[1] - base.rank(matrix)


if __name__ == '__main__':
    total = 0
    for edges in base.edge_graphs(5):
        if len(edges) == 10:
            continue
        values = [raw_nullity(5, edges, order) for order in (3, 4)]
        assert values == [20, 6+len(edges)]
        print(edges, values, flush=True)
        total += 1
    assert total == 33
