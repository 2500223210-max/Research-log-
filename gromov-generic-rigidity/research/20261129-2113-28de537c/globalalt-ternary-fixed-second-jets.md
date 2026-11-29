# Moving the normal Hessian span in the ordinary ternary metric fiber through order six

For a generic 3→5 graph the dimensions of the moving normal Hessian **plane** in a local fixed complete metric-jet fiber, through successive metric orders 2,3,4,5,6, are **5,4,4,4,3**. The sixth metric layer adds a second effective restriction on the original five-dimensional family. All statements concern ordinary finite jets and a neighborhood of the given generic point.

Normalize the value and first derivative, fixing the horizontal tangent. The metric one-jet determines the tangential Hessian uniquely by the Christoffel formula. For metric order m, keep all three horizontal variation polynomials of degrees 2 through m+1, and both vertical ones of degrees 2 through m. The omitted degree m+1 vertical terms are an unconstrained fiber factor. Distinguish three matrices: full, fixed individual normal Hessians (delete twelve normal quadratic coefficients), and fixed normal span (restore just the four directions obtained by applying a constant 2 by 2 matrix to the normal quadratic pair). There are no tangential metric gauges in the output: all six components in all degrees 1 through m are included. The reference graph is the same in every computation.

| m | matrix size | full rank | fixed individual Hessians | fixed span | moving Hessians | moving plane |
|---|---|---:|---:|---:|---:|---:|
| 2 | 54 × 60 | 54 | 48 | 51 | 6 | 5 |
| 3 | 114 × 125 | 114 | 107 | 110 | 5 | 4 |
| 4 | 204 × 218 | 204 | 197 | 200 | 5 | 4 |
| 5 | 330 × 344 | 330 | 323 | 326 | 5 | 4 |
| 6 | 498 × 508 | 498 | 490 | 493 | 4 | 3 |

To obtain the last two columns, subtract the differential rank loss from respectively 12 independent normal Hessian coefficients or 8 Grassmann coordinates. The constant-rank theorem for the metric map and its pairing with the Hessian or Grassmann projection identifies these numbers with the dimensions of the actual local projected fibers. No new independent normal plane is supplied at higher layers. After fixing the metric 1-jet, fixing individual normal Hessians indeed fixes the complete ordinary 2-jet in this slice.

**Upper bounds making the modular calculation exact.** At m=2 the fixed-individual matrix has only 48 columns. At m=3 the fixed-individual symbol in top degree has a universal cokernel of dimension at least one, produced by the ternary cubic maximal minors of the 3×4 symbol matrix for the Hessian annihilator. This costs one additional rank beyond the six lost Gauss outputs in degree 2: block triangularity gives fixed rank at most 48+60−1=107, since at degree 2 the fixed matrix already has trivial kernel. The cubic cofactor is nonzero generically (four independent directional squares in general position suffice); the rank bounds are needed only on this dense open. The Hessian-projection dimensions through orders 4 and 5 cannot exceed the one at order 3 by truncation, giving the listed bounds for the fixed ranks on the full-rank open. At m=6 the degree-seven horizontal and degree-six normal top variations alone have at least

$$
 3\binom92+2\binom82-6\binom82+\binom52=6
$$

kernel dimensions. Indeed the ten cubic multiples of the nonzero cubic cofactor are independent degree-six cokernel elements; their matrix coefficients annihilate both homogeneous symmetric gradients and quadratic normal rows modulo those gradients. The latter identification is the product rule moving the derivative from the varying normal component to the fixed quadratic graph height. This is a bound within the fixed-individual matrix, so its rank is at most 496−6=490. For every order the fixed-span enlargement adds at most three ranks because one skew normal rotation can be compensated by the same rotation of every higher normal coefficient and is in the kernel. This gives matching upper bounds throughout.

**Independent integer witness.** The following code takes ordinary monomial derivatives and forms the direct polarized metric product, with a different polynomial graph and prime from the concurrent graph-strain computation. In particular a differing degree-j normal coefficient is multiplied throughout by the same fixed graph polynomial. The numerical outputs are the three rank columns above. All ranks are witnessed by nonzero minors modulo 101 and hence over the reals. A graph chart can represent any ordinary immersion jet after a common source coordinate change and target normalization. In passing from graph representatives to ordinary jets, the paired metric and Hessian-plane projections undergo the same invertible coordinate transformation at both ends.

```python
from itertools import combinations_with_replacement
from math import comb
import numpy as np
p=101
def mon(d):
 return [(i,j,d-i-j) for i in range(d+1) for j in range(d+1-i)]
def rank(A):
 A=A.copy()%p
 k=0
 for c in range(A.shape[1]):
  ix=np.flatnonzero(A[k:,c])
  if len(ix)==0:continue
  s=k+ix[0];A[[s,k]]=A[[k,s]]
  X=A[k+1:,c:c+1]*pow(int(A[k,c]),-1,p)%p
  A[k+1:,c:]=(A[k+1:,c:]-X*A[k,c:])%p
  k+=1
  if k==len(A):break
 return k
state=71
f=[{}, {}, {}, {}, {}]
for a in range(3):
 b=[0]*3;b[a]=1;f[a][tuple(b)]=1
for a in (3,4):
 for d in range(2,7):
  for b in mon(d):
   state=(48271*state)%2147483647
   f[a][b]=state%p
for m in range(2,7):
 rows=[(i,j,b) for d in range(1,m+1) for b in mon(d) for i,j in combinations_with_replacement(range(3),2)]
 R={x:i for i,x in enumerate(rows)}
 cols=[(a,b) for a in range(5) for d in range(2,m+1+(a<3)) for b in mon(d)]
 M=np.zeros((len(rows),len(cols)),dtype=np.int64)
 for k,(a,b) in enumerate(cols):
  for c,v in f[a].items():
   if sum(b)+sum(c)-2>m:continue
   for i in range(3):
    for j in range(i,3):
     w=(b[i]*c[j]+b[j]*c[i])*v
     if w:
      t=[b[l]+c[l] for l in range(3)];t[i]-=1;t[j]-=1
      M[R[i,j,tuple(t)],k]+=w
 fixed=[l for l,(a,b) in enumerate(cols) if a<3 or sum(b)>2]
 G=[M[:,l] for l in fixed]
 for a in (3,4):
  for z in (3,4):
   G.append(sum(v*M[:,cols.index((a,b))] for b,v in f[z].items() if sum(b)==2))
 print(m,M.shape,rank(M),rank(M[:,fixed]),rank(np.column_stack(G)),flush=True)
```
