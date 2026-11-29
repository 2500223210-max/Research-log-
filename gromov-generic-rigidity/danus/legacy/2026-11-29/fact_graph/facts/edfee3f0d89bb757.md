---
fact_id: edfee3f0d89bb757
problem_id: gromov_generic_local_rigidity
author: xhigh2
predecessors: []
glossary_introduces:
  A_surj: The set of surjective linear maps V->W.
  G_h: The Gram bilinear form h^*<,> on V.
  K: The vector space of algebraic curvature tensors on T.
  O(W): The orthogonal group of W.
  P_r^+(V): The manifold of positive-semidefinite symmetric bilinear forms on V of rank exactly r.
  Pi: The linear projection from S^2(S^2(T^*)) to algebraic curvature tensors defined in the statement.
  S^4(T^*): The vector space of fully symmetric covariant four-tensors on T.
  T: An n-dimensional real vector space.
  V: The vector space S^2(T).
  W: An r-dimensional real inner-product space.
  gamma: The pointwise quadratic Gauss map.
  m: The integer n(n-1)/2, equal to dim Lambda^2(T^*).
  n: The integer dimension of T, at least 2.
  p: The integer n(n+1)/2, equal to dim S^2(T).
  r: The positive integer dimension of W, at most p.
external_refs: []
---

## statement
Let n and r be integers with n>=2 and 1<=r<=p:=n(n+1)/2. Let T be an n-dimensional real vector space, let W be an r-dimensional real inner-product space, put V:=S^2(T), and let A_surj be the set of surjective linear maps h:V->W. For h in A_surj define its Gram form G_h in S^2(V^*) by G_h(u,v):=<h(u),h(v)>. Let P_r^+(V) be the manifold of positive-semidefinite symmetric bilinear forms on V of rank exactly r. Then the Gram map induces a smooth bijective identification A_surj/O(W) with P_r^+(V), and dim P_r^+(V)=rp-r(r-1)/2. Define Pi:S^2(S^2(T^*))->K by
 Pi(G)(x,y,z,t):=G(x symmetric-product z,y symmetric-product t)-G(x symmetric-product t,y symmetric-product z),
where K is the vector space of algebraic curvature tensors on T. The map Pi is surjective and ker(Pi)=S^4(T^*) under the natural inclusion S^4(T^*) subset S^2(S^2(T^*)). If gamma(h)(x,y,z,t):=<h(x,z),h(y,t)>-<h(x,t),h(y,z)> is the pointwise Gauss map, then gamma(h)=Pi(G_h). Consequently, after quotienting by O(W), every Gauss fiber through h is identified exactly with
 P_r^+(V) intersect [G_h+S^4(T^*)].

## proof
1. The Gram quotient. Every h in A_surj has G_h positive semidefinite, because G_h(u,u)=<h(u),h(u)> is nonnegative, and ker(G_h)=ker(h). Since h is surjective onto the r-dimensional space W, rank(G_h)=r. Thus G_h belongs to P_r^+(V).

Suppose h and h' belong to A_surj and G_h=G_h'. Define Q:W->W by Q(h(u)):=h'(u). This is well-defined: if h(u)=h(v), then h(u-v)=0, hence G_h(u-v,u-v)=0; equality of the Gram forms gives G_h'(u-v,u-v)=0, so h'(u-v)=0 and h'(u)=h'(v). For u,v in V,
 <Qh(u),Qh(v)>=<h'(u),h'(v)>=G_h'(u,v)=G_h(u,v)=<h(u),h(v)>.
Because h is surjective, Q preserves the inner product on all of W; because h' is surjective, Q is surjective. Hence Q belongs to O(W), and h'=Q composed with h. Conversely, G_(Q composed with h)=G_h for every Q in O(W). Therefore the fibers of the Gram map on A_surj are exactly the O(W)-orbits.

Let G belong to P_r^+(V). The quotient V/ker(G) is an r-dimensional inner-product space with inner product induced by G. Choose a linear isometry I:V/ker(G)->W and let h be the composition of the quotient map V->V/ker(G) with I. Then h is surjective and G_h=G. Thus the induced map A_surj/O(W)->P_r^+(V) is bijective. It is a smooth identification: locally on the rank-r stratum one may choose an r by r principal minor that remains positive definite, take its smooth positive square root (or a smooth Cholesky factor), and thereby obtain a smooth local lift G maps to h. Equivalently, the Gram map is the standard principal O(W)-bundle of full-row-rank linear maps over rank-r positive-semidefinite forms.

To compute the dimension of P_r^+(V), first choose its kernel, a (p-r)-dimensional subspace of the p-dimensional space V. The relevant Grassmannian has dimension r(p-r). On the r-dimensional quotient choose a positive-definite symmetric bilinear form; these form an open cone of dimension r(r+1)/2. Hence
 dim P_r^+(V)=r(p-r)+r(r+1)/2=rp-r(r-1)/2.

2. The linear curvature projection. Write a tensor G in S^2(S^2(T^*)) in components G_(ij)(kl). Its defining symmetries are
 G_(ij)(kl)=G_(ji)(kl)=G_(ij)(lk)=G_(kl)(ij).
Define R=Pi(G) by R_ijkl=G_(ik)(jl)-G_(il)(jk). The displayed symmetries give R_jikl=-R_ijkl and R_klij=R_ijkl. Moreover,
 R_ijkl+R_iklj+R_iljk
 =[G_(ik)(jl)-G_(il)(jk)]+[G_(il)(kj)-G_(ij)(kl)]+[G_(ij)(lk)-G_(ik)(lj)]=0.
Thus Pi(G) has the skew symmetry, pair symmetry, and first Bianchi identity of an algebraic curvature tensor, so Pi maps into K.

If G is fully symmetric in its four indices, then Pi(G)=0, so S^4(T^*) is contained in ker(Pi). Conversely, suppose Pi(G)=0. Applying the equation Pi(G)=0 with the ordered arguments (i,l,j,k) gives
 G_(ij)(lk)=G_(ik)(lj),
and the pair symmetries reduce this to G_(ij)(kl)=G_(ik)(jl). Thus G is invariant under interchange of its second and third indices. It is already invariant under interchange of the first two indices and under interchange of the last two indices. These three adjacent transpositions generate all permutations of four indices, so G is fully symmetric. Therefore ker(Pi)=S^4(T^*).

Now dim S^2(T^*)=p, so dim S^2(S^2(T^*))=p(p+1)/2, while dim S^4(T^*)=binomial(n+3,4). Hence
 dim[S^2(S^2(T^*))/S^4(T^*)]
 =p(p+1)/2-binomial(n+3,4)
 =n^2(n^2-1)/12.
The space K has this same dimension: regarding an algebraic curvature tensor as a symmetric bilinear form on Lambda^2(T), K is the kernel of the surjective alternation map S^2(Lambda^2(T^*))->Lambda^4(T^*), and its dimension is
 [m(m+1)/2]-binomial(n,4)=n^2(n^2-1)/12,
where m=n(n-1)/2. Since Pi maps into K and its kernel is S^4(T^*), its image has dimension n^2(n^2-1)/12=dim K. Therefore Pi is surjective.

3. Compatibility with the Gauss map. A W-valued symmetric bilinear form on T is the same as a linear map h:S^2(T)->W, with h(x symmetric-product z)=h(x,z). Hence
 Pi(G_h)(x,y,z,t)
 =G_h(x symmetric-product z,y symmetric-product t)-G_h(x symmetric-product t,y symmetric-product z)
 =<h(x,z),h(y,t)>-<h(x,t),h(y,z)>
 =gamma(h)(x,y,z,t).
Thus gamma=Pi after the Gram quotient. Since ker(Pi)=S^4(T^*), the set of Gram forms G in P_r^+(V) with Pi(G)=Pi(G_h) is exactly P_r^+(V) intersect [G_h+S^4(T^*)]. By Step 1, these Gram forms are exactly the O(W)-classes in the Gauss fiber through h. This proves all assertions.

## intuition
Normal rotations forget the choice of factorization of a Gram matrix. After that quotient, the nonlinear Gauss map is simply a linear curvature projection restricted to the nonlinear rank-r positive-semidefinite Gram stratum.
