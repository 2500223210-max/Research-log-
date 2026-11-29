# Exact starting certificate for curvature recovery at codimension n−2

Author calculation, pending independent review. Fixed project baseline 3384830. At a marked tangent space V of dimension n, let E=Sym²V*, H⊂E the r=n−2 dimensional space of normal forms, and J=H^⊥⊂E*=Sym²V. The following checks establish the existence of real J with Sym²J→Sym⁴V surjective and with a nonsingular symmetric relation in the kernel, for every n=5 through 10. The n=5 row alone suffices to start the induction in jacobian-gauss-induction.md. The determinant convention below is for twice the bilinear matrix, eliminating factors of 1/2.

| n | dim J | quartic rows / rank | product columns | pivot minor mod 101 | doubled stress determinant mod 101 |
|---:|---:|---:|---:|---:|---:|
| 5 | 12 | 70 | 78 | 68 | 84 |
| 6 | 17 | 126 | 153 | 20 | 86 |
| 7 | 23 | 210 | 276 | 69 | 7 |
| 8 | 30 | 330 | 465 | 44 | 30 |
| 9 | 38 | 495 | 741 | 68 | 6 |
| 10 | 47 | 715 | 1128 | 13 | 7 |

**Exact lift.** Take integer quadratic generators given by the chart [I | C] on the lexicographically sorted quadratic monomials x_i x_j, i≤j. Fill the displayed tail C row by row with the deterministic stream below. Form the integer multiplication matrix A, with columns Q_a Q_b (a≤b). The first maximal independent set of columns mod 101 gives an invertible rational square matrix D with determinant a unit at 101. On all free columns choose integer coefficients by continuing the stream. Solve on the pivot columns over Q using D to make the product relation exact. The denominators are prime to 101; the resulting rational vector reduces precisely to the modular solution. The listed nonzero stress determinant therefore holds over Q and R. Squares of quadrics contribute twice their coefficient to the diagonal; an off-diagonal product contributes its coefficient symmetrically on both off-diagonal entries, hence this matrix represents twice the polynomial relation on the target J-coordinates. Full rank is independent of the harmless factor two.

**Reproducible code.** Python with NumPy, integer arithmetic and fixed prime 101. No random search is needed and all six rows use the first free-vector draw.

~~~python
import numpy as np
from itertools import combinations_with_replacement
from math import comb
import sys
p=101
def pivots(A):
 A=A.copy()%p; n,m=A.shape; i=0; cols=[]; sign=1; prod=1
 for j in range(m):
  if i==n:break
  nz=np.flatnonzero(A[i:,j])
  if not len(nz):continue
  k=i+nz[0]
  if k!=i:A[[i,k]]=A[[k,i]];sign=-sign
  z=int(A[i,j]);prod=prod*z%p
  A[i,j:]=A[i,j:]*pow(z,-1,p)%p
  if i+1<n:
   B=A[i+1:,j:]
   A[i+1:,j:]=(B-B[:,0,None]*A[i,j:])%p
  cols.append(j);i+=1
 return cols,sign*prod%p,A
def cert(n):
 mons=list(combinations_with_replacement(range(n),2))
 quart=list(combinations_with_replacement(range(n),4)); index={a:i for i,a in enumerate(quart)}
 N=len(mons);r=n-2;j=N-r; pair=list(combinations_with_replacement(range(j),2));P=np.array(pair)
 state=17
 def draw():
  nonlocal state
  state=48271*state%2147483647
  return state%p
 J=np.zeros((j,N),dtype=np.int64)
 J[:,0:j]=np.eye(j,dtype=np.int64)
 for a in range(j):
  for k in range(j,N): J[a,k]=draw()
 A=np.zeros((len(quart),len(pair)),dtype=np.int64)
 for a in range(N):
  for b in range(N):
   A[index[tuple(sorted(mons[a]+mons[b]))]]+=J[P[:,0],a]*J[P[:,1],b]
 pivot,det,R=pivots(A)
 if len(pivot)!=len(quart):return n,len(pivot),len(quart)
 free=sorted(set(range(len(pair)))-set(pivot))
 for run in range(5):
  v=np.zeros(len(pair),dtype=np.int64)
  for k in free:v[k]=draw()
  b=(-R[:,free]@v[free])%p
  for i in range(len(pivot)-1,-1,-1):
   v[pivot[i]]=b[i];b[:i]=(b[:i]-R[:i,pivot[i]]*b[i])%p
  assert not np.any((A@v)%p)
  S=np.zeros((j,j),dtype=np.int64)
  for k,(a,b) in enumerate(pair):
   S[a,b]+=v[k];S[b,a]+=v[k]
  pivS,dS,_=pivots(S)
  if len(pivS)==j:return n,j,len(quart),len(pair),det,run+1,dS
 return n,'no invertible'
if __name__=='__main__':
 for n in map(int,sys.argv[1:] or range(5,11)):print(cert(n),flush=True)
~~~

**Algebraic openness.** Keep the same pivot D and the same free coordinates as rational expressions on the basis chart for J. The conditions det D≠0 and det S≠0 are nonvanishings of explicit polynomials after clearing denominators. Thus each certified example establishes the property on a dense real polynomial open in that Grassmannian, or equivalently on the associated unrestricted full-row-rank tuples of normal Hessians on the dual chart. Furthermore Sym²J↠Sym⁴V implies J·Sym²V↠Sym⁴V, so the ordinary Gauss-on-normal-Gram map is injective there by the quartic criterion.
