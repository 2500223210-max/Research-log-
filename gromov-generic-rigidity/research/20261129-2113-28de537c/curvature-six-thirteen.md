# The exact ordinary local seed order for six-manifolds in Euclidean thirteen-space is three

Let \(H\) be the seven-dimensional subspace of scalar normal forms at a general marked second jet, \(E=\operatorname{Sym}^2 V^*\), \(\dim V=6\). The ordinary Gauss fiber of real rank-at-most-seven Grams has generic dimension at most 21, and has real dimension 21 near a general positive rank-seven first Gram. Indeed the space of such Grams has dimension \(7\cdot21-21=126\); the algebraic curvature space has dimension 105 and the Gauss derivative is surjective at the witness below. Noncongruent second-order pairs are realized by actual cubic isometric germs as in cubic-realization-of-gauss-pairs.md. Thus a generic ordinary two-jet condition cannot suffice.

Let \(\mathcal T_H\) be the homogeneous degree-three strain stress space from curvature-positive-dimensional-branches.md. For a subspace \(A\subset E/H\) set
$$
 d_H(A)=\operatorname{rank}\bigl(\mathcal T_H\longrightarrow\operatorname{Hom}(A,P_3),\quad T\longmapsto([b]\longmapsto\langle b,T(\xi)\rangle)\bigr).
$$
For a basis of A the outputs are tuples of scalar cubics obtained from the same stress T. Thus the matrices of these contractions stack vertically. Each contraction is independent of the lift of b. By homogeneous strain/curvature duality, this is the amount by which adjoining the normal forms of A increases the dimension of the attainable \(\nabla R\) image beyond that of H. The latter is maximal at a general first Hessian, so at a fixed comparison Gram with span \(K\), the space of compatible first normal cubics has codimension at least \(d_H((K+H)/H)\). This estimate applies to every real Gram competitor, including deficient ranks, by choosing real factors on the rank charts. The map \(H\mapsto\mathcal T_H\) is a vector bundle on its minimum-dimension locus.

## Distinguishing a low-dimensional locus rather than all directions

At general H the following three inequalities hold:

1. Every line \(A\subset E/H\) satisfies \(d_H(A)\ge18\).
2. The lines satisfying \(d_H(A)\le21\) form a projective set of dimension at most three.
3. Every two-dimensional subspace \(A\subset E/H\) satisfies \(d_H(A)\ge22\).

The last section verifies these on one minimum-stress-dimension model. The incidence conditions of low rank are determinantal closed on the projective and Grassmann bundles; projection is proper and fiber dimension upper semicontinuous. Thus the statements transfer from the witness to a nonempty complex Zariski open. Also assume at the first point that Gauss is injective on Grams supported on H, an independent open condition witnessed by taking seven coordinate edges of a bipartite graph (its annihilator times the full quadratic space covers all quartics). This last condition need not be verified for the weight model itself.

If \(K\subset H\), there is no distinct normal Gram. If \(d_H((K+H)/H)\ge22\), the whole family of these competitors costs at most 21 parameters, and its attainable cubics miss a general first cubic. In the remaining case \(K+H=W\) has dimension eight and the possible \(W/H\) vary in dimension at most three. For fixed W all differences of Gauss-equivalent Grams supported on W belong to \(\operatorname{Sym}^2 W\cap\operatorname{Sym}^4 V^*\). This space has dimension at most eight: choose \(\lambda\in E^*\) killing H but nonzero on W. Evaluation \(T\mapsto T(\lambda,\cdot)\in W\) is injective because its kernel has support in \(W\cap\ker\lambda=H\), where the fully symmetric subspace is zero. Therefore all low-direction competitor Grams together cost at most \(3+8=11\) dimensions, whereas their cubic deficiency is at least 18. They too miss a general first marked cubic. This argument uses distinct Gram tensors as parameters, so orthogonal normal changes do not add parameters. Real semialgebraic dimension or the rank-chart argument of curvature-positive-dimensional-branches.md then gives an ordinary real Zariski-open sufficient condition. Since actual common-metric partners have the same \(R,\nabla R\), the full second Gram agrees throughout a good neighborhood; the five-slot argument aligns the immersions by one fixed ambient motion there.

## The integer-weight witness

Give coordinate \(x_i\) the integer weight \(i\) for \(0\le i\le5\). Use the seven normal Hessians (actual symmetric matrix entries)
$$
 (h_s)_{ij}=\mathbf1_{i+j=s}\,[1+(i+1)(j+2)(s+1)]\quad(i\le j,\quad 2\le s\le8),
$$
extending symmetrically. This real model is invariant as a space under the split diagonal one-parameter group. As in curvature-cubic-sample-model.md, divergence of a stress is eliminated by the incidence matrix on a single index multiset. The normal annihilation equations then split by the total integer weight. The degree-two stress dimension is zero, and the degree-three dimension is 28, the minimum permitted by the symbol dimensions (\(420-7\cdot56=28\)). The following ranks refer to scalar contraction on these 28 stresses.

The extreme weight spaces of \(E/H\), namely weights \(0,1,9,10\), are each one-dimensional. Their ranks are respectively \(18,21,21,18\). For their six unordered pairs, in the corresponding lexicographic order, the joint ranks are \(23,28,28,28,28,23\). The middle weight spaces at \(2,3,7,8\) are lines with ranks \(24,27,27,24\). At each of weights \(4,5,6\) the quotient has dimension two. Every nonzero direction there has rank at least 22 over the complex numbers. The arithmetic below checks this last assertion by two compressed determinants of size 22 with relatively prime finite-root polynomials and a separate check at infinity.

The three geometric inequalities follow. A torus-invariant nonempty projective closed set contains a fixed point, by taking the limit at zero of any orbit; likewise, on a Grassmannian the limiting subspace splits into its pure weight spaces. Thus the minimum rank on all directions is at least 18. The low-rank set is disjoint from the projectivized ten-dimensional direct sum of middle weight spaces, since an intersection would have a pure middle-weight fixed point. In the ambient projective thirteen-space its dimension is consequently at most three. A rank-at-most-21 two-plane would degenerate to such a two-plane splitting by weight. It cannot contain a middle-weight vector. It must then contain two of the four extreme lines, whose joint ranks rule it out.

## Reproducing the ranks

All calculations use the prime 101. Ordinary factorial-normalized cubic dual coefficients are indexed by a symmetric pair i,j and an ordinary monomial. For the two-dimensional pure weights omit the last pair in that weight when choosing representatives of the quotient. For a pencil \(C_0+t C_1\) of contraction matrices, compress left and right to square size 22 twice, compute the determinants as polynomials by interpolation at \(t=0,\ldots,22\), and take their gcd. The resulting nonzero constant gcds are \(52,2,89\) with the normalization below. Infinity has rank 28. Thus not all the degree-22 homogeneous minors have a common zero on the projective line even after scalar extension. The homogeneous no-common-zero condition and all needed lower ranks lift to characteristic zero by properness over the local ring at 101, or by the homogeneous resultant/Bezout identity on the two affine charts. The integral linear stress equations have the displayed minimum kernel dimension mod 101, so their chosen kernel vectors lift using unit pivot determinants before this transfer.

Run the following self-contained Python check (NumPy is used for the minor tests).
~~~python
from itertools import combinations_with_replacement as cwr
from collections import defaultdict
p=101
pairs=list(cwr(range(6),2))
def kernel(rows,cols):
    rows=[[u%p for u in row] for row in rows]
    piv=[]
    for j in range(cols):
        k=len(piv)
        i=next((z for z in range(k,len(rows)) if rows[z][j]),None)
        if i is None: continue
        rows[k],rows[i]=rows[i],rows[k]
        v=pow(rows[k][j],-1,p);rows[k]=[x*v%p for x in rows[k]]
        for z,row in enumerate(rows):
            if z!=k and row[j]:
                a=row[j];rows[z]=[(x-a*y)%p for x,y in zip(row,rows[k])]
        piv.append(j)
    ans=[]
    for j in range(cols):
        if j in piv: continue
        b=[0]*cols;b[j]=1
        for k,i in enumerate(piv):b[i]=-rows[k][j]%p
        ans.append(b)
    return ans
def test(m):
    mons=list(cwr(range(6),m))
    blocks=defaultdict(list)
    for A in cwr(range(6),m+2):
        slots=[]
        for i,j in pairs:
            a=list(A)
            if i not in a:continue
            a.remove(i)
            if j not in a:continue
            a.remove(j)
            slots.append((i,j,tuple(a)))
        eqs=[[int(i==u)+int(j==u) for i,j,a in slots] for u in set(A)]
        for v in kernel(eqs,len(slots)):
            blocks[sum(A)].append(list(zip(slots,v)))
    allst=[]
    for l in sorted(blocks):
        B=blocks[l];n=len(B)
        normal={(s,a):[0]*n for s in range(2,9) for a in mons if s+sum(a)==l}
        at_one={ij:[0]*n for ij in pairs}
        for z,terms in enumerate(B):
            for (i,j,a),coeff in terms:
                s=i+j
                if s in range(2,9):normal[s,a][z]+=coeff*(1+(i+1)*(j+2)*(s+1))
                at_one[i,j][z]+=coeff
        K=kernel(list(normal.values()),n)
        for v in K:
            stress={}
            for col,terms in zip(v,B):
                for entry,c in terms:stress[entry]=(stress.get(entry,0)+col*c)%p
            allst.append(stress)
    return allst
import numpy as np
from itertools import combinations
assert len(test(2)) == 0
S=test(3)
assert len(S) == 28
mons=list(cwr(range(6),3))
def C(ij):return np.array([[st.get((*ij,a),0) for st in S] for a in mons],dtype=np.int32)
def elim(A):
 A=A.copy()%101;idx=list(range(len(A)));piv=[];pivr=[]
 for j in range(A.shape[1]):
  k=len(piv);I=np.flatnonzero(A[k:,j])
  if not len(I):continue
  i=k+I[0];idx[k],idx[i]=idx[i],idx[k];A[[i,k]]=A[[k,i]];piv.append(j);pivr.append(idx[k])
  A[k]=A[k]*pow(int(A[k,j]),-1,101)%101;f=A[:,j].copy();f[k]=0;A=(A-f[:,None]*A[k])%101
  if len(piv)==len(A):break
 return pivr,piv
def det(A):
 A=A.copy()%101;v=1
 for j in range(len(A)):
  ix=np.flatnonzero(A[j:,j])
  if not len(ix):return 0
  i=j+ix[0]
  if i!=j:A[[i,j]]=A[[j,i]];v=-v
  d=int(A[j,j]);v=v*d%101
  A[j+1:,j:]=(A[j+1:,j:]-(A[j+1:,j:j+1]*pow(d,-1,101)%101)*A[j,j:])%101
 return v
def trim(a):
 while a and not a[-1]%101:a.pop()
 return [z%101 for z in a]
def gcd(a,b):
 a,b=trim(a),trim(b)
 while b:
  while len(a)>=len(b):
   v=a[-1]*pow(int(b[-1]),-1,101);off=len(a)-len(b)
   for j,z in enumerate(b):a[off+j]-=v*z
   a=trim(a)
  a,b=b,a
 return a
def interpol(vals):
 coef=[0]*len(vals); prod=[1]
 for i in range(len(vals)):
  val=sum(z*(i**j) for j,z in enumerate(coef))%101
  den=sum(z*(i**j) for j,z in enumerate(prod))%101
  c=(vals[i]-val)*pow(den,-1,101)%101
  for j,z in enumerate(prod):coef[j]=(coef[j]+c*z)%101
  prod=[(x-i*y)%101 for x,y in zip([0]+prod,prod+[0])]
 return trim(coef)
for ij in [(0,0),(0,1),(4,5),(5,5)]: print("extreme",ij,len(elim(C(ij))[0]))
for w in range(2,9):
 I=[ij for ij in pairs if sum(ij)==w][:-1]; U=C(I[0]);print(w,I,len(elim(U)[0]),end=' ')
 if len(I)==2:
  V=C(I[1]);G=[]
  rng=np.random.default_rng(w)
  for t in range(12):
   L=rng.integers(0,101,size=(22,56));R=rng.integers(0,101,size=(28,22))
   a=L@U@R%101;b=L@V@R%101
   F=interpol([det(a+j*b) for j in range(23)])
   G=gcd(G,F)
   if len(G)==1:break
  print('gcd',G,'directions tried',t+1,'inf',len(elim(V)[0]),end=' ')
 print()
for i,j in combinations([(0,0),(0,1),(4,5),(5,5)],2):
 print(i,j,len(elim(np.vstack([C(i),C(j)]))[0]))

~~~
