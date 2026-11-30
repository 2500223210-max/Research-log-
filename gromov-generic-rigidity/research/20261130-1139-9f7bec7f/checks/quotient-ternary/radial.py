"""Direct ordinary derivative of the radial metric readout; no quotient elimination."""
from check import mons,pairs,sample,rref
import numpy as np

def test(k,p):
    F=sample()
    U=mons(k)
    block=len(U)
    index={a:t for t,a in enumerate(U)}
    unit=np.eye(3,dtype=int)
    A=np.zeros((6*block,5*block),dtype=np.int64)
    raw=A.copy()
    for col,b in enumerate(U):
        B=sum(b)
        for c,g in enumerate(F):
            for a,value in g.items():
                L=sum(a)
                order=L+B-2
                if order>k:continue
                for t,(i,j) in enumerate(pairs):
                    gradient=a[i]*b[j]+a[j]*b[i]
                    # Euler contractions x^h F_hi=(L-1) F_i, x^hx^l F_hl=L(L-1)F.
                    curvature=2*((L-1)*(B-1)*gradient
                        -L*(L-1)*b[i]*(b[j]-int(i==j))
                        -B*(B-1)*a[i]*(a[j]-int(i==j)))
                    if not (gradient or curvature):continue
                    v=tuple(np.array(a)+b-unit[i]-unit[j])
                    row=t*block+index[v]
                    raw[row,5*col+c]+=value*gradient
                    A[row,5*col+c]+=value*(gradient if order<k else curvature)
    A%=p
    top=[i for i,a in enumerate(U) if sum(a)==k]
    for t in range(6):
        A[t*block+np.array(top)]=A[t*block+np.array(top)]*pow(k*(k+1),-1,p)%p
    # Independently build radial gauge from full homogeneous metric rows via E_j and S.
    # v_j has degree k+1; row vectors below represent simultaneous arbitrary variations.
    V=[{} for _ in range(3)]
    S={}
    for t,(i,j) in enumerate(pairs):
        for idx in top:
            a=U[idx]
            row=raw[t*block+idx]
            for h,l in [(i,j),(j,i)][:1 if i==j else 2]:
                b=tuple(np.array(a)+unit[h])
                V[l][b]=V[l].get(b,0)+row
                s=tuple(np.array(b)+unit[l])
                S[s]=S.get(s,0)+row
    for s,row in S.items():
        for l in range(3):
            if s[l]:
                b=tuple(np.array(s)-unit[l])
                V[l][b]=(V[l].get(b,0)-s[l]*pow(2*(k+1),-1,p)*row)%p
    for t,(i,j) in enumerate(pairs):
        for idx in top:
            a=U[idx]
            corr=sum((a[h]+1)*V[l].get(tuple(np.array(a)+unit[h]),0) for h,l in [(i,j),(j,i)])
            assert np.array_equal((raw[t*block+idx]-pow(k,-1,p)*corr)%p,A[t*block+idx])
    rank=len(rref(A,p)[1])
    assert rank=={6:396,7:579}[k]
    print('J',k,'p',p,'shape',A.shape,'rank',rank,'radial equality all columns PASS',flush=True)
if __name__=='__main__':
    for k in (6,7):
        for p in (101,103):test(k,p)
