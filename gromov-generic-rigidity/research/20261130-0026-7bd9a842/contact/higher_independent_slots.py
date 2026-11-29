"""Multidegree checks for higher-order stresses on independent mixed blocks."""
import functools
import importlib.util
import itertools
from pathlib import Path
import random
import sys
import numpy as np

sys.dont_write_bytecode=True
from five_slot_independent import monomials, multiply_word


def partitions(n,largest=None):
    if n==0:
        yield ()
        return
    limit=n if largest is None else min(n,largest)
    for first in range(limit,0,-1):
        for rest in partitions(n-first,first):
            yield (first,)+rest


def templates(b,h,k,seed,graded):
    rng=random.Random(seed)
    out={}
    for i,j in itertools.combinations(range(k),2):
        entries=[]
        for a in range(h):
            weight=a%b if graded else 0
            form=np.zeros((b,b),dtype=np.int64)
            for l in range(b):
                for m in range(b):
                    if not graded or (l+m)%b==weight:
                        form[l,m]=rng.randrange(101)
            entries.append((weight,form))
        if graded==2:
            assert b%2 and h%b==0
            bases=[form for w,form in entries if w==0]
            entries=[((2*shift)%b,np.roll(form,(shift,shift),axis=(0,1)))
                     for shift in range(b) for form in bases]
        out[i,j]=entries
    return out


def weight(word):
    return sum(map(sum,word))


def assemblage(b,h,part,seed,graded):
    if graded==2:
        from math import gcd
        assert gcd(sum(part),b)==1
    dims=[b]*len(part)
    modulus=b if graded else 1
    results=[]
    for target in range(1 if graded==2 else modulus):
        rows={}
        for i in range(len(part)):
            ds=list(part);ds[i]-=1
            for word in monomials(dims,ds):
                for a in range(b):
                    if (weight(word)+a)%modulus==target:rows[i,a,word]=len(rows)
        columns=[]
        for (i,j),forms in templates(b,h,len(part),seed,graded).items():
            ds=list(part);ds[i]-=1;ds[j]-=1
            for word in monomials(dims,ds):
                w=weight(word)
                for a,form in forms:
                    if (w+a)%modulus==target:columns.append((i,j,word,form))
        mat=np.zeros((len(rows),len(columns)),dtype=np.uint8 if graded==2 else np.float32)
        for col,(i,j,word,form) in enumerate(columns):
            for a,z in zip(*np.nonzero(form)):
                mat[rows[i,a,multiply_word(word,j,z)],col]+=form[a,z]
                mat[rows[j,z,multiply_word(word,i,a)],col]+=form[a,z]
        yield target,mat


def packed_rank(A, panel=64):
    """The block elimination keeps only one-byte field elements between panels."""
    m,n=A.shape
    rank=0
    def reduce(values):
        return values-101*np.floor(values/101)
    for start in range(0,n,panel):
        end=min(n,start+panel)
        size=m-rank
        X=A[rank:,start:end].astype(np.float32)
        lower=np.zeros((size,end-start),np.float32)
        order=np.arange(size)
        piv=0
        for j in range(end-start):
            nz=np.flatnonzero(X[piv:,j])
            if not len(nz):continue
            selected=piv+nz[0]
            X[[piv,selected]]=X[[selected,piv]]
            lower[[piv,selected],:piv]=lower[[selected,piv],:piv]
            order[[piv,selected]]=order[[selected,piv]]
            inv=pow(int(X[piv,j]),-1,101)
            factors=reduce(X[piv+1:,j]*inv)
            lower[piv+1:,piv]=factors
            X[piv+1:,j:]=reduce(X[piv+1:,j:]-factors[:,None]*X[piv,j:])
            piv+=1
            if piv==size:break
        if piv:
            for left in range(end,n,384):
                right=min(n,left+384)
                active=A[rank+order,left:right].astype(np.float32)
                for i in range(1,piv):
                    active[i]=reduce(active[i]-lower[i,:i]@active[:i])
                active[piv:]=reduce(active[piv:]-lower[piv:,:piv]@active[:piv])
                A[rank:,left:right]=active
        rank+=piv
        if rank==m:break
    return rank


def main(d,b,h,seed,graded):
    check=Path(__file__).resolve().parents[3]/'research/20261129-2050-6f8bf0bb/quinary_cyclic_rank.py'
    spec=importlib.util.spec_from_file_location('higher_elimination',check)
    engine=importlib.util.module_from_spec(spec);spec.loader.exec_module(engine)
    types=list(partitions(d+2))
    for part in reversed(types):
        for k,mat in assemblage(b,h,part,seed,graded):
            rk=packed_rank(mat) if graded==2 else engine.rank(mat)
            print(d,b,h,part,k,mat.shape,rk,mat.shape[1]-rk,flush=True)
            if rk!=mat.shape[1]:return False
    return True


if __name__=='__main__':
    raise SystemExit(0 if main(*map(int,sys.argv[1:])) else 1)
