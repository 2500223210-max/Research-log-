# A projective frame gives the symbol test by evaluation

Local linear algebra for the continuous simplification session 20261129-2113-28de537c. This is a shorter elementary witness for the detection used by principal-relations.md. It works for the whole range 0≤r≤p−n−1, n≥2, p=n(n+1)/2. The r=0 case is included.

Choose n+1 tangent vectors u₀,…,u_n such that any n form a basis, for example the coordinate basis and its sum. For each i take a real covector ξ_i that vanishes on u_i and on none of the other vectors. Such a choice exists because the field is infinite and the finitely many forbidden hyperplanes do not contain the whole annihilator of u_i. In the n-dimensional space D(ξ_i)={ξ_i⊗v+v⊗ξ_i} the evaluations on u_j² for j≠i prescribe v uniquely, since these n vectors form a basis and ξ_i(u_j)≠0.

Let H* be the space of symmetric forms vanishing on all n+1 vectors' squares. Those n+1 conditions are independent: in the coordinate model the n basis squares are independent and the square of their sum has cross terms. Thus dim H*=p−n−1. The preceding observation gives
\[
     H_*\cap D(\xi_i)=0,
     \qquad H_*+D(\xi_i)=\{b:b(u_i,u_i)=0\}.
\]
Consequently the intersection over all samples of the sums is H*. For any r-plane H⊆H*, a b lying in all H+D(ξ_i) first belongs to H*. At any one of the samples b−h∈H*∩D(ξ_i)=0 for some h∈H, so b∈H. All finite tests are therefore attained at one model for each r.

For clarity about genericity, in E/H write A_i v=[ξ_i⊙v]. The map on n+1 copies of the v-space taking (v₀,…,v_n) to (A_i v_i−A₀v₀)_(i=1,…,n) is injective at the model. A nonzero maximal minor persists on a nonempty Grassmann chart, giving a dense-open set of H where each A_i is injective and the intersection of their images is zero. Thus the initial finite tests hold generically. Equivalently for any constant b outside H an augmented q+1 minor for D(ξ)+H+span(b) is nonzero at one sample (q=n+r); it is nonzero over the rational field in ξ. The base q columns are already independent there. No choices depend on a prospective partner.

At maximal r the codimension of each sampled sum is one. Its single defining functional at the model is evaluation on u_i². Thus n+1 samples recover precisely the n+1-dimensional annihilator. This description bypasses Laurent-coefficient expansions or a preliminary projection-dimension calculation. Evaluation, the dimension of a space of quadratic forms, and one nonzero minor suffice. This variant does not claim uniqueness of the witness or any result about the orders of the universal metric identities.
