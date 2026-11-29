# Independent audit of the sharp four-jet threshold for reading the cubic

Normalize an immersion as a graph with independent normal Hessians h valued in the r-dimensional normal space; put p=n(n+1)/2 and m=p−r. After subtracting a constant affine combination of graph coordinates a candidate scalar has zero two-jet. Denote its symmetric cubic tensor by U. It has U(v,·,·)=B(v)·h, with B uniquely determined by U. The rank e of B is the essential-variable dimension of U. Let C be the arbitrary normal cubic of the graph. The necessary antisymmetrized quartic equation of jacobian-auxiliary-codazzi-budget.md, evaluated on Qᵢ,Qⱼ in the Hessian annihilator, is

$$
  \langle C_i,D_j\rangle-\langle C_j,D_i\rangle=0,
  \qquad C_i=Q_i\mathbin{\lrcorner} C,\quad D_i=BQ_i
$$

using the canonical pairing of normal-valued covectors and their duals. Symmetry of the unknown quartic and annihilation of h remove the nuisance second derivative of the coefficient. The following checks only use this necessary equation on the sufficient side.

Take a fixed subspace I₀ of dimension k≤m satisfying three generic requirements. First, I₀⊗V→Sym³V is injective: on ordered quadrics a fixed linear-relation list of rank j imposes binom(n+2,3)−binom(n−j+2,3)≥j(n+1)(n+2)/6 equations, whereas the projective list costs j(k+n−j)−1 parameters. This suffices for k=O(n^{3/2}) at large n. Second, P(I₀) avoids quadrics of nullity at least e₀, where e₀ is the least integer satisfying e₀(e₀+1)/2≥k. The symmetric determinantal codimension is e₀(e₀+1)/2, so avoidance follows by projective dimension. Third, I₀λ=V for every nonzero covector λ: failure would annihilate sym(λ⊗μ) for some projective μ, a family of dimension at most 2n−2 against k independent linear conditions on the ordered quadratic generators. For k≥2n−1 this is generically impossible. The three arguments work over the complex numbers and give nonempty real rank opens. Choose I⊃I₀ freely of dimension m and a full normal Hessian with annihilator I. The first requirement makes the Cᵢ independently prescribable by an ordinary graph cubic in every normal component.

Let s be the rank of the list Dᵢ as vectors. The equations in the independent Cᵢ have codimension sk−s(s+1)/2: change the index basis so the last k−s of the D's vanish and the first s are independent. The skew block contributes s(s−1)/2 and the rectangular block s(k−s). This cost is nondecreasing for s≤k. If e≥e₀, BQ=0 implies im Q⊂ker B, so the symmetric Q has nullity at least e. The second requirement therefore gives s=k. The full set of admissible U has vector dimension at most binom(n+2,3)−nk, because U annihilates I₀V of dimension nk. Thus high-rank incidence is excluded whenever

$$
  \binom{k}{2}+nk\ge\binom{n+2}{3}.
$$

Equality suffices as the nonzero cubic parameter is projectivized. If 1≤e<e₀, then s≥n by projecting along any nonzero row λ of B and using the third requirement. The vector parameters for an essential-e cubic have dimension at most e(n−e)+binom(e+2,3), including the choice of variable plane. Since e₀=O(n^{3/4}), this is O(n^{9/4}), while the equation cost is at least nk−n(n+1)/2 of order n^{5/2}. This proves even the sufficient choice

$$
 k=\left\lceil -(n-1/2)+\sqrt{(n-1/2)^2+2\binom{n+2}{3}}\right\rceil
   =n^{3/2}/\sqrt3-n+O(\sqrt n)
$$

for all sufficiently large n and every m≥k in range. Low r simply removes ranks e>r from the argument; r=0 has no unknown B. The exclusions for fixed h form a proper incidence closure in the space of C. The tested necessary equations, together with symmetry of Bh, are linear in B on a fixed h-minor chart. Thus the proof witnesses a full column minor on B, and passes to general ordinary jets even if quartic nuisance ranks vary. Source graph normalization is a common reparametrization; membership of an actual scalar row in the first/second row span and the residual prolongations are coordinate invariant.

On the opposite side the block computation in jacobian-auxiliary-codazzi-budget.md gives at most m²/2+O_A(n^{5/2}) degree-four syzygies for generic m≤An^{3/2}. Mixed (3,1) injects by the independently verified cubic relation test; (2,2) intersections are precisely the tensor products of the two generating subspaces; pure four-block-in-one-variable-group terms are bounded by the stated O_A(n^{5/2}). At least binom(n+2,3)−mn cubic parameters survive the first prolongation, and the second can remove no more than that syzygy count, since the free quartic enters via the transpose of quadratic multiplication. Thus below (1/√3−ε)n^{3/2} a nonzero cubic lifts to an ordinary four-jet. This is genuine freedom in the cubic projection of the finite linear jet system, not a nonaffine solution germ.

The positive result says that every prolonged scalar jet matches an affine combination through degree three. It does not assert the whole degree-four kernel is affine, nor that the metric four-jet alone supplies the required differentiated scalar row inclusion. For smooth true partners on an open region of row inclusion one differentiates it as needed and obtains local constant affine coefficients by the spanning first/second frame. The original finite paired metric test, dense marked-good locus, and source gluing remain independent steps. No fourth-order topology of the original full metric theorem follows just from the scalar threshold.
