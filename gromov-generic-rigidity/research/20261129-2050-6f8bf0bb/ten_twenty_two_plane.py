"""Ternary restriction of the first subprincipal obstruction for the paired strain."""
import os,sys,random
from pathlib import Path
from itertools import combinations_with_replacement
import numpy as np
sys.path.insert(0,str(os.environ.get('SIXFOLD_PATH',Path(__file__).resolve().parents[1]/'20261130-0026-7bd9a842'/'sixfold')))
import field as ff
P=97
def rank(a):return len(ff.echelon(a.astype(np.float32)))
def inverse(a):
    n=a.shape[0];aug=np.hstack((a,np.eye(n,dtype=np.int32))).copy()%P;det=1
    for j in range(n):
        piv=next((r for r in range(j,n) if aug[r,j]),None)
        if piv is None:return 0,None
        if piv!=j:aug[[j,piv]]=aug[[piv,j]];det=-det
        z=int(aug[j,j]);det=det*z%P;aug[j]=aug[j]*pow(z,-1,P)%P
        for r in range(n):
            if r!=j:aug[r]=(aug[r]-aug[r,j]*aug[j])%P
    return det,aug[:,n:]
def symmetric(cols):
    out=np.zeros((10,11,10),np.int32)
    for s,(i,j) in enumerate(combinations_with_replacement(range(10),2)):
        out[i,:,j]=out[j,:,i]=cols[s]*(1 if i==j else 49)%P
    return out
def main():
    data=np.load(sys.argv[1]);H=data['H'];H3=data['H3']
    hp,fr,co=ff.kernel(H)
    J=np.zeros((55,11),np.int32);J[fr,np.arange(11)]=1;J[hp]=co.astype(np.int32)
    assert not np.any(H@J%P)
    ai=inverse(H[:,hp])[1]
    B=symmetric(J)
    dB=[]
    for i in range(10):
        dJ=np.zeros_like(J)
        dJ[hp]=-ai@(H3[:,:,i]@J%P)%P
        assert not np.any((H@dJ+H3[:,:,i]@J)%P)
        dB.append(symmetric(dJ))
    rng=random.Random(83129)
    plane=np.array([[rng.randrange(P) for j in range(3)] for i in range(10)],np.int32)
    planes=B@plane%P
    mons=ff.mono(10,3);samples=[];outputs=[]
    for b in range(11):
        for c in range(11-b):
            Y=(1,b,c);x=plane@Y%P;A=B@x%P
            for j in range(11):
                cols=[i for i in range(11) if i!=j];det,Ai=inverse(A[:,cols])
                if det:break
            assert det,'interpolation point on the characteristic scheme'
            scale=det*(-1)**j%P
            u=np.zeros(11,np.int32);u[j]=1;u[cols]=-Ai@A[:,j]%P
            assert not np.any(A@u%P)
            R=np.zeros(10,np.int32)
            for i in range(10):
                der=B[:,:,i];dlam=u*int(np.trace(Ai@der[:,cols]))%P
                dlam[cols]=(dlam[cols]-Ai@(der@u%P))%P
                dlam=dlam*scale%P
                assert not np.any((A@dlam+scale*(der@u%P))%P)
                R=(R+(dB[i]@x%P)@dlam)%P
            outputs.append(R);samples.append([pow(b,v[1],P)*pow(c,v[2],P)%P for v in mons])
    V=np.array(samples,np.int32);res=inverse(V)[1]@np.array(outputs,np.int32)%P
    assert not np.any((V@res-np.array(outputs))%P)
    # A b + R P = 0, b degree 18, P degree 9.
    bmon=ff.mono(18,3);pmon=ff.mono(9,3);rows=ff.mono(19,3);idx={u:i for i,u in enumerate(rows)}
    mat=np.zeros((10*len(rows),11*len(bmon)+len(pmon)),np.float32)
    for i,u in enumerate(bmon):
        for j in range(3):
            v=list(u);v[j]+=1
            mat[idx[tuple(v)]*10:(idx[tuple(v)]+1)*10,i*11:(i+1)*11]=planes[:,:,j]
    for i,u in enumerate(pmon):
        for j,v in enumerate(mons):
            pos=idx[tuple(a+b for a,b in zip(u,v))]
            mat[pos*10:(pos+1)*10,11*len(bmon)+i]=res[j]
    b_rank=rank(mat[:,:11*len(bmon)])
    both=rank(mat)
    print('ternary degree 19',mat.shape,b_rank,both,both-b_rank,flush=True)
if __name__=='__main__':main()
