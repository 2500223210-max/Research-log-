"""True-codimension cubic stresses from 2r independent real fourth powers."""
import importlib.util
import itertools
from pathlib import Path
import random
import sys

import numpy as np

sys.dont_write_bytecode = True
from split_quartic_rank import linear_solve, stress_matrix
from five_slot_pairing import rref

P = 101


def model(n, r, seed):
    rng = random.Random(seed)
    pairs = list(itertools.combinations_with_replacement(range(n), 2))
    linear = np.array([[rng.randrange(P) for _ in range(n)] for i in range(2*r)])
    evaluation = np.array([linear[:, i] * linear[:, j] * (1+(i != j)) % P for i,j in pairs]).T
    if len(rref(evaluation)[1]) != 2*r:
        raise ArithmeticError('dependent evaluation')
    # P_0 = span(first n-1 basis vectors).
    if len(rref(evaluation[:, [j < n-1 for i,j in pairs]])[1]) != n*(n-1)//2:
        raise ArithmeticError('characteristic source plane')
    entries = np.array([[rng.randrange(P) for _ in range(r)] for _ in range(r)])
    skew = entries - entries.T
    eye = np.eye(r, dtype=np.int64)
    orth = linear_solve(eye-skew,eye+skew)
    assert not ((orth.T@orth-eye)%P).any()
    H = (evaluation[:r] - orth @ evaluation[r:])%P
    reduced, piv = rref(H)
    free = [j for j in range(len(pairs)) if j not in piv]
    basis = np.zeros((len(pairs),len(free)),dtype=np.int64)
    basis[free] = np.eye(len(free),dtype=np.int64)
    basis[piv] = -reduced[:,free]%P
    assert not (H@basis%P).any()
    J = np.zeros((n,n,len(free)),dtype=np.int64)
    for j,(a,b) in enumerate(pairs):J[a,b]=J[b,a]=basis[j]
    return J


def main(n,r,seed):
    repo = Path(__file__).resolve().parents[3]
    check = repo/'research/20261129-2050-6f8bf0bb/quinary_cyclic_rank.py'
    spec = importlib.util.spec_from_file_location('split_check',check)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    for attempt in range(10):
        try:
            J = model(n,r,seed+attempt)
            break
        except ArithmeticError:
            pass
    else:
        raise RuntimeError('failed chart')
    mat = stress_matrix(J,3)
    rank = module.rank(mat)
    print(n,r,seed+attempt,mat.shape,rank,mat.shape[1]-rank,flush=True)
    return rank==mat.shape[1]


if __name__=='__main__':
    raise SystemExit(0 if main(*map(int,sys.argv[1:])) else 1)
