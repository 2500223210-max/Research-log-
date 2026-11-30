"""A symbolic check of the first planar metric relation and its scalar jet matrix."""
from itertools import combinations_with_replacement

from sympy import Matrix, Symbol, expand, zeros


def plane_relation(metric, c11, c12, c22, second_combination):
    adjugate = metric.adjugate()
    paired = c12.dot(adjugate * c12) - c11.dot(adjugate * c22)
    return metric.det() * second_combination - 2 * paired


def verify_universal_relation():
    # Taylor derivatives of both coordinate functions at one unrestricted point.
    jets = {}
    for degree in (1, 2, 3):
        for indices in combinations_with_replacement((0, 1), degree):
            suffix = "".join(str(i + 1) for i in indices)
            jets[indices] = Matrix([Symbol(f"a{suffix}"), Symbol(f"b{suffix}")])

    def derivative(*indices):
        return jets[tuple(sorted(indices))]

    def first_metric(i, j, k):
        return derivative(i, k).dot(derivative(j)) + derivative(i).dot(derivative(j, k))

    def second_metric(i, j, k, ell):
        return (
            derivative(i, k, ell).dot(derivative(j))
            + derivative(i, k).dot(derivative(j, ell))
            + derivative(i, ell).dot(derivative(j, k))
            + derivative(i).dot(derivative(j, k, ell))
        )

    def first_kind(i, j):
        return Matrix([
            (first_metric(j, k, i) + first_metric(i, k, j) - first_metric(i, j, k)) / 2
            for k in (0, 1)
        ])

    metric = Matrix(2, 2, lambda i, j: derivative(i).dot(derivative(j)))
    top = second_metric(1, 1, 0, 0) + second_metric(0, 0, 1, 1) - 2 * second_metric(0, 1, 0, 1)
    relation = plane_relation(metric, first_kind(0, 0), first_kind(0, 1), first_kind(1, 1), top)
    assert expand(relation) == 0
    print("unrestricted real planar mapping derivatives through order 3: 18")
    print("coefficients left in the universal pullback polynomial: 0")


def verify_ordinary_matrix():
    # f=(x+xy,y), at zero. The columns act on (u,ux,uy,uxx,uxy,uyy).
    residual = Matrix([[0, 0, 0, 1, 0, 0], [0, -1, 0, 0, 1, 0], [0, 0, 0, 0, 0, 1]])
    directions = [(0, 1), (1, 1), (1, 0)]
    evaluations = []
    for x, y in directions:
        variables = Matrix([Symbol(name) for name in ("h11", "h12", "h22")])
        # A highest-order metric variation delta m_ij = h_ij (xi.x)^2/2.
        top = x*x*variables[2] + y*y*variables[0] - 2*x*y*variables[1]
        variation = plane_relation(Matrix.eye(2), zeros(2, 1), zeros(2, 1), zeros(2, 1), top)
        evaluations.append([variation.diff(entry) for entry in variables])
    symbol_rows = Matrix(evaluations)
    ordinary_matrix = symbol_rows * residual
    affine_jets = Matrix([
        [1, 0, 0], [0, 1, 0], [0, 0, 1], [0, 0, 0], [0, 1, 0], [0, 0, 0]
    ])
    assert symbol_rows.det() == -2
    assert ordinary_matrix * affine_jets == zeros(3)
    assert ordinary_matrix.rank() == affine_jets.rank() == 3
    print("three evaluated symbol rows:", symbol_rows.tolist())
    print("ordinary scalar jet matrix:", ordinary_matrix.tolist())
    print("matrix rank 3, nullity 3; affine jets span the kernel")


if __name__ == "__main__":
    verify_universal_relation()
    verify_ordinary_matrix()
