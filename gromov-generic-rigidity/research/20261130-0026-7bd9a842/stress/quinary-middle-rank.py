"""Fixed-frame derivative of the ordinary metric on a normalized five-variable graph.

python quinary-middle-rank.py 5 6 left
Arguments: measured degree, number of normal directions, kernel side.
Polynomial graph is cubic when a fourth argument 'cubic' is used.
"""
from itertools import combinations_with_replacement, product
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory
import sys
import numpy as np

DIMENSION = 5


def exponents(degree):
    return sorted(tuple(indices.count(i) for i in range(DIMENSION))
                  for indices in combinations_with_replacement(range(DIMENSION), degree))


def rank_small(matrix):
    matrix = np.array(matrix, dtype=np.int32) % 101
    r = 0
    for column in range(matrix.shape[1]):
        hits = np.flatnonzero(matrix[r:, column])
        if not len(hits):
            continue
        j = r + hits[0]
        matrix[[r, j]] = matrix[[j, r]]
        v = matrix[r] * pow(int(matrix[r, column]), -1, 101) % 101
        matrix[r+1:] = (matrix[r+1:] - matrix[r+1:, column, None] * v) % 101
        r += 1
    return r


def build(order, normals, graph_order):
    pairs = list(combinations_with_replacement(range(DIMENSION), 2))
    rng = np.random.default_rng(0)
    h = rng.integers(0, 101, (normals, len(pairs)))
    terms = [a for degree in range(2, order+1) for a in exponents(degree)]
    rows = {key: i for i, key in enumerate(product(pairs, terms))}
    tangent = [(i, a) for i in range(DIMENSION) for degree in range(3, order+2)
               for a in exponents(degree)]
    normal = list(product(range(normals), terms))
    matrix = np.zeros((len(rows), len(tangent)+len(normal)), dtype=np.uint16)
    for column, (i, a) in enumerate(tangent):
        for j in range(DIMENSION):
            if a[j]:
                b = list(a)
                b[j] -= 1
                matrix[rows[tuple(sorted((i, j))), tuple(b)], column] += a[j]*(1+(i==j))
    hessian = [[] for _ in range(normals)]
    for s in range(normals):
        hessian[s].extend((ij, (0,)*DIMENSION, h[s, t]) for t, ij in enumerate(pairs))
        for degree in range(3, graph_order+1):
            for a in exponents(degree):
                coefficient = int(rng.integers(0, 101))
                for i, j in pairs:
                    factor = a[i]*(a[j]-(i==j))
                    if factor:
                        b = list(a)
                        b[i] -= 1
                        b[j] -= 1
                        hessian[s].append(((i, j),tuple(b),factor*coefficient % 101))
    for column, (s, a) in enumerate(normal, len(tangent)):
        for ij, b, value in hessian[s]:
            if sum(a)+sum(b) <= order:
                powers = tuple(i+j for i,j in zip(a,b))
                matrix[rows[ij, powers], column] = value
    top = [[rows[ij, a] for ij in pairs] for a in exponents(order)]
    indices = {(s, a): i for i, (s, a) in enumerate(normal, len(tangent))}
    restricted = [(i, j) for i, j in pairs if j < DIMENSION-1]
    selected = [[indices[s,tuple(int(k==i)+int(k==j) for k in range(DIMENSION))] for i,j in restricted]
                for s in range(normals)]
    return matrix, top, h[:,[pairs.index(ij) for ij in restricted]], selected, restricted


if __name__ == "__main__":
    order, normals = map(int,sys.argv[1:3])
    DIMENSION = next((int(a.split("=")[1]) for a in sys.argv[4:] if a.startswith("n=")),5)
    side = sys.argv[3]
    graph_order = 3 if "cubic" in sys.argv[4:] else order
    matrix, top, h, selected, restricted = build(order,normals,graph_order)
    print("shape",matrix.shape,flush=True)
    with TemporaryDirectory() as name:
        folder = Path(name)
        program = folder/"kernel"
        run(["g++","-O3","-march=native",Path(__file__).with_name("quinary-kernel.cpp"),"-o",program],check=True)
        operator = matrix.T if side=="left" else matrix
        operator.tofile(folder/"matrix")
        run([program,folder/"matrix",*map(str,operator.shape),folder/"kernel.bin"],check=True)
        kernel = np.fromfile(folder/"kernel.bin",dtype=np.uint16).reshape(-1,operator.shape[1])
        if side=="left":
            print("top coefficient rank", rank_small(kernel[:,top].reshape(-1,DIMENSION*(DIMENSION+1)//2)))
        else:
            direction = np.arange(1,len(kernel)+1,dtype=np.int32) @ kernel.astype(np.int32) % 101
            dh = direction[selected] * [1+(i==j) for i,j in restricted]
            print("joint restriction rank",rank_small(np.vstack([h,dh])))
