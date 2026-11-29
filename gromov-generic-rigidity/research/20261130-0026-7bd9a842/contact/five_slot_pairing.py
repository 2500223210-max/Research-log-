"""Independent mixed-block quartic certificates in block sizes two and three."""
from itertools import combinations_with_replacement
import random
import sys
import numpy as np

P=101


def rref(A):
    A=A.copy()%P
    row=0; piv=[]
    for col in range(A.shape[1]):
        nz=np.flatnonzero(A[row:, col])
        if not len(nz):continue
        j=row+nz[0]
        A[[row,j]]=A[[j,row]]
        A[row]=A[row]*pow(int(A[row,col]),-1,P)%P
        v=A[:,col].copy();v[row]=0
        A=(A-v[:,None]*A[row])%P
        row+=1;piv.append(col)
    return A,piv


def small(rank_shape,rng):
    return np.array([rng.randrange(P) for _ in range(np.prod(rank_shape))],np.int64).reshape(rank_shape)


def solution_set(constraints,rng):
    red,piv=rref(constraints)
    if len(piv)!=len(constraints):return
    free=sorted(set(range(constraints.shape[1]))-set(piv))
    for attempt in range(20):
        sol=np.zeros(constraints.shape[1],dtype=np.int64)
        sol[free]=[rng.randrange(P) for _ in free]
        sol[piv]=-(red[:,free]@sol[free])%P
        yield sol


def pair(b,c,d,e,seed):
    rng=random.Random(seed)
    bs=list(combinations_with_replacement(range(b),2))
    cs=list(combinations_with_replacement(range(c),2))
    h=b*c//2
    # Pure rows use off-diagonal coefficient 2A_ij, diagonal coefficient A_ii.
    A=small((d,len(bs)),rng);D=small((e,len(cs)),rng)
    B=small((h,b*c),rng)
    bs_index={ab:i for i,ab in enumerate(bs)}
    cs_index={ab:i for i,ab in enumerate(cs)}
    mult=np.array([[bs_index[tuple(sorted((i,k)))]*len(cs)+cs_index[tuple(sorted((j,l)))]
                    for k in range(b) for l in range(c)] for i in range(b) for j in range(c)])
    columns=[]
    for t in range(len(bs)*len(cs)):
        R=np.zeros((len(bs),len(cs)),dtype=np.int64);R.flat[t]=1
        K=(mult==t).astype(np.int64)
        Q=B@K@B.T%P
        columns.append(list(Q[np.triu_indices(h)])+list((A@R@D.T%P).flat))
    system=np.array(columns).T
    for sol in solution_set(system,rng):
        R=sol.reshape(len(bs),len(cs));K=sol[mult]
        assert not (B@K@B.T%P).any() and not (A@R@D.T%P).any()
        rk=[len(rref(M)[1]) for M in (B@K, A@R, D@R.T)]
        if rk[0]==h and ((d,e)!=(2,1) or rk[1:]==[2,1]):
            print('mixed',b,c,d,e,system.shape,rk,flush=True)
            return True
    print('failure',b,c,d,e,system.shape,len(rref(system)[1]),flush=True)
    return False


def pure(b,d,seed):
    rng=random.Random(seed)
    ps=list(combinations_with_replacement(range(b),2))
    fs=list(combinations_with_replacement(range(b),4))
    ix={w:j for j,w in enumerate(fs)}
    pattern=np.array([[ix[tuple(sorted(u+v))] for v in ps] for u in ps])
    A=small((d,len(ps)),rng)
    columns=[]
    for t in range(len(fs)):
        R=(pattern==t).astype(np.int64)
        Q=A@R@A.T%P
        columns.append(Q[np.triu_indices(d)])
    system=np.array(columns).T
    for sol in solution_set(system,rng):
        R=sol[pattern]
        assert not (A@R@A.T%P).any()
        rk=len(rref(A@R)[1])
        if rk==min(d,len(ps)-d):
            print('pure',b,d,system.shape,rk,flush=True)
            return True
    return False


if __name__=='__main__':
    seed=20261130
    for b,c,d,e in [(2,2,1,1),(2,2,2,1),(2,2,2,2),(2,3,1,3),(2,3,2,3)]:
        assert pair(b,c,d,e,seed)
    assert pure(2,1,seed)
    assert pure(2,2,seed)
    assert pure(3,3,seed)
