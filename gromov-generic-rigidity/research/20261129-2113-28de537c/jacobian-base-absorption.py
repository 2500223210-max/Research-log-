"""Exact mod-101 joint frequency and polynomial-correction test."""
import itertools as it
import runpy
import pathlib
import numpy as np
s=runpy.run_path(str(pathlib.Path(__file__).with_name('jacobian-fifty-plucker.py')))
rank=s['rank']; P=s['P']; A=s['A']
bas=[m for d in range(4) for m in it.combinations_with_replacement(range(1,5),d)]
N=5*len(bas)
def zvec():return np.zeros(N,dtype=np.int64)
def add(v,a,m,c):v[a*len(bas)+bas.index(tuple(sorted(m)))]+=c
def cij(a,i,j):return A[a][i].get((j,),0)
L=[]
for i,m in it.product(range(1,5),bas):
    v=zvec()
    for a in range(5):
        add(v,a,m,(2-len(m))*cij(a,0,i))
        for k,j in enumerate(m):
            low=m[:k]+m[k+1:]
            add(v,a,low,cij(a,i,j))
            add(v,a,low+(i,),-cij(a,0,j))
    L.append(v)
# RHS for a pair of ambient quadratics B,C: B dC-C dB; dehomogenize x0=1.
pairs=list(it.combinations(s['basis'](2),2))
RHS=[]
for B,C in pairs:
    v=zvec()
    for D,E,sign in [(B,C,1),(C,B,-1)]:
        for k,j in enumerate(E):
            if j==0:continue
            m=tuple(h for h in D+E[:k]+E[k+1:] if h)
            for a in range(5):add(v,a,m,sign*cij(a,0,j))
    RHS.append(v)
def rref(a):
    a=np.array(a,dtype=np.int64)%P
    piv=[];r=0
    for i in range(a.shape[1]):
        inds=np.flatnonzero(a[r:,i])
        if not len(inds):continue
        k=r+inds[0];a[[r,k]]=a[[k,r]];a[r]=a[r]*pow(int(a[r,i]),-1,P)%P
        f=a[:,i].copy();f[r]=0;a=(a-f[:,None]*a[r])%P
        piv.append(i);r+=1
        if r==len(a):break
    return a[:r],piv
rels,piv=rref(s['rel6'])
coord=np.array([s['embed'](r,s['mon'],s['b6'],(0,)) for r in s['rows']],dtype=np.int64)
coord=(coord-coord[:,piv]@rels)%P
# Script uses derivative basis for ambient quadratics so diagonal coordinates are doubled per diagonal.
# For (lambda·y)(a·y) ordinary monomial coefficient is lambda_i*a_i on the diagonal.
w=np.array([(2 if B[0]==B[1] else 1)*(2 if C[0]==C[1] else 1) for B,C in pairs])
coord=(coord*np.array([pow(int(v),-1,P) for v in w])[:,None])%P
wave=(coord.T@np.array(RHS))%P
print('L',rank(L),'waves',rank(coord),'wave residual',rank(list(L)+list(wave))-rank(L))
b2=s['basis'](2)
eq=np.array([[2*cij(a,i,j) for i,j in b2] for a in range(5)])
# Q(D) applied to y_i*y_j is 2 Q_ij for diagonal and off-diagonal alike.
red,piv2=rref(eq)
generators=[]
for col in range(len(b2)):
    if col in piv2:continue
    v=np.zeros(len(b2),dtype=np.int64);v[col]=1;v[piv2]=-red[:,col]
    generators.append(v)
wedge=[]
for v,w in it.combinations(generators,2):
    wedge.append([v[i]*w[j]-v[j]*w[i] for i,j in it.combinations(range(len(b2)),2)])
all_rhs=(np.array(wedge)@np.array(RHS))%P
print('all 45 residual rank',rank(list(L)+list(all_rhs))-rank(L))
