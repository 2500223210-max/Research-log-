from sympy import Matrix, Poly, diff, factor, symbols

variables = symbols("X Y Z")
X, Y, Z = variables
evaluation = Matrix([[X, 0, Y, 0], [0, Y, X, Z], [-Z, -Z, 0, Y]])
cofactors = [
    factor((-1) ** i * evaluation[:, [j for j in range(4) if j != i]].det())
    for i in range(4)
]
assert evaluation * Matrix(cofactors) == Matrix.zeros(3, 1) or all(
    entry.expand() == 0 for entry in evaluation * Matrix(cofactors)
)
multiplier = X**2 + Y**2 + Z**2
columns = [Poly(diff(multiplier * c, v), *variables) for c in cofactors for v in variables]
rows = [
    (0, 0, 4), (0, 1, 3), (0, 2, 2), (0, 3, 1),
    (0, 4, 0), (1, 0, 3), (1, 1, 2), (1, 2, 1),
    (1, 3, 0), (2, 0, 2), (2, 1, 1), (3, 1, 0),
]
determinant = Matrix([[p.coeff_monomial(row) for p in columns] for row in rows]).det()
assert determinant == -28672
print(cofactors, determinant)
