"""Exact mod-101 d=3 stress ranks of rational genuinely split-quartic examples."""
from itertools import combinations_with_replacement
from pathlib import Path
import importlib.util
import random
import sys

import numpy as np

PRIME = 101


def linear_solve(matrix, rhs):
    size = matrix.shape[0]
    a = np.column_stack((matrix, rhs)).astype(np.int64) % PRIME
    for j in range(size):
        candidates = np.flatnonzero(a[j:, j])
        if not len(candidates):
            raise ArithmeticError("singular chart modulo 101")
        h = j + int(candidates[0])
        a[[h, j]] = a[[j, h]]
        a[j] = a[j] * pow(int(a[j, j]), -1, PRIME) % PRIME
        factors = a[:, j].copy()
        factors[j] = 0
        a = (a - factors[:, None] * a[j]) % PRIME
    return a[:, size:]


def create_quadrics(n, seed):
    pairs = list(combinations_with_replacement(range(n), 2))
    p = len(pairs)
    h = p // 2
    signs = np.ones(p, np.int64)
    signs[h:2*h] = -1
    hyperbolic = np.zeros((p,h), np.int64)
    for j in range(h):
        hyperbolic[j,j] = hyperbolic[h+j,j] = 1
    rng = random.Random(seed)
    entries = np.array([rng.randrange(-8,9) for _ in range(p*p)],np.int64).reshape(p,p)
    skew = entries - entries.T
    motion = signs[:,None] * skew
    unit = np.eye(p,dtype=np.int64)
    chart = linear_solve(unit-motion, (unit+motion) @ hyperbolic)
    assert not ((chart.T @ (signs[:,None]*chart)) % PRIME).any()
    evaluation = np.zeros((p,p),np.int64)
    for a,(i,j) in enumerate(pairs):
        v = np.zeros(n,np.int64)
        v[i]=v[j]=1
        evaluation[a]=[v[k]*v[l]*(1+(k!=l)) for k,l in pairs]
    coeff = linear_solve(evaluation,chart)
    quadrics = np.zeros((n,n,h),np.int64)
    for a,(i,j) in enumerate(pairs):
        quadrics[i,j] = quadrics[j,i] = coeff[a]
    return quadrics


def stress_matrix(quadrics, degree):
    n, _, h = quadrics.shape
    src = list(combinations_with_replacement(range(n),degree))
    dst = list(combinations_with_replacement(range(n),degree+1))
    order = {a:i for i,a in enumerate(dst)}
    matrix = np.zeros((n*len(dst),h*len(src)),np.float32)
    for j in range(n):
        idx = np.array([order[tuple(sorted((*a,j)))] for a in src])
        for i in range(n):
            for k in range(h):
                matrix[i*len(dst)+idx,k*len(src)+np.arange(len(src))] += quadrics[i,j,k]
    return matrix


def main(n, seed):
    repo = Path(__file__).resolve().parents[3]
    cert = repo / 'research/20261129-2050-6f8bf0bb/quinary_cyclic_rank.py'
    spec = importlib.util.spec_from_file_location('checked_field_elimination',cert)
    module = importlib.util.module_from_spec(spec)
    sys.dont_write_bytecode = True
    spec.loader.exec_module(module)
    for j in range(seed,seed+50):
        try:
            quadrics = create_quadrics(n,j)
            break
        except ArithmeticError:
            continue
    else:
        raise RuntimeError('no rational chart')
    matrix = stress_matrix(quadrics,3)
    out = module.rank(matrix)
    print(n,j,matrix.shape,out,flush=True)
    if out != matrix.shape[1]:
        raise SystemExit(1)


if __name__=='__main__':
    main(int(sys.argv[1]),int(sys.argv[2]) if len(sys.argv)>2 else 20261130)
