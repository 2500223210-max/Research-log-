"""Six variables and twenty actual target coordinates, in a fixed nonlinearly sheared chart.

Ranks of the full ordinary first/second-row system, including all multiplier
jets. Polynomial identities certify a pointwise invertible row elimination;
all scalar columns, their highest layers and all prolonged rows are tested.
"""
from functools import lru_cache
from itertools import combinations, combinations_with_replacement
from math import comb, prod
import resource
import numpy as np
import sympy as sp

N, Q, P = 6, 20, 101
z = sp.symbols("z0:6")
w = (1+z[0]+z[1]**2,) + tuple(1+t for t in z[1:])
A, B = w[-2:]
F = w + tuple(A*w[i]*w[j] for i,j in combinations(range(4),2)) + tuple(
    B*w[i] for i in range(4)) + tuple(A*B*w[i] for i in range(4))
# A unit-upper-triangular target change fixes the all-ones mark.
G = tuple(sp.expand(F[i]+F[i+1]-1) for i in range(Q-1)) + (sp.expand(F[-1]),)
SLOTS = [(i,) for i in range(N)] + list(combinations_with_replacement(range(N),2))
ZERO = (0,)*N
OFF = [tuple(s.count(i) for i in range(N)) for s in SLOTS]

@lru_cache(None)
def homogeneous(n,d):
    if n==1:
        return [(d,)]
    return [(i,)+a for i in range(d+1) for a in homogeneous(n-1,d-i)]
def axes(d):
    return [a for k in range(d+1) for a in homogeneous(N,k)]

def rank(a):
    a=a.copy()%P
    pivots=[]
    for j in range(a.shape[1]):
        r=len(pivots)
        h=np.flatnonzero(a[r:,j])
        if not len(h):
            continue
        i=r+int(h[0]); a[[r,i]]=a[[i,r]]
        line=a[r]*pow(int(a[r,j]),-1,P)%P
        block=a[r+1:]
        ids=np.flatnonzero(block[:,j])
        if len(ids):
            block[ids]=(block[ids]-block[ids,j,None]*line)%P
        pivots.append(j)
    return pivots

def coeff(poly):
    return {a:int(c) for a,c in sp.Poly(poly,*z).terms() if c}

def certify_rows():
    # Work in z throughout. D_i= d/dw_i expressed as a z-vector field.
    fields=sp.eye(N)
    fields[1,0]=-2*z[1]
    def hess_row(i,j):
        ans=[]
        for s in SLOTS:
            if len(s)==1:
                k=s[0]
                ans.append(sum(fields[i,l]*fields[j,k].diff(z[l]) for l in range(N)))
            else:
                k,l=s
                value=fields[i,k]*fields[j,l]
                if k!=l:
                    value+=fields[i,l]*fields[j,k]
                ans.append(value)
        return sp.Matrix([ans])
    rows=[hess_row(i,i) for i in range(N)]
    last=sp.zeros(1,len(SLOTS))
    for i,j in combinations(range(4),2):
        last+=2*w[i]*w[j]*hess_row(i,j)
    for i in range(4):
        last-=A*w[i]*hess_row(4,i)
    last+=A*B*hess_row(4,5)
    rows.append(last)
    S=sp.Matrix.vstack(*rows)
    J=sp.Matrix([[g.diff(*(z[i] for i in s)) for g in G] for s in SLOTS])
    # Independent polynomial identity on all 20 raw mixed target functions.
    assert all(sp.expand(pol)==0 for pol in S*J)
    at0=dict.fromkeys(z,0)
    J0=np.array(J.subs(at0),dtype=np.int64)
    S0=np.array(S.subs(at0),dtype=np.int64)
    pick=rank(J0.T)
    assert len(pick)==Q and len(rank(S0))==7
    stacked=np.vstack([np.eye(len(SLOTS),dtype=np.int64)[pick,:],S0])
    det_m=int(sp.Matrix(J0[pick,:]).det())%P
    det_s=int(sp.Matrix(stacked).det())%P
    assert det_m and det_s
    print("point pivots (zero-based ordinary slots):",pick)
    print("det selected 20x20 raw target frame, det 27x27 row change modulo 101:",det_m,det_s)
    print("all 140 polynomial products S(z) J_G(z) vanish identically")
    return [[(OFF[j],a,c) for j in range(len(SLOTS)) for a,c in coeff(S[i,j]).items()]
            for i in range(7)]

def terms(row,alpha,ids):
    # x^gamma * partial^sigma; coefficients of plain centered monomials z^beta.
    out={}
    for sigma,gamma,c in row:
        if any(g>a for g,a in zip(gamma,alpha)):
            continue
        beta=tuple(a-g+s for a,g,s in zip(alpha,gamma,sigma))
        factor=prod(1 if s==0 else b if s==1 else b*(b-1) for b,s in zip(beta,sigma))
        j=ids[beta]; out[j]=(out.get(j,0)+c*factor)%P
    return {j:v for j,v in out.items() if v}

def check(D,operators):
    ax=axes(D); low=axes(D-2); ids={a:i for i,a in enumerate(ax)}
    free=[i for i,a in enumerate(ax) if max(a)<=1]
    which={i:k for k,i in enumerate(free)}
    # Triangular scalar column elimination, in the actual sheared z coordinates.
    V=np.zeros((len(ax),len(free)),dtype=np.int64)
    for row,a in enumerate(ax):
        if row in which:
            V[row,which[row]]=1
            continue
        j=next(t for t,b in enumerate(a) if b>=2)
        b=list(a);b[j]-=2
        t=terms(operators[j],tuple(b),ids)
        piv=t.pop(row)
        assert all(i<row for i in t)
        for i,c in t.items():
            V[row]-=c*V[i]
        V[row]=V[row]*pow(int(piv),-1,P)%P
    # Check every prolonged pure row, including redundancies, then the mixed row.
    R=np.zeros((7*len(low),len(free)),dtype=np.int64)
    for j,op in enumerate(operators):
        for i,a in enumerate(low):
            u=R[j*len(low)+i]
            for k,c in terms(op,a,ids).items():
                u+=c*V[k]
            u%=P
    assert not R[:6*len(low)].any()
    rem=len(rank(R))
    polys=[coeff(1),*(coeff(g) for g in G)]
    anchor=np.array([[g.get(ax[i],0) for g in polys] for i in free],dtype=np.int64)
    # Also check the reconstructed full jets of all 21 true solutions.
    raw=np.array([[g.get(a,0) for g in polys] for a in ax],dtype=np.int64)
    assert not np.any((V@anchor-raw)%P)
    assert not np.any((R@anchor)%P) and len(rank(anchor))==Q+1
    bD,blo=len(ax),len(low)
    r_scalar=bD-len(free)+rem
    r_total=Q*blo+r_scalar
    nrows=len(SLOTS)*blo; ncols=bD+Q*blo
    assert ncols-r_total==Q+1
    print(f"D={D}: full rows={nrows}, columns={ncols}, scalar columns={bD}, multiplier columns={Q*blo}")
    print(f"  pure scalar pivots={bD-len(free)}, remaining scalar columns={len(free)}, remaining rank={rem}")
    print(f"  scalar rank={r_scalar}, full ordinary rank modulo 101={r_total}, kernel={ncols-r_total}")
    print("  free top scalar and multiplier counts:",comb(N+D-1,N-1),Q*comb(N+D-3,N-1))
    print("  verified all 21 prescribed independent actual kernels on every scalar slot")

if __name__=="__main__":
    rows=certify_rows()
    for d in (5,8):
        check(d,rows)
    print("peak RSS KiB:",resource.getrusage(resource.RUSAGE_SELF).ru_maxrss)
