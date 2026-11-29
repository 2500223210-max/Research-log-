---
fact_id: 3a39bf0ccae8ffd5
problem_id: gromov_generic_local_rigidity
author: xhigh2
predecessors: [fc8b97e91e549f87]
glossary_introduces:
  B_{R_h}: The cyclic algebraic Ricci–Bianchi map defined in the statement.
  C>=0: The assumption that C is a nonnegative integer.
  C_h: The pointwise W-valued Codazzi map defined in the statement.
  R_h: The algebraic normal-curvature two-form determined by h through the Ricci commutator formula in the statement.
  T_c: The W-valued trilinear tensor c_Xh(Y,Z).
  c_X: The endomorphism c evaluated on X.
  c_XR_h(Y,Z): The composition of c_X after R_h(Y,Z).
  c_X^*: The adjoint of c_X.
  c_Xh(Y,Z): The vector obtained by applying c_X to h(Y,Z).
  c_Yh(X,Z): The vector obtained by applying c_Y to h(X,Z).
  sum_cyc: The sum over cyclic permutations of X,Y,Z.
external_refs: []
---

## statement
Let T and W be finite-dimensional real inner-product spaces, let h:S^2T->W be a symmetric bilinear map, and define the shape operator A_eta by <A_eta X,Y>=<h(X,Y),eta>. Define the algebraic normal curvature R_h by <R_h(Y,Z)eta,xi>=<[A_eta,A_xi]Y,Z>. For c in T^* tensor End(W), define C_h(c)(X,Y,Z):=c_Xh(Y,Z)-c_Yh(X,Z) and B_{R_h}(c)(X,Y,Z):=sum_cyc [c_XR_h(Y,Z)+R_h(Y,Z)c_X^*]. Then ker(C_h) is contained in ker(B_{R_h}). Consequently the joint map c maps to (C_h(c),B_{R_h}(c)) is injective if and only if C_h itself is injective. In particular, suppose h is surjective, put n:=dim T>=1 and p:=n(n+1)/2, and let r:=dim W=p-n-C for an integer C>=0. If (n-1)(n-2)>6C, then the joint map is not injective.

## proof
Assume C_h(c)=0 and define the W-valued trilinear tensor T_c by T_c(X,Y,Z):=c_Xh(Y,Z). The equation C_h(c)=0 makes T_c symmetric in X,Y, while symmetry of h makes it symmetric in Y,Z. These two transpositions generate all permutations of three letters, so T_c is totally symmetric.

Choose an orthonormal basis (e_i) of T. From the definition of R_h,
<R_h(Y,Z)eta,xi>=sum_i [<h(Y,e_i),xi><h(e_i,Z),eta>-<h(Y,e_i),eta><h(e_i,Z),xi>].
For one cyclic summand of B_{R_h}(c), adjointness and this formula give
<c_XR_h(Y,Z)eta+R_h(Y,Z)c_X^*eta,xi>
=sum_i [<T_c(X,Y,e_i),xi><h(e_i,Z),eta>-<h(Y,e_i),eta><T_c(X,e_i,Z),xi>+<h(Y,e_i),xi><T_c(X,e_i,Z),eta>-<T_c(X,Y,e_i),eta><h(e_i,Z),xi>].

Now sum cyclically over (X,Y,Z). For each i, the cyclic sum of the first displayed term is
<T_c(X,Y,e_i),xi><h(e_i,Z),eta>+<T_c(Y,Z,e_i),xi><h(e_i,X),eta>+<T_c(Z,X,e_i),xi><h(e_i,Y),eta>.
By total symmetry of T_c and symmetry of h, this is exactly the negative of the cyclic sum of the second displayed term after the latter's minus sign is included. Likewise, the cyclic sum of the third term is exactly the negative of the cyclic sum of the fourth term. Thus the pairing of B_{R_h}(c)(X,Y,Z) with arbitrary eta and xi is zero. Nondegeneracy of the inner product on W gives B_{R_h}(c)=0. Therefore ker(C_h) is contained in ker(B_{R_h}), and the asserted equivalence of injectivity follows.

For the final claim, verified fact fc8b97e91e549f87 applies to a surjective h and states that the W-valued Codazzi map C_h has kernel naturally isomorphic to W tensor ker(c_h), with dim ker(c_h)>=n((n-1)(n-2)-6C)/6 when r=p-n-C. Because n>=1 and the displayed strict inequality holds, this lower bound is positive, so ker(C_h) is nonzero. Since it is contained in the kernel of the joint map, the joint map is not injective.

## intuition
The first Bianchi prolongation looks like a new lower-order equation, but the Ricci curvature itself is built quadratically from h. Once Codazzi makes c_Xh(Y,Z) symmetric in all three tangent slots, the cyclic Ricci expression is a polarization identity and cancels. Thus this prolongation carries no new rank beyond Codazzi.
