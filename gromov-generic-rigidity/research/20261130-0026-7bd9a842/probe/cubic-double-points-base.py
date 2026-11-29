"""Two elementary finite starting cases for cubic first-jet interpolation."""
from itertools import combinations_with_replacement
from math import prod
from random import Random


def rank_mod_97(rows):
    width = len(rows[0])
    rank = 0
    for j in range(width):
        pivot = next((i for i in range(rank, len(rows)) if rows[i][j]), None)
        if pivot is None:
            continue
        rows[rank], rows[pivot] = rows[pivot], rows[rank]
        inv = pow(rows[rank][j], -1, 97)
        for i in range(rank + 1, len(rows)):
            scale = rows[i][j] * inv % 97
            if scale:
                for k in range(j, width):
                    rows[i][k] = (rows[i][k] - scale * rows[rank][k]) % 97
        rank += 1
        if rank == len(rows):
            break
    return rank


def cubic_jet_rows(n):
    generator = Random(91137)
    monomials = list(combinations_with_replacement(range(n), 3))
    rows = []
    for _ in range(2 * n - 2):
        point = [generator.randrange(1, 97) for _ in range(n)]
        for coordinate in range(n):
            row = []
            for monomial in monomials:
                variables = list(monomial)
                multiplicity = variables.count(coordinate)
                if multiplicity:
                    variables.remove(coordinate)
                row.append(multiplicity * prod(point[k] for k in variables) % 97)
            rows.append(row)
    return rows


if __name__ == "__main__":
    for dimension in (7, 8):
        matrix = cubic_jet_rows(dimension)
        rank = rank_mod_97(matrix)
        print(dimension, len(matrix), len(matrix[0]), rank)
        assert rank == len(matrix)
