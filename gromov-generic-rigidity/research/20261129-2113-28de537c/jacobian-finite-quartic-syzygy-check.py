"""Exact multidegree certificates modulo 101 for the square-zero quotient."""
from itertools import combinations, combinations_with_replacement, product
from math import comb
from random import Random
import numpy as np

P = 101


def rank(matrix):
    rows, cols = matrix.shape
    pivot = 0
    for j in range(cols):
        choices = np.flatnonzero(matrix[pivot:, j])
        if len(choices) == 0:
            continue
        i = pivot + choices[0]
        matrix[[pivot, i]] = matrix[[i, pivot]]
        head = matrix[pivot, j:] * pow(int(matrix[pivot, j]), -1, P) % P
        tail = matrix[pivot+1:, j:]
        tail[:] = (tail - tail[:, :1] * head) % P
        pivot += 1
        if pivot == rows:
            break
    return pivot


def masks(sizes, degrees):
    parts = []
    offset = 0
    for size, deg in zip(sizes, degrees):
        parts.append([sum(1 << i for i in indices)
                      for indices in combinations(range(offset, offset+size), deg)])
        offset += size
    return [sum(x) for x in product(*parts)]


def capacity(i, j):
    return {(4,4):2, (4,5):3, (5,5):4, (5,6):4}[tuple(sorted((i,j)))]


def check(sizes, degrees):
    rng = Random(1012026)
    targets = masks(sizes, degrees)
    index = {mask: row for row,mask in enumerate(targets)}
    generators = []
    columns = []
    for i,j in combinations(range(len(sizes)), 2):
        weight = tuple(int(k in (i,j)) for k in range(len(sizes)))
        source = masks(sizes, [d-w for d,w in zip(degrees,weight)])
        terms = masks(sizes, weight)
        for _ in range(capacity(sizes[i],sizes[j])):
            generators.append(weight)
            coeff = [rng.randrange(P) for _ in terms]
            for multiplier in source:
                col = np.zeros(len(targets),dtype=np.int32)
                for term,c in zip(terms,coeff):
                    if not multiplier & term:
                        col[index[multiplier|term]] = c
                columns.append(col)
    expected = len(columns)-sum(tuple(x+y for x,y in zip(a,b)) == degrees
                                for a,b in combinations(generators,2))
    got = rank(np.stack(columns,axis=1))
    assert got == expected, (sizes,degrees,got,expected)
    return len(targets),len(columns)


def main():
    cases = set()
    for degree in (2,3,4):
        for count in range(2,degree+1):
            for sizes in combinations_with_replacement((4,5),count):
                for ds in product(range(1,degree),repeat=count):
                    if sum(ds)==degree:
                        cases.add(tuple(sorted(zip(sizes,ds))))
            if count==2:
                for a in range(1,degree):
                    cases.add(((5,a),(6,degree-a)))
    largest = (0,0)
    for case in sorted(cases):
        sizes, degrees = zip(*case)
        largest = max(largest, check(sizes,degrees))
    print(len(cases), "certified types; largest by rows",largest)
    for n in range(8,41):
        sizes = ([5,6] if n==11 else
                 [4]*(n//4-n%4)+[5]*(n%4))
        assert sum(sizes)==n
        allowed = n+sum(capacity(i,j) for i,j in combinations(sizes,2))
        assert n*(allowed+1)+comb(allowed+1,2)>=comb(n+2,3)
    print("All dimensions 8 through 40 covered.")


if __name__ == "__main__":
    main()
