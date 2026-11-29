---
fact_id: d6a1ebbf6de4e889
problem_id: gromov_generic_local_rigidity
author: xhigh3
predecessors: [46dafb510242359c, 05c8cf7de3038a1d, a2505ed5cacdc0a0, 490d61d9329ff7c7]
glossary_introduces:
  A_lin: the nonempty finite Monge-jet Zariski-open locus forcing every triangular Gauss history to have same-span initial variation
  D_j: the j-th infinitesimal variation of the symmetrized extrinsic jet J_j
  E_(q-1): the vector space of compatible triangular histories through order q-1
  I: the incidence of a transverse lower history with a fresh J_q for which the order-q equation is solvable
  J_j: the fully symmetrized j-th covariant derivative of the second fundamental form at the base point
  M(theta): the finite matrix of triangular linearized Gauss-history equations at the immersion jet theta
  P_q: the affine vector space W tensor Sym^(q+2)(V^*) of fresh order-q extrinsic jets
  S_H: the same-span subspace {A composed with H:A in End(W)}
  Y: the projective locus of compatible lower-history lines whose initial variation is transverse to S_H
  b_m: the stated upper bound for the dimension of compatible histories through order m
  c_j: the binomial rank lower bound dim Sym^(j-e)(V)
  e_H: the quotient evaluation sending a history to the class of D_0 modulo S_H
  q: the finite high order selected so fresh transverse rank exceeds all lower-history dimensions
external_refs: []
---

## statement
Let n and C be integers with n>=2 and C>=1, put p:=n(n+1)/2 and r:=p-n-C, and assume r>=1. Let V=R^n and let W=R^r with its Euclidean inner product. For a Monge immersion germ f_F:(V,0)->V direct_sum W, f_F(x)=(x,F(x)), F(0)=0 and dF(0)=0, put H:=h_0 and J_j:=Sym(D^j h)_0 in W tensor Sym^(j+2)(V^*) for j>=1. For every j>=0 let gamma_H^(j):W tensor Sym^(j+2)(V^*)->K(V) tensor Sym^j(V^*) be the order-j polarized prolonged-Gauss map, where K(V) is the space of algebraic curvature tensors.

There are an integer q>=1 and a nonempty real Zariski-open subset A_lin of the Monge (q+2)-jet space with the following property. For every base jet in A_lin, if tensors D_j in W tensor Sym^(j+2)(V^*), 0<=j<=q, satisfy the linearized triangular Gauss-history equations
0=2 gamma_H^(0)(D_0),
0=2 gamma_H^(j)(D_j)+2 gamma_(D_0)^(j)(J_j)+dPhi_j(D_0,...,D_(j-1)) for 1<=j<=q,
where Phi_j is the universal lower-jet polynomial in the triangular differentiated Gauss identity, then D_0=A composed with H for a unique A in End(W).

Consequently, let f:M^n->R^(n+r) be a smooth immersion on an open set O whose normalized (q+2)-jet belongs to the coordinate-invariant saturation of A_lin at every point. Then the associated normal-valued symmetric tensor beta of every infinitesimal bending of f has the same-span form beta=a composed with h for a unique smooth normal-bundle endomorphism field a.

## proof
We use verified facts 46dafb510242359c, 05c8cf7de3038a1d, and a2505ed5cacdc0a0.

1. Generic reference forms and growth of lower histories.
Complexify V and W. Since r=n(n-1)/2-C is strictly less than n(n-1)/2, verified fact 46dafb510242359c supplies an integer e and a nonempty complex Zariski-open set of reference forms H such that, for every B in W tensor Sym^2(V^*),
P_H^(e) is contained in P_B^(e)
if and only if B=A composed with H for a unique A in End(W). Here P_H^(j)=ker(Phi_H^(j)), and Phi_H^(j) is the transpose of gamma_H^(j), after using the normal bilinear form to identify W with W^*.

Let S_H={A composed with H:A in End(W)}. If B is not in S_H, choose z in P_H^(e) with Phi_B^(e)(z) nonzero. For j>=e and every t in Sym^(j-e)(V), the module identities give t z in P_H^(j) and
Phi_B^(j)(t z)=t Phi_B^(e)(z).
The symmetric algebra Sym(V) is an integral domain, so multiplication by each of the two nonzero vector-valued polynomials z and Phi_B^(e)(z) is injective. Therefore
rank(Phi_B^(j)|P_H^(j))>=c_j:=dim Sym^(j-e)(V)=binomial(n+j-e-1,n-1)
for every B not in S_H. This is the complex version of the rank-growth argument recorded over the real numbers in verified fact 490d61d9329ff7c7; it has been derived here directly from fact 46dafb510242359c.

Shrink the reference-form open so that H is also BBG-general. Verified fact 05c8cf7de3038a1d identifies the support of the BBG cokernel sheaf with the characteristic variety. Fact cc43163824c377fb, which is a predecessor of 05c8cf7de3038a1d, gives its dimension as
d=max{-1,n-C-2}.
If d>=0, the Hilbert-polynomial argument in facts 05c8cf7de3038a1d and 25bf2b5f917995c9 gives
dim ker(gamma_H^(j))=O(j^d).
If d=-1, the cokernel sheaf has empty support, hence the finitely generated graded cokernel module has finite length and ker(gamma_H^(j))=0 for all sufficiently large j. Thus in every case
b_m:=dim(W tensor Sym^2(V^*))+sum_(j=1)^m dim ker(gamma_H^(j))
is O(m^(n-C-1)) when C<=n-2 and is O(1) when C>=n-1. In particular b_m=O(m^(n-2)), while c_m has positive leading growth of degree n-1. Choose q>=e so large that c_q>b_(q-1).

Fix H and generic lower base jets J_1,...,J_(q-1). Let E_(q-1) be the vector space of histories (D_0,...,D_(q-1)) satisfying the triangular equations through order q-1. Verified fact a2505ed5cacdc0a0 says that, after lower D's are fixed, the possible D_j form either the empty set or an affine translate of ker(gamma_H^(j)). Because all equations are homogeneous linear in the entire history, truncation E_j->E_(j-1) has every fiber either empty or a translate of that kernel. Starting with D_0 in the fixed finite-dimensional space W tensor Sym^2(V^*) gives
dim E_(q-1)<=b_(q-1).

2. The fresh order-q incidence eliminates every transverse D_0.
Work over the algebraic closure of the fraction field of the parameter ring generated by H,J_1,...,J_(q-1), localized to the generic locus of Step 1. Let P_q=W tensor Sym^(q+2)(V^*) be the affine space of the fresh base jet J_q. In the projective space P(E_(q-1)), let Y be the open subset of history lines whose D_0 does not belong to S_H. Its dimension is at most b_(q-1)-1.

Fix a history line represented by z=(D_0,...,D_(q-1)) in Y. By fact a2505ed5cacdc0a0, the order-q equation is solvable for D_q exactly when
2 gamma_(D_0)^(q)(J_q)+dPhi_q(D_0,...,D_(q-1))
belongs to im(gamma_H^(q)).
After passage to coker(gamma_H^(q)), this is an affine linear condition on J_q. The transpose of its linear part is, up to the nonzero scalar 2,
Phi_(D_0)^(q)|P_H^(q).
Step 1 shows that this map has rank at least c_q because D_0 is not in S_H. Therefore the allowed J_q form either the empty set or an affine subspace of P_q of codimension at least c_q.

Let I be the incidence of pairs (z,J_q) with z in Y for which the order-q equation is solvable. The fiber-dimension inequality gives
dim I<=dim P_q+dim Y-c_q
<=dim P_q+b_(q-1)-1-c_q
<dim P_q.
Consequently the projection of I to P_q is not Zariski dense. Since verified fact a2505ed5cacdc0a0 says that the fresh Monge Taylor coefficient of degree q+2 realizes J_q arbitrarily and independently of all lower jets, the algebraically independent generic J_q lies outside this projection. Hence, over the full generic Monge-jet fraction field through order q+2, every triangular history through order q has D_0 in S_H.

3. Descent to a nonempty real Zariski-open rank-minor locus.
On a parameter chart where H is surjective, the map End(W)->W tensor Sym^2(V^*), A maps to A composed with H, is injective. After localizing one nonzero minor, its images S_H form an algebraic vector subbundle and admit an algebraic quotient frame. In such a frame write the finite triangular history equations through q as
M(theta)D=0
and write e_H(D) for the quotient class of D_0 modulo S_H. Step 2 says, over the complex generic fraction field,
ker M is contained in ker e_H.
Equivalently every row of e_H belongs to the row span of M. Let a be the generic rank of M and choose a nonzero a by a minor Delta. All (a+1)-minors of the appended matrix [M;e_H] vanish identically over the fraction field and hence after clearing the localization denominators. On the principal open where Delta and those denominators are nonzero, rank M=a=rank[M;e_H], so ker M is contained in ker e_H at every point. This is a nonempty complex Zariski-open subset.

All equations and chosen minors are defined over the real numbers. Intersect the open with its complex conjugate. Real Monge jet space is Zariski dense in its complexification, so the resulting conjugation-invariant nonempty open contains real points and defines a nonempty real Zariski-open set A_lin. The triangular Monge formula in fact a2505ed5cacdc0a0 shows that this is an open subset of actual raw immersion jets, not merely of abstract extrinsic tuples. This proves the first conclusion.

4. Identification with the associated bending tensor.
Let v be an infinitesimal bending and put f_t=f+t v. Verified fact a2505ed5cacdc0a0 gives, after any smooth orthogonal identification iota_t of the normal spaces with the original normal space, a history D_0,...,D_q satisfying all triangular equations. Thus D_0=A composed with h at every point of an immersion whose jets lie in A_lin.

We compare D_0 with the associated tensor beta. Fix a point and tangent fields X,Y with nabla_XY=0 at that point. For eta in the original normal fiber put eta_t=iota_t^(-1)eta. Since eta_t is normal to f_t,
< iota_t h_t(X,Y),eta>=<widetilde_nabla_X df_t(Y),eta_t>.
Differentiate at t=0. If L(Y)=widetilde_nabla_Y v, the first differentiated term is <widetilde_nabla_X L(Y),eta>=<beta(X,Y),eta>, by the definition of the associated tensor and the choice nabla_XY=0. Let u eta be the normal component of d eta_t/dt at zero. Differentiating preservation of the normal inner product shows u^*=-u. The second differentiated term is <h(X,Y),u eta>=<-u h(X,Y),eta>. Therefore
D_0=beta-u composed with h.
A different orthogonal normal identification changes u and D_0 by the same skew same-span term, in agreement with fact a2505ed5cacdc0a0. Hence D_0 belongs to End(W) composed with h if and only if beta does. We obtain beta=a composed with h pointwise.

Surjectivity of h makes a unique. It is smooth: locally choose a smooth right inverse rho of the surjective bundle map h:S^2(TM)->E, and set a=beta composed with rho. This is independent of rho because beta vanishes on ker h when beta=a composed with h, and both beta and rho are smooth. Thus every infinitesimal bending is same-span on O, proving the consequence.

## intuition
A transverse initial variation acts nontrivially on one bounded-degree BBG kernel element, and polynomial multiplication makes its fresh order-q constraint grow like q^(n-1). All lower compatible histories grow only like q^(n-C-1). A single sufficiently high independently realizable second-fundamental-form jet therefore avoids every transverse history at once. Generic row-space descent converts this incidence separation into a finite rank-minor condition on actual immersion jets.
