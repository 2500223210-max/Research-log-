"""Exact cumulative adjoint for n=5, q=13 on a two-orbit cyclic cubic graph."""
from functools import lru_cache
from pathlib import Path
from importlib.util import spec_from_file_location,module_from_spec
import os,sys,time
import numpy as np
# Reuse the frozen 2050 cyclic polynomial data and degree lists.
path=Path(__file__).resolve().parents[1]/"20261129-2050-6f8bf0bb"/"quinary_cyclic_rank.py"
spec=spec_from_file_location("five",path);five=module_from_spec(spec);spec.loader.exec_module(five)
P=five.P
@lru_cache(None)
def basis(j,ch,wp):
    mon=five.mono(j)
    orbs=five.blocks(j,ch)
    out=np.zeros((len(mon),len(orbs)),dtype=np.int16)
    for col,orb in enumerate(orbs):
        for k,u in enumerate(orb):
            out[five.idx(j)[u],col]=wp[k]
    return out

def calc(K,ch,cut):
    w=pow(95,ch,P)
    wp=tuple(pow(w,i,P) for i in range(5))
    old=None;off=0;constraints=[]
    for j in range(K,cut-1,-1):
        mon=five.mono(j);index=five.idx(j)
        upp=five.idx(j+1);run=five.mono(j+1)
        b=basis(j,ch,wp)
        f=b.shape[1];arrs=[]
        for d in (1,2):
            arr=np.zeros((len(mon),off+2*f),dtype=np.int16)
            if old is not None and off:
                for h,s,l,co in five.ts(d):
                    src=[upp[five.rot(tuple(u[k]+(k==l) for k in range(5)),-s)] for u in mon]
                    mult=np.array([((u[l]+1)*co*wp[s]*(-51))%P for u in mon],dtype=np.int16)
                    arr[:,:off]+=(old[h][src]*mult[:,None])%P
            arr[:,off+(d-1)*f:off+d*f]=b
            arrs.append(arr%P)
        U=np.zeros((len(run),off+2*f),np.int16)
        for l in range(1,5):
            d,s=five.ent(0,l)
            sel=[index[five.rot(u,-s)] for u in mon]
            U[five.shp(j,l)]+=(wp[s]*arrs[d-1][sel])%P
        boundary=(U[[k for k,u in enumerate(run) if not u[0]]]%P).astype(np.uint8)
        constraints.append(boundary[np.any(boundary,axis=1)])
        old=[(-U[five.shp(j,0)])%P,*arrs]
        off+=2*f
    a=np.zeros((sum(map(len,constraints)),off),np.float32)
    row=0
    for block in constraints:
        a[row:row+len(block),:block.shape[1]]=block
        row+=len(block)
    rank=five.rank(a)
    return a.shape,off-rank
if __name__=="__main__":
    for K in map(int,sys.argv[1:]):
        for cut in (3,0):
            for ch in range(5):
                clock=time.monotonic()
                shape,left=calc(K,ch,cut)
                print(K,cut,ch,shape,left,round(time.monotonic()-clock,1),flush=True)
