"""Ordinary order-J quotient metric Jacobian. Python 3, NumPy."""
from itertools import combinations_with_replacement
import numpy as np

pairs = list(combinations_with_replacement(range(3), 2))
def mons(k):
    return [(i,j,d-i-j) for d in range(k+1) for i in range(d+1) for j in range(d-i+1)]
def sample():
    F=[{} for _ in range(5)]
    for i in range(3):
        v=[0]*3
        v[i]=1
        F[i][tuple(v)]=1
        v[i]=2
        F[3][tuple(v)]=1
        F[4][tuple(v)]=i+1
    state=59173
    for g in F[3:]:
        for a in mons(4):
            if sum(a)>=3:
                state=state*48271%2147483647
                g[a]=state%19-9
    return F

def rref(M,p):
    M=M.copy()%p
    piv=[]
    for j in range(M.shape[1]):
        k=len(piv)
        ids=np.flatnonzero(M[k:,j])
        if len(ids)==0: continue
        M[[k,k+ids[0]]]=M[[k+ids[0],k]]
        M[k]=M[k]*pow(int(M[k,j]),-1,p)%p
        v=M[:,j].copy()
        v[k]=0
        nz=np.flatnonzero(v)
        M[nz]=(M[nz]-v[nz,None]*M[k])%p
        piv.append(j)
        if len(piv)==len(M):break
    return M,piv

def test(J,p):
    F=sample()
    U=mons(J)
    low=mons(J-1)
    top=U[len(low):]
    tail=mons(J+1)[len(U):]
    slots=[(i,j,a) for L in [low,top] for i,j in pairs for a in L]
    ix={s:k for k,s in enumerate(slots)}
    nlo=6*len(low)
    # Symmetric gradients of homogeneous vector fields, independent of F.
    D=np.zeros((3*len(tail),6*len(top)),dtype=np.int64)
    for t,b in enumerate(tail):
        for c in range(3):
            for i,j in pairs:
                for h,v in [(i,j),(j,i)]:
                    if c==h and b[v]:
                        a=list(b)
                        a[v]-=1
                        D[3*t+c,ix[i,j,tuple(a)]-nlo]+=b[v]
    basis,piv=rref(D,p)
    assert len(piv)==len(D)
    free=np.setdiff1d(np.arange(D.shape[1]),piv)
    def project(A):
        hi=A[nlo:]
        return np.vstack((A[:nlo],(hi[free]-basis[:,free].T@hi[piv])%p))%p

    def jacobian(g):
        A=np.zeros((len(slots),5*len(U)),dtype=np.int64)
        for k,b in enumerate(U):
            for c,coord in enumerate(g):
                for a,z in coord.items():
                    if sum(a)+sum(b)-2>J:continue
                    for i,j in pairs:
                        coef=z*(a[i]*b[j]+a[j]*b[i])
                        if coef:
                            v=[s+t for s,t in zip(a,b)]
                            v[i]-=1
                            v[j]-=1
                            A[ix[i,j,tuple(v)],5*k+c]+=coef
        return A
    rng=np.random.default_rng(59173+J)
    lifted=[{**g,**{a:int(rng.integers(1,p)) for a in tail}} for g in F]
    raw=jacobian(F)
    Q=project(raw)
    delta=jacobian(lifted)-raw
    assert np.any(delta[:,:20]%p) and not np.any(project(delta))
    def measurement(g):
        out=np.zeros((len(slots),1),np.int64)
        for coord in g:
            for a,z in coord.items():
                for b,w in coord.items():
                    if sum(a)+sum(b)-2>J:continue
                    for i,j in pairs:
                        if a[i]*b[j]:
                            v=[s+t for s,t in zip(a,b)]
                            v[i]-=1
                            v[j]-=1
                            out[ix[i,j,tuple(v)],0]+=z*w*a[i]*b[j]
        return out
    base=measurement(F)
    difference=measurement(lifted)-base
    assert np.any(difference%p) and not np.any(project(difference))
    # Central differences of a quadratic map, simultaneously probing all ordinary degrees.
    h=rng.integers(0,p,size=(len(U),5))
    def translated(s):
        return [{a:g.get(a,0)+s*int(h[t,c]) for t,a in enumerate(U)} for c,g in enumerate(F)]
    actual=project(measurement(translated(1))-measurement(translated(-1)))
    assert np.array_equal(actual[:,0],2*Q@h.ravel()%p)
    rank=len(rref(Q,p)[1])
    print(J,p,'D',len(piv),'shape',Q.shape,'rank',rank,'corank',len(Q)-rank,'lift and central difference PASS',flush=True)
    assert rank=={6:396,7:579}[J]

if __name__=='__main__':
    for J in (6,7):
        for p in (101,103):test(J,p)
