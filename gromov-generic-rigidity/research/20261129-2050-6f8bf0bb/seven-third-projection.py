"""Fixed finite-field certificate: in n=7 the D=4 system recovers the cubic jet.

Take a graph whose normal Hessians span the annihilator of the quadrics
X_i^2 and L^2, L=sum_i X_i. On a normalized 4-jet (two-jet zero), its cubic
tensor annihilates J times all linear forms, by one prolonged scalar equation.
Modulo squares this leaves 35 squarefree triples and seven incidence rows
from X_i L^2 (the common factor 2 is harmless). Two prolongations additionally
give the commutator symbols of the eight differential operators, independently
of the unknown quartic tail: opposite compositions cancel the quartic term
identically. Entries are in symbols dual to ordinary derivatives.

Write B[b][k] for derivative k of symbol b modulo J. These classes can be
assigned freely: for each normal component, the map from its symmetric third
derivative to the 8 by 7 derivatives of contractions with J is onto, since
the dual multiplication J tensor S^1 -> S^3 is injective. Indeed repeated
index monomials from X_i^2 X_j are independent and the remaining seven rows
for X_i L^2 on squarefree triples are independent: equal triple sums zero
force all seven coefficients equal and then zero. This argument is valid over
the rationals and modulo 1009. A derivative of the annihilator frame can differ
by an element of J, which disappears in cubic symbols modulo J S^1.
Specifying arbitrary integer edge representatives B thus corresponds to actual
real graph third jets (solve the surjective rational map).
"""
from itertools import combinations

N = 7
MODULUS = 1009


def rows_for_certificate():
    triples = list(combinations(range(N), 3))
    slots = {triple: i for i, triple in enumerate(triples)}
    edges = list(combinations(range(N), 2))
    state = 17
    coefficients = {}
    for row in range(N + 1):
        for axis in range(N):
            for edge in edges:
                state = (1664525 * state + 1013904223) % (2**32)
                coefficients[row, axis, edge] = state % MODULUS

    rows = [[int(i in triple) for triple in triples] for i in range(N)]
    for i, j in combinations(range(N + 1), 2):
        row = [0] * len(triples)
        # Half the symbol of [L_i,L_j] is
        # sum_k (A_i X)_k B_jk minus the term with i,j interchanged.
        # For coordinate-square rows the only term is X_i B_ji;
        # for the all-ones square it is L sum_k B_jk.
        for a, b, sign in ((i, j, 1), (j, i, -1)):
            axes = range(N) if a == N else (a,)
            for axis in axes:
                for variable in axes:
                    for edge in edges:
                        if variable not in edge:
                            slot = slots[tuple(sorted((*edge, variable)))]
                            row[slot] += sign * coefficients[b, axis, edge]
        rows.append(row)
    return rows


def determinant(rows):
    dimension = len(rows)
    assert all(len(row) == dimension for row in rows)
    matrix = [[value % MODULUS for value in row] for row in rows]
    result = 1
    for column in range(dimension):
        pivot_row = next(
            (i for i in range(column, dimension) if matrix[i][column]), None
        )
        if pivot_row is None:
            return 0
        if pivot_row != column:
            matrix[column], matrix[pivot_row] = matrix[pivot_row], matrix[column]
            result = -result
        pivot = matrix[column][column]
        result = result * pivot % MODULUS
        inverse = pow(pivot, -1, MODULUS)
        for i in range(column + 1, dimension):
            multiplier = matrix[i][column] * inverse % MODULUS
            for j in range(column, dimension):
                matrix[i][j] = (matrix[i][j] - multiplier * matrix[column][j]) % MODULUS
    return result


if __name__ == "__main__":
    rows = rows_for_certificate()
    assert len(rows) == 35
    det = determinant(rows)
    assert det != 0
    print(f"35 x 35 cubic-projection determinant modulo {MODULUS}: {det}")
