"""Certify a rational (2,2) pairing making the mixed-block template isotropic."""
from itertools import combinations_with_replacement
from pathlib import Path
import random
import sys
sys.dont_write_bytecode=True
import numpy as np
from five_slot_rank import template

P=101

def rref(a):
    a=a.copy()%P
    row=0;piv=[]
    for j in range(a.shape[1]):
        nz=np.flatnonzero(a[row:,j])
        if not len(nz):continue
        h=row+nz[0]
        a[[h,row]]=a[[row,h]]
        a[row]=(a[row]*pow(int(a[row,j]),-1,P))%P
        v=a[:,j].copy();v[row]=0
        a=(a-v[:,None]*a[row])%P
        piv.append(j);row+=1
        if row==len(a):break
    return a,piv


def certificate(b,s,a,seed):
    B=template(b,s,a,seed).reshape(s+a,-1)
    pairs=list(combinations_with_replacement(range(b),2))
    ps=list(combinations_with_replacement(range(s+a),2))
    maps=[];columns=[]
    for i,k in pairs:
        for j,l in pairs:
            M=np.zeros((b*b,b*b),np.int64)
            for ii,kk in {(i,k),(k,i)}:
                for jj,ll in {(j,l),(l,j)}:
                    M[ii*b+jj,kk*b+ll]=1
            maps.append(M)
            Gram=B@M@B.T%P
            columns.append([Gram[x,y] for x,y in ps])
    reduced,piv=rref(np.array(columns).T)
    if len(piv)!=len(ps):
        print('constraint rank not certified maximal',len(piv),len(ps));return False
    free=sorted(set(range(len(columns)))-set(piv))
    rng=random.Random(seed+927)
    for attempt in range(5):
        solution=np.zeros(len(columns),np.int64)
        solution[free]=[rng.randrange(P) for _ in free]
        solution[piv]=-(reduced[:,free]@solution[free])%P
        M=np.einsum('i,ijk->jk',solution,np.array(maps))%P
        assert not ((B@M@B.T)%P).any()
        _,cols=rref(B@M%P)
        if len(cols)==len(B):
            print(b,s,a,seed,len(piv),len(ps),len(cols),attempt,flush=True);return True
    print('pairing degenerate');return False

if __name__=='__main__':
    raise SystemExit(0 if certificate(*map(int,sys.argv[1:])) else 1)
