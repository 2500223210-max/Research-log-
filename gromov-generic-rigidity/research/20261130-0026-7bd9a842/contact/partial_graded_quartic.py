"""Source sign gradings for the split fourth-power/three-jet construction."""
import importlib.util
import itertools
from pathlib import Path
import random
import sys

import numpy as np

sys.dont_write_bytecode = True
from split_quartic_rank import linear_solve
from five_slot_pairing import rref

P=101


def subgroups(g, r, n):
    size=2**g
    if n % size == 1 and r == n*(n-1)//4 and n % 4 == 1:
        fixes=(n-1)//4
        if (r-fixes)%size==0:
            return [list(range(size)) for _ in range((r-fixes)//size)] + [[0] for _ in range(fixes)]
    groups=[list(range(size)) for _ in range(r//size)]
    for power in range(g):
        if (r%size) & (1<<power):
            groups.append(list(range(2**power)))
    return groups


def model(n, r, g, seed):
    rng=random.Random(seed)
    order=2**g
    weights=[i%order for i in range(n)]
    pairs=list(itertools.combinations_with_replacement(range(n),2))
    labels=np.array([weights[i]^weights[j] for i,j in pairs])
    mult=np.array([1+(i!=j) for i,j in pairs])
    subs=subgroups(g,r,n)
    samples={}
    all_eval=[]
    for w in range(order):
        samples[w]=[[],[],[]]
    for group in subs:
        vectors=[[rng.randrange(P) if w in group else 0 for w in weights] for _ in range(2)]
        for w in group:
            for side,v in enumerate(vectors):
                quad=np.array([v[i]*v[j] if labels[k]==w else 0 for k,(i,j) in enumerate(pairs)])*mult %P
                samples[w][side].append(quad[labels==w])
                all_eval.append(quad)
            samples[w][2].append(len(group))
    E=np.array(all_eval)
    if len(rref(E)[1]) != 2*r:
        raise ArithmeticError('evaluation rank')
    plane=np.r_[np.eye(n-1,dtype=np.int64),np.array([[rng.randrange(P) for i in range(n-1)]])]
    restrictions=[]
    for vec in E:
        q=np.zeros((n,n),dtype=np.int64)
        for k,(i,j) in enumerate(pairs):
            q[i,j]=q[j,i]=vec[k]*(1 if i==j else 51)%P
        m=plane.T@q@plane%P
        restrictions.append(m[np.triu_indices(n-1)])
    if len(rref(np.array(restrictions))[1])!=n*(n-1)//2:
        raise ArithmeticError('plane rank')
    basis={}
    for w,(pos,neg,coeffs) in samples.items():
        indices=np.flatnonzero(labels==w)
        if not pos:
            coords=np.eye(len(indices),dtype=np.int64)
        else:
            size=len(pos);eye=np.eye(size,dtype=np.int64)
            raw=np.array([[rng.randrange(P) for _ in range(size)] for _ in range(size)])
            invdiag=np.array([pow(int(d),-1,P) for d in coeffs])
            motion=invdiag[:,None]*(raw-raw.T)%P
            O=linear_solve(eye-motion,eye+motion)
            diag=np.diag(coeffs)
            assert not ((O.T@diag@O-diag)%P).any()
            H=(np.array(pos)-O@np.array(neg))%P
            reduced,piv=rref(H)
            free=[j for j in range(len(indices)) if j not in piv]
            coords=np.zeros((len(indices),len(free)),dtype=np.int64)
            coords[free]=np.eye(len(free),dtype=np.int64)
            coords[piv]=-reduced[:,free]%P
        mat=np.zeros((n,n,coords.shape[1]),dtype=np.int64)
        for k,ix in enumerate(indices):
            i,j=pairs[ix];mat[i,j]=mat[j,i]=coords[k]
        basis[w]=mat
    return weights,basis


def xor_weight(word, weights):
    result=0
    for i in word:result^=weights[i]
    return result


def cubic(n, weights, basis, target):
    src=list(itertools.combinations_with_replacement(range(n),3))
    dst=list(itertools.combinations_with_replacement(range(n),4))
    row_map={}
    for i in range(n):
        for w in dst:
            if xor_weight(w,weights)^weights[i]==target:
                row_map[i,w]=len(row_map)
    columns=[]
    for w,block in basis.items():
        active=[a for a in src if xor_weight(a,weights)^w==target]
        for k in range(block.shape[2]):
            columns.extend((a,w,k) for a in active)
    matrix=np.zeros((len(row_map),len(columns)),dtype=np.float32)
    grouped={}
    for j,(a,w,k) in enumerate(columns):
        grouped.setdefault((w,k),[]).append((j,a))
    for (w,k),group in grouped.items():
        cc,words=zip(*group);cc=np.array(cc)
        form=basis[w][:,:,k]
        for i,j in zip(*np.nonzero(form)):
            rr=np.array([row_map[i,tuple(sorted(a+(j,)))] for a in words])
            matrix[rr,cc]+=form[i,j]
    return matrix


def main(n,r,g,seed):
    check=Path(__file__).resolve().parents[3]/'research/20261129-2050-6f8bf0bb/quinary_cyclic_rank.py'
    spec=importlib.util.spec_from_file_location('graded_elimination', check)
    engine=importlib.util.module_from_spec(spec);spec.loader.exec_module(engine)
    for attempt in range(50):
        try:
            weights,basis=model(n,r,g,seed+attempt)
            break
        except ArithmeticError:
            pass
    else:
        print(n,r,g,'no plane or chart',flush=True)
        return False
    for w in range(2**g):
        M=cubic(n,weights,basis,w)
        rank=engine.rank(M)
        print(n,r,g,seed+attempt,w,M.shape,rank,M.shape[1]-rank,flush=True)
        if rank!=M.shape[1]:return False
    return True


if __name__=='__main__':
    raise SystemExit(0 if main(*map(int,sys.argv[1:])) else 1)
