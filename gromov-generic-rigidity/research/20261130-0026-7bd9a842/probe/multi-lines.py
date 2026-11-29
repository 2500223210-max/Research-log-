"""Exact small witnesses for the common line tests in dimensions three and four."""
from itertools import combinations_with_replacement
from pathlib import Path
import sys

import numpy as np
import sympy as sp

project = Path(__file__).resolve().parents[3]
prior = project / "research" / "20261129-2050-6f8bf0bb"
sys.path.insert(0, str(prior))
from ternary_generator_rank import PAIRS, metric_jacobian, monomials, rank


def ternary_rank():
    metric = metric_jacobian(6)
    terms = monomials(7)
    line = [[1, 1, -2], [1, -2, 1], [-2, 1, 1]]
    extra = np.zeros((2, metric.shape[1]), dtype=np.int64)
    for component in range(2):
        for i, j in PAIRS:
            powers = tuple(int(a == i) + int(a == j) for a in range(3))
            col = (3 + component) * len(terms) + terms.index(powers)
            extra[component, col] = 2 * line[i][j]
    return rank(np.vstack((metric, extra)))


def quaternary_minor():
    a, b, c, d = x = sp.symbols("a b c d")
    basis = [v**2 for v in x] + [a*b + c*d]
    complement = [a*c, a*d, b*c, b*d, a*b]
    line = sum(v**2 for v in x) - 2 * (a*b + c*d)
    products = [u*v for u, v in combinations_with_replacement(basis, 2)]
    forms = products + [line*v for v in complement]
    mons = [sp.prod(t) for t in combinations_with_replacement(x, 4)]
    mat = sp.Matrix([[sp.Poly(f, *x).coeff_monomial(m) for m in mons] for f in forms])
    pivots = mat.rref()[1]
    return len(pivots), mat[:, pivots].det()


if __name__ == "__main__":
    ternary = ternary_rank()
    quaternary = quaternary_minor()
    print("Ternary joint rank modulo 1009:", ternary)
    print("Quaternary rank and integral pivot determinant:", quaternary)
    assert ternary == 506
    assert quaternary == (20, 2)
