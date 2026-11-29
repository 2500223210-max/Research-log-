"""Integer models with full quartic rank modulo 2. Pure Python, no libraries required."""
from itertools import combinations
from math import comb, isqrt


def binary_rank(rows):
    """Perform exact elimination, using the highest nonzero bit as leading column."""
    pivots = {}
    for row in rows:
        while row:
            lead = row.bit_length() - 1
            if lead not in pivots:
                pivots[lead] = row
                break
            row ^= pivots[lead]
    return len(pivots)


def check(n, seed=17):
    edges = list(combinations(range(n), 2))
    index = {edge: j for j, edge in enumerate(edges)}
    curvature = n*n*(n*n-1)//12
    r = min(len(edges)-1, (isqrt(1+8*curvature)-1)//2)
    t = len(edges)-r

    # coeffmask[e] has a bit at a*len(edges) precisely if Q_a contains edge e.
    coeffmask = [0]*len(edges)
    quadrics = []
    state = seed
    for a in range(t):
        quadric = 0
        for e in range(len(edges)):
            state = (48271*state) % 2147483647
            if state % 2:
                coeffmask[e] |= 1 << (a*len(edges))
                quadric |= 1 << e
        quadrics.append(quadric)
    assert binary_rank(quadrics) == t

    def multiplication_rows():
        for face in combinations(range(n), 4):
            row = 0
            for edge in combinations(face, 2):
                other = tuple(i for i in face if i not in edge)
                row |= coeffmask[index[other]] << index[edge]
            yield row

    actual = binary_rank(multiplication_rows())
    expected = comb(n, 4)
    assert actual == expected, (n, actual, expected)
    return n, r, t, expected, actual


if __name__ == "__main__":
    for n in range(13, 28):
        print(*check(n), flush=True)
