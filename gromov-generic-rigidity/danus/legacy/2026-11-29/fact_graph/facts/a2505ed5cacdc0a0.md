---
fact_id: a2505ed5cacdc0a0
problem_id: gromov_generic_local_rigidity
author: high3
predecessors: [442fb933624bd538, 8eb8d93b9c43bcb9]
glossary_introduces:
  A: infinitesimal skew normal rotation arising from changing iota_t
  D: normal connection
  D_j: first variation of the transported tensor J_j(t)
  H: the value h_x
  J_j: fully symmetrized j-th covariant derivative of h at x
  K(T): space of algebraic curvature tensors on T
  K_j: symmetrized j-th covariant derivative of intrinsic curvature at x
  Phi_j: universal lower-extrinsic-jet polynomial in the triangular curvature identity
  Psi_j: universal lower Taylor-jet polynomial in the Monge formula
  T: tangent space T_xM
  W: normal fiber N_{f,x}M
  f: smooth Euclidean immersion
  f_t: the path f+t v
  gamma: symmetric bilinear polarization of the Euclidean Gauss quadratic
  gamma_H^(j): order-j prolonged polarized-Gauss map with one factor H
  h: second fundamental form
  iota_t: orthogonal identification from the normal fiber of f_t at x to W
  u: normal-valued Monge graph function
  v: infinitesimal bending field along f
  x: fixed source base point
external_refs: []
---

## statement
Let f:M^n→R^{n+r} be a smooth immersion, let x∈M, put T:=T_xM and W:=N_{f,x}M, and let h, D, and ∇ denote its second fundamental form, normal connection, and Levi-Civita connection. Put H:=h_x and J_j:=Sym((D,∇)^j h)_x∈W⊗S^{j+2}(T^*) for j≥0, where J_0=H and Sym is total symmetrization over the j derivative slots and the two h-slots. For W-valued symmetric two-tensors P,Q define the polarized Gauss tensor gamma(P,Q) by gamma(P,Q)(X,Y,Z,U)=1/2(⟨P(X,Z),Q(Y,U)⟩+⟨Q(X,Z),P(Y,U)⟩−⟨P(X,U),Q(Y,Z)⟩−⟨Q(X,U),P(Y,Z)⟩). Thus R_x=gamma(H,H). For j≥0 let gamma_H^(j):W⊗S^{j+2}(T^*)→S^j(T^*)⊗K(T) be its symmetrized order-j prolongation, obtained by inserting the j symmetric derivative slots of the input tensor and applying gamma(H,−) to the remaining two slots, where K(T) is the space of algebraic curvature tensors on T. Then, for every j≥1, there is a universal natural polynomial Phi_j, depending only on H,J_1,…,J_{j−1}, such that K_j:=Sym(∇^jR)_x=2 gamma_H^(j)(J_j)+Phi_j(H,J_1,…,J_{j−1}). One may take Phi_1=0.

Let v be an infinitesimal bending of f and set f_t=f+t v, so d/dt|_0(f_t^*g_Euc)=0. Choose any smooth orthogonal identifications iota_t:N_{f_t,x}M→W with iota_0=Id, form H_t and J_j(t) from f_t and transport their normal values by iota_t, and put D_j:=dJ_j(t)/dt|_0. Then D_0,D_1,… satisfy the necessary BBG formal equations 0=2 gamma_H^(0)(D_0) and, for every j≥1, 0=2 gamma_H^(j)(D_j)+2 gamma_{D_0}^(j)(J_j)+dPhi_j|_(H,J_1,…,J_{j−1})(D_0,D_1,…,D_{j−1}). Consequently, after H,J_1,…,J_j and D_0,…,D_{j−1} are fixed, the set of possible D_j satisfying the order-j equation is either empty or an affine translate of ker(gamma_H^(j)). No independent normal-connection-variation history is required: it is already contained in D_j. If another orthogonal identification is used, with infinitesimal normal rotation A∈so(W), then every D_j changes to D_j+A J_j, and the displayed equations remain valid.

Finally, in Monge coordinates F(y)=(y,u(y)) with u(0)=du(0)=0, one has J_j=D^{j+2}u(0)+Psi_j(D^2u(0),…,D^{j+1}u(0)) for a universal polynomial Psi_j. Hence the highest Taylor coefficient D^{j+2}u(0) freely realizes an arbitrary fresh value of J_j while all lower immersion jets, and therefore H,J_1,…,J_{j−1}, remain fixed.

## proof
1. Symmetrization of extrinsic derivatives. Let A_j denote the unsymmetrized j-th covariant derivative (D,∇)^j h at x. We claim inductively that every permutation of the j derivative slots and two h-slots of A_j equals J_j plus a universal polynomial in H,J_1,…,J_{j−1}. For j=0 this is the symmetry of h, and for j=1 it is the Euclidean Codazzi equation, which makes (D,∇)h totally symmetric. For the induction step, adjacent transpositions generate all permutations. Swapping the two h-slots uses the symmetry of h. Swapping a derivative slot with an h-slot uses a covariant derivative of Codazzi; moving the differentiating operators into the required order produces commutators. Swapping two derivative slots directly produces the same commutators. The Ricci commutation formula on W-valued covariant tensors says that each commutator is the normal curvature R^D acting on the W-output minus the intrinsic curvature R acting on the tangent covariant slots, applied to a derivative of h of strictly smaller order; further outside derivatives distribute between the curvature factor and that lower derivative.

Both curvature factors are lower extrinsic data. The Gauss equation is R=gamma(h,h). The Ricci equation is ⟨R^D(X,Y)eta,xi⟩=⟨[A_eta,A_xi]X,Y⟩, where A_eta is the shape operator of h. Thus R and R^D are quadratic polynomials in H. After taking covariant derivatives, their derivatives of order ℓ are universal sums of contractions of derivatives of h of orders at most ℓ. Applying the induction hypothesis to those derivatives rewrites them in H,J_1,…,J_ℓ. In every commutator arising while symmetrizing A_j, ℓ<j. Hence all commutator contributions are universal polynomials in H,J_1,…,J_{j−1}. This proves the claim. It also proves the requested bookkeeping assertion: normal Ricci terms and tangent commutator terms never contain the fresh totally symmetric jet J_j.

2. Triangular differentiated Gauss equation. Because the tangent and normal connections preserve their metrics and pairings, differentiating R=gamma(h,h) j times gives the covariant Leibniz sum in which the derivatives are distributed between the two h-factors. After symmetrizing the j derivative indices, the two summands in which all j derivatives fall on one factor are equal. By Step 1, their fresh part is precisely 2 gamma_H^(j)(J_j); replacing the unsymmetrized A_j by J_j changes only lower-jet terms. Every other Leibniz summand differentiates each h-factor fewer than j times, so Step 1 rewrites it as a universal polynomial in H,J_1,…,J_{j−1}. Their sum, together with the lower commutator corrections, is Phi_j. For j=1 there is no split Leibniz term and Codazzi makes A_1=J_1, so Phi_1=0. The undifferentiated base equation is R_x=gamma(H,H).

3. Linearization along an actual infinitesimal bending. The path f_t=f+t v consists of immersions after shrinking in t. The infinitesimal-bending equation is exactly dot g=0 for g_t=f_t^*g_Euc. The standard variation formula for the Levi-Civita connection,
2g(dot∇_X Y,Z)=(∇_X dot g)(Y,Z)+(∇_Y dot g)(X,Z)−(∇_Z dot g)(X,Y),
therefore gives dot∇=0. It follows from the curvature definition that dot R=0 and then dot(∇^jR)=0 for every j. Apply the triangular identity of Step 2 to each f_t after transporting only its tensor value at x by iota_t. Orthogonality of iota_t preserves the normal pairing in gamma. Differentiating R=gamma(H,H) gives 0=2 gamma_H^(0)(D_0). For j≥1, differentiation of the fresh term gives
2 gamma_H^(j)(D_j)+2 gamma_{D_0}^(j)(J_j),
and differentiation of the lower polynomial gives the displayed dPhi_j term. This proves every formal equation.

The normal connection of f_t is used internally when J_j(t) is formed before transport. Its variation, together with the variation of h_t and all projection terms, is therefore part of the single tensor D_j; no identification of normal bundles on a neighborhood of x and no separate connection-history variable is needed. If iota_t is replaced by Q_t iota_t for Q_t∈O(W), Q_0=Id, and A=dot Q_0, then A∈so(W) and the product rule gives D_j'=D_j+A J_j. Since the triangular identities hold before either identification and gamma and Phi_j are O(W)-equivariant, the equations remain valid. For fixed lower D's the order-j equation has the form 2 gamma_H^(j)(D_j)=a with fixed a, so its solution set is empty or D_j^0+ker(gamma_H^(j)).

4. Free Monge highest jets. Write an immersion near x as F(y)=(y,u(y)) after an ambient rigid motion, with u(0)=du(0)=0. At 0 the tangent and normal spaces are the coordinate factors and h(0)=D^2u(0). In any covariant derivative of h, the only term containing a derivative of u of order j+2 is the raw derivative D^{j+2}u(0), with coefficient the identity on W; derivatives of the tangent and normal projections and of the induced connection use derivatives of u of order at most j+1. Total symmetrization leaves D^{j+2}u(0) unchanged because it is already symmetric. This gives the displayed formula for J_j. Adding to u an arbitrary W-valued homogeneous polynomial of degree j+2 changes D^{j+2}u(0), and hence J_j, arbitrarily while leaving all derivatives of u through order j+1 fixed. This proves the stated free realization and agrees with verified fact 8eb8d93b9c43bcb9.

## intuition
The Gauss equation is quadratic in h. At derivative order j its only genuinely new term comes from putting all derivatives on one h-factor, twice. Codazzi and Ricci commutation convert every failure of full symmetry into lower curvature and hence lower extrinsic jets. Thus actual bendings map into the BBG formal history with triangular affine fibers, while Monge coordinates show each fresh symmetric extrinsic jet is an independent raw immersion coefficient.
