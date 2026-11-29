"""Five-slot stress template, exact five-character field rank. Positions are modulo 5."""
import importlib.util
import itertools
from pathlib import Path
import random
import sys

import numpy as np

P=101


def template(b, s, a, seed):
    rng=random.Random(seed)
    square=np.array([rng.randrange(P) for _ in range((s+a)*b*b)],np.int64).reshape(s+a,b,b)
    square[:s]=(square[:s]+square[:s].transpose(0,2,1))%P
    square[s:]=(square[s:]-square[s:].transpose(0,2,1))%P
    return square


def constraints(base, character):
    dim,b,_=base.shape
    words=np.array(list(itertools.product(range(b),repeat=5)),np.int64)
    rows=np.arange(len(words))
    q=len(words)
    nc=2*dim*b**3
    result=np.zeros((q,nc),dtype=np.float32)
    w=pow(95,character,P)
    for d in [1,2]:
        rem=[i for i in range(5) if i not in (0,d)]
        outgoing=words[:,rem]@np.array([b*b,b,1])
        incoming=words[:,[(i-d)%5 for i in rem]]@np.array([b*b,b,1])
        scale=pow(w,-d,P)
        for j,mat in enumerate(base):
            offset=((d-1)*dim+j)*b**3
            result[rows,offset+outgoing]+=mat[words[:,0],words[:,d]]
            result[rows,offset+incoming]+=(scale*mat[words[:,(-d)%5],words[:,0]])%P
    return result%P


def main(b,s,a,seed,chars):
    src=Path(__file__).resolve().parents[3]/'research/20261129-2050-6f8bf0bb/quinary_cyclic_rank.py'
    spec=importlib.util.spec_from_file_location('checked_field_elimination',src)
    module=importlib.util.module_from_spec(spec)
    sys.dont_write_bytecode=True
    spec.loader.exec_module(module)
    base=template(b,s,a,seed)
    ok=True
    for ch in chars:
        A=constraints(base,ch)
        rank=module.rank(A)
        print(b,s,a,seed,ch,A.shape,rank,A.shape[1]-rank,flush=True)
        ok &= rank==A.shape[1]
    return ok


if __name__=='__main__':
    b,s,a=map(int,sys.argv[1:4])
    seed=int(sys.argv[4]) if len(sys.argv)>4 else 20261130
    chars=map(int,sys.argv[5:]) if len(sys.argv)>5 else range(5)
    raise SystemExit(0 if main(b,s,a,seed,chars) else 1)
