"""Exact ranks and pivot-minor determinants for the normal Gauss test (Python 3)."""
from itertools import combinations
from math import comb


def echelon(rows, prime):
    """Column pivots in left-to-right order and their signed minor if full row rank."""
    rows = [list(row) for row in rows]
    height, width = len(rows), len(rows[0])
    rank, determinant = 0, 1
    for j in range(width):
        pivot = next((i for i in range(rank, height) if rows[i][j] % prime), None)
        if pivot is None:
            continue
        if rank != pivot:
            rows[rank], rows[pivot] = rows[pivot], rows[rank]
            determinant = -determinant
        leading = rows[rank][j] % prime
        determinant = determinant * leading % prime
        inverse = pow(leading, -1, prime)
        # Every skipped column to the left has already vanished on the lower rows.
        top = rows[rank][j+1:]
        for i in range(rank+1, height):
            factor = rows[i][j] * inverse % prime
            if factor:
                rows[i][j] = 0
                rows[i][j+1:] = [(v-factor*w) % prime for v, w in zip(rows[i][j+1:], top)]
        rank += 1
        if rank == height:
            return rank, determinant
    return rank, None


def certificate(n, r, special=False):
    edges = list(combinations(range(n), 2))
    faces = list(combinations(range(n), 4))
    t = len(edges) - r
    coefficients = []
    state = 17
    for a in range(t):
        row = {}
        for edge in edges:
            state = (48271 * state) % 2147483647
            if special:
                i, j = edge
                row[edge] = 1 if a == 0 else int(j-i in (1, n-1)) + 29 * (edge == (0, 1))
            else:
                row[edge] = state % 1009
        coefficients.append(row)
    quadrics = [[row[edge] for edge in edges] for row in coefficients]
    products = []
    for face in faces:
        entries = []
        for row in coefficients:
            for edge in edges:
                complement = tuple(i for i in face if i not in edge)
                entries.append(row[complement] if len(complement) == 2 else 0)
        products.append(entries)
    qrank, qdet = echelon(quadrics, 1009)
    prank, pdet = echelon(products, 1009)
    assert qrank == t and prank == comb(n, 4)
    return t, qrank, qdet, prank, pdet


if __name__ == "__main__":
    for n, r in [(7, 19), (8, 25), (9, 32), (10, 40), (11, 48), (12, 58)]:
        curvature = n*n*(n*n-1)//12
        assert r*(r+1)//2 <= curvature < (r+1)*(r+2)//2
        print(n, r, *certificate(n, r))
    print("seven-cycle", *certificate(7, 19, special=True))
