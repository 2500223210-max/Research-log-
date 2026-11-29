# The first universal metric relation for threefolds in five-space has order seven

Team 20261129-2050-6f8bf0bb. New fixed-point algebraic calculation, awaiting independent review. Remote main observed on entering this stage: 016430859ba7373ca09310c2c6687a87ad845f80. This result concerns the first order at which a **nonzero polynomial identity** among the ordinary fixed-source metric jet coordinates exists. It does not by itself identify the least order of a complete rigidity test or give an expanded formula for such an identity.

At an interior marked point of a smooth three-manifold put q=5, r=2, and write Φ_K for the polynomial map from (K+1)-jets of all five-component maps to K-jets of symmetric 3×3 metrics, Φ_K(f)=(df)ᵗdf. Use b_j=binom(j+3,3), d_j=binom(j+2,2). The ambient dimensions are 5b_{K+1} and 6b_K. The table gives the **generic characteristic-zero rank**, not just a numerical prediction. The modular witnesses by themselves give only the indicated lower bounds. The proof below supplies matching upper bounds. All genericity statements in this note are at a fixed point, with fixed parametrization; comparison maps and proximity are not used. Compactness and connectedness play no role.

| Metric order K | Input dimension | Metric coordinates | Rank witnessed over F₁₀₀₉ | Generic rank over R or C | Generic image codimension |
|---:|---:|---:|---:|---:|---:|
| 2 | 100 | 60 | 60 | 60 | 0 |
| 3 | 175 | 120 | 120 | 120 | 0 |
| 4 | 280 | 210 | 210 | 210 | 0 |
| 5 | 420 | 336 | 336 | 336 | 0 |
| 6 | 600 | 504 | 504 | 504 | 0 |
| 7 | 825 | 720 | 714 | 714 | 6 |
| 8 | 1100 | 990 | 969 | 969 | 21 |

## Kernel bound at orders seven and eight

At an immersion point an ambient rigid motion and a change of source coordinates put f in Monge form (x,F¹,F²), with f(0)=0, dF(0)=0. These changes preserve the rank of Φ_K at the point under consideration: fix the chosen transformations and apply the chain rule to the whole jet map, which is equivariant under source coordinate changes. A perturbation (a,v) has tangential and vertical parts with respectively three and two components. Write α_i=a_i+Σ_A v_A ∂_i F^A. Direct differentiation gives

    (dΦ_K)_(ij) = ∂_iα_j + ∂_jα_i − 2 Σ_A v_A ∂_ij F^A  modulo degree >K.

An arbitrary smooth representative can be chosen when forming α; below v vanishes to order K. The following independent subspaces lie in the complexified kernel.

* The 15 infinitesimal ambient Euclidean motions. Their jets through order two are independent whenever df_i and f_ij span five-space, an open dense condition.
* All purely vertical homogeneous perturbations of degree K+1, of dimension 2d_{K+1}. Since dF(0)=0 their ordinary differentiated metric terms start above order K.
* Six additional directions with vertical part of degree K, on a dense open set of Hessian pencils. To see this, put H_A=Hess F^A(0). Over C a general pair of symmetric ternary matrices has one nonsingular member, and H₁⁻¹H₂ has three distinct eigenvalues. These conditions are open, witnessed by the identity and a diagonal matrix with three distinct entries. The eigenlines are mutually orthogonal for H₁; because they span and H₁ is nonsingular, each eigenline is nonisotropic. Thus by congruence the pencil diagonalizes with H₁=I. Its three singular members H_c=c₁H₁+c₂H₂ each have rank two and factor as L⊙M, where L,M are two distinct complex linear forms and ⊙ means the symmetrized tensor product. The six factors from these three members are projectively distinct: in these coordinates each pair has precisely two nonzero coordinates, and a different pair uses a different pair of coordinates. For each choice of a factor L choose v_A=c_A L^K and α=L^{K+1}M/(K+1), with M viewed as a constant covector in the latter expression. The symmetric gradient cancels 2L^K H_c through degree K. This produces a legal map variation by the displayed change of variables. The six scalar powers L^K are independent for K≥5: for each of the six points in projective covector space, a product of five linear functionals separates that point from the other five; if needed multiply it by a further power of a functional nonvanishing there. Pairing with these homogeneous degree-K polynomials isolates each coefficient. Since each c is nonzero, the six vector-valued vertical parts are also independent.

The last two groups start above order two for K≥5 and are distinguished by their degree-K vertical parts. They have zero intersection with the first group by the spanning condition. Working over C gives the same rank bound for real matrices. Consequently the generic rank is at most 5b_{K+1}−2d_{K+1}−15−6 at K=7,8, respectively 714 and 969. For K≤6 the target dimension suffices.

## Reproducible lower bounds

Below is the complete direct-Jacobian computation in Python 3 with NumPy. No random library, tolerance, division in floating point, precomputed matrix file or external input is needed. The three horizontal components equal x₁,x₂,x₃; the two vertical components have pseudorandom integral Taylor **polynomial coefficients** through order K+1 and no affine part. Each order has its own explicitly generated witness. The differential entry for f^a_u x^u and a trial variation x^v in component a is (u_i v_j+u_j v_i) f^a_u in degree u+v−e_i−e_j. Reducing the resulting integer matrix modulo 1009 and observing a rank R guarantees a nonzero R-minor over the integers. All arithmetic in elimination fits comfortably in signed 64-bit integers at these sizes. The same matrix can be built in ordinary derivative coordinates by invertible diagonal factorial rescaling.

```python
from itertools import combinations_with_replacement
from math import comb
import numpy as np

prime = 1009
pairs = list(combinations_with_replacement(range(3), 2))

def monomials(K):
    return [(i,j,d-i-j) for d in range(K+1)
            for i in range(d+1) for j in range(d-i+1)]

def matrix(K, seed=1729):
    rows = monomials(K)
    cols = monomials(K+1)
    pos = {v:i for i,v in enumerate(rows)}
    A = np.zeros((6*len(rows),5*len(cols)),dtype=np.int64)
    for a in range(5):
        coeff = []
        for u in cols:
            if a < 3:
                f = int(sum(u)==1 and u[a]==1)
            else:
                seed = (1664525*seed+1013904223) % (2**32)
                f = seed%prime if sum(u)>=2 else 0
            if f:
                coeff.append((u,f))
        for j,v in enumerate(cols):
            for u,f in coeff:
                if sum(u)+sum(v)>K+2:
                    continue
                for h,(i,l) in enumerate(pairs):
                    c = (u[i]*v[l]+u[l]*v[i])*f
                    if c:
                        w = [u[k]+v[k] for k in range(3)]
                        w[i]-=1
                        w[l]-=1
                        A[h*len(rows)+pos[tuple(w)],a*len(cols)+j]+=c
    return A%prime

def rank(A):
    i = 0
    for j in range(A.shape[1]):
        cand = np.flatnonzero(A[i:,j])
        if not len(cand):
            continue
        h=i+cand[0]
        A[[i,h]]=A[[h,i]]
        row=A[i,j:]*pow(int(A[i,j]),-1,prime)%prime
        A[i+1:,j:]=(A[i+1:,j:]-A[i+1:,j,None]*row)%prime
        i+=1
        if i==A.shape[0]:
            break
    return i

if __name__=='__main__':
    for k in range(2,9):
        r=rank(matrix(k))
        print(k,r,6*comb(k+3,3)-r,flush=True)
```

Its printed triples (K, rank, codimension) are (2,60,0), (3,120,0), (4,210,0), (5,336,0), (6,504,0), (7,714,6), (8,969,21). An additional scratch check, not needed for certification by the direct program, obtained the same ranks after removing symmetric gradients and computing the polarized Hessian cofactor matrix instead.

In characteristic zero the generic Jacobian rank of a polynomial map equals the transcendence degree of its output coordinate functions. The full rank at K=6 also implies full rank after projection to each lower order. Thus no nonzero universal metric polynomial relation exists at orders at most six; at order seven the prime ideal of the irreducible image closure has height six. In particular a nonzero universal relation first exists at order seven. At a generic attained smooth image point there are six independent conormal directions; this does not assert that six specified polynomials generate the whole global ideal.

For the proof based on one universal relation, this replaces the general sufficient K=n²−1=8 by the exact value 7 in (n,q)=(3,5). Thus this use of the relation needs an 8-jet of f to test the principal coefficient, while saying nothing about optimal orders for the entire space of possible rigidity arguments.
