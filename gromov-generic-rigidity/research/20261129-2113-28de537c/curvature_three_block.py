"""Exact finite-field check for the three-block multiplication construction."""
from itertools import combinations, permutations


def matrix_rank(rows, prime=101):
    matrix = [[v % prime for v in row] for row in rows]
    rank = 0
    for col in range(len(matrix[0])):
        pivot = next((i for i in range(rank, len(matrix)) if matrix[i][col]), None)
        if pivot is None:
            continue
        matrix[rank], matrix[pivot] = matrix[pivot], matrix[rank]
        row = [val * pow(matrix[rank][col], -1, prime) % prime for val in matrix[rank]]
        for i in range(rank + 1, len(matrix)):
            factor = matrix[i][col]
            matrix[i] = [(a - factor * b) % prime for a, b in zip(matrix[i], row)]
        rank += 1
    return rank


def verify(word):
    twist = (2, 3, 5, 7)
    words = sorted(set(permutations(word)))
    columns = sorted({(min(a,b), max(a,b), c, d) for a,b,c,d in words})

    def row(terms):
        result = [0] * len(columns)
        for (a,b,c,d), val in terms:
            result[columns.index((min(a,b), max(a,b), c, d))] += val
        return result

    rows = []
    for a,b,c,d in words:
        # Pure repeated-block quadratic times twisted opposite-block generator.
        rows.append(row([((a,b,c,d),twist[d]), ((a,b,d,c),twist[c])]))
        # Product of two untwisted incident cross-block generators.
        rows.append(row([((a,b,c,d),1), ((c,b,a,d),1),
                         ((a,d,c,b),1), ((c,d,a,b),1)]))
    base = matrix_rank(rows)
    if len(set(word)) != 4:
        assert base == len(columns)
        return len(columns), base
    augmented = []
    for i,j in combinations(sorted(set(word)), 2):
        additions = [[], [], []]
        for a,b,c,d in words:
            if (c,d) == (i,j):
                additions[0].append(row([((a,b,c,d),1)]))
            if (a,c) == (i,j):
                additions[1].append(row([((a,b,c,d),1), ((a,d,c,b),1)]))
            if (b,d) == (i,j):
                additions[2].append(row([((a,b,c,d),1), ((c,b,a,d),1)]))
        augmented.extend(matrix_rank(rows+extra) for extra in additions)
    assert min(augmented) == len(columns)
    return len(columns), base, min(augmented), len(augmented)


if __name__ == '__main__':
    for word in [(0,1,2,3), (0,0,1,2), (0,0,1,1), (0,0,0,1), (0,0,0,0)]:
        print(word, verify(word))
