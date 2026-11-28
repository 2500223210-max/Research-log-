# A finite-jet proof of generic paired-stress rigidity

Let n≥3, N=n(n+1)/2, q=N−n, and M a closed connected smooth n-manifold. There is a residual set of smooth metrics on M with the following property. If F,G:M→R^N are two isometric immersions of the same such metric and ker II_F(p)∩ker II_G(p) is nonzero at every p, then F,G differ by one Euclidean motion. The same argument applies locally and when nonzero joint stress is known on an open region, yielding local congruence on that region. All genericity concerns metrics; no assertion that a given special metric enjoys the property is made here.

## 1. Linear algebra

At a point let B₁,B₂:Sym²V→R^q be the two second fundamental forms, identifying the normal fibers separately with Euclidean q-spaces. Write P_i=B_i*B_i and A=P₁−P₂, a map Sym²V→Sym²V*. For an isometric pair Gauss also gives A∈Sym⁴V*, but most of the counting only uses the symmetry and positive semidefiniteness of P_i. Assume rank B_i=q and let E_i=ker B_i, E=E₁∩E₂, k=dim E≥1, r=rank A. On E₁/E the quadratic form A is negative definite, on E₂/E positive definite, and the two are A-orthogonal. Consequently r≥2(n−k). Set W=im A.

For a generic covector ξ let H=ker ξ and r_H=dim W|_H. The following hold over R, by complexification if convenient:
- If 0<r<n then r_H=r.
- If r=n then r_H≥n−1.
- If r>n then r_H≥n.

To see the bounds, use Z={([ξ],[Q]): Q∈P(W) is divisible by ξ}. Each Q has at most two distinct projective factors, so Z has dimension at most r−1. If W contains a rank≥3 quadric its dimension is at most r−2. Fibers over ξ are P(W∩ξ V*), possibly empty. The elementary fiber dimension bound proves the claims, provided a space of quadrics of rank ≤2 has dimension ≤n for n≥3. For this last fact, fix a rank-2 member xy. For another rank-2 Q let U=span(x,y) and U' be the two-dimensional supporting space of Q. If dim(U+U')=4 the generic pencil has rank 4. If dim(U+U')=3 take a basis d,a,b with d spanning U∩U' and a,b the remaining directions of U,U'. In the determinant of xy+tQ on this 3-space, the t and t² coefficients are respectively the b² coefficient of Q times det(xy|U) and the a² coefficient of xy times det(Q|U'). (Here the determinants refer to the two quadratic coefficient matrices in those bases.) Thus the common line d divides both xy and Q. A rank-1 Q on a line outside U would likewise give rank 3. If there are no rank-2 elements the dimension is ≤1. We conclude that the space lies in the union of the three subspaces Sym²U, xV*, yV*, hence in one of them. This proves the claim.

Combining the inequalities gives, whenever r>0,
r_H+k>n.
For r<n use k≥n−floor(r/2), for r=n use k≥ceil(n/2)≥2, and for r>n use k≥1.

## 2. Incidence jets on a constant-rank patch

Work in fixed ordinary coordinates near a point. On an open set where k is constant, E is a smooth bundle. Choose k coordinate components such that projection E→R^k is an isomorphism nearby, and select a smooth S∈E by fixing these components to (1,0,...,0). This is a normalization at every spatial point, not merely at the center. It leaves N−k unknown scalar components of S, with variation lying in a fixed complement D to E in Sym²V. Since A(E)=0, A(D)=W.

The nonlinear equations for the incidence are
F*δ=G*δ,
B_F(S)=0,   B_G(S)=0.
Only normal components of the last two equations are needed. Equivalently their extrinsic vector equations may be used in ordinary polynomial/rational jet coordinates, since the extra normal-frame choice in the following rank estimate is a choice of row linear combinations. Shrink to a local chart/frame as needed.

To bound dimensions of finite-jet zero sets, linearize at a solution jet. Use δF=dF(X)+u, δG=dG(Y)+v in smooth tangent/normal frames with normal amplitudes u,v. This is an invertible linear change on variation jets of any bounded order, using any smooth prolongation of the base finite jet to define the frames. Assign unknown weights
X,Y:0; u,v:1; δS:3.
Weight of a differentiated variable is its weight plus derivative order. The metric-difference row has top weight 1; at ξ its symbol, up to consistent harmless factors, is
sym(ξ⊗(X−Y))−B_F* u+B_G* v.
The stress rows have top weight 3 with symbols
S(ξ,ξ)u+B_F(δS),    S(ξ,ξ)v+B_G(δS).
Indeed normal projection removes second derivatives of the tangential variation in the second fundamental form; a change by tangential reparametrization contributes at most first derivatives of X or Y. Derivatives of normal projection contribute only lower-order variation. Factors of 2 in the first row can be absorbed by rescaling X−Y.

Choose real ξ with S(ξ,ξ)≠0 and the generic hyperplane restriction rank. Then the latter two rows solve independently for u,v. The metric row supplies a further n+r_H independent relations, since img(sym(ξ⊗·)) has dimension n and the remaining terms project to A(D)|_H=W|_H. Thus the polynomial weighted symbol matrix has at least d=2q+n+r_H independent scalar rows over the rational function field R(ξ).

Here is a direct finite prolongation count; it does not infer nonexistence from nonsurjectivity of a single principal symbol. Choose d independent rows. In weighted degree j, the symbols of their derivatives specified by homogeneous polynomials of degree j−1 for a metric row and j−3 for a stress row are linearly independent as that tuple of derivative polynomials varies. A dependence would be a polynomial relation among the chosen rows over R(ξ). Different weighted degrees have disjoint top graded pieces. Summing through degree L gives rank ≥d binom(n+L,n)−O(L^{n−1}) in the prolonged finite Jacobian. This estimate is uniform because the number of rows of each weight is fixed/bounded and the weight shifts are ≤3. For example include all original variables through ordinary order L+2 and all metric derivatives through L−1 and stress derivatives through L−3. The few top layers of unused ordinary jet variables contribute O(L^{n−1}).

The unknown count including the fixed normalization is (2N+N−k) binom(n+L,n)+O(L^{n−1}), hence incidence dimension at most
(N+n−r_H−k) binom(n+L,n)+O(L^{n−1}).
For r>0 its leading coefficient is ≤N−1. To interpret the dimension bound rigorously, use finite jet charts; the defining equations are rational on immersed first jets, multiplied by determinants of positive definite Gram matrices if desired. Constant ranks, normalizations and open minor conditions are semialgebraic. The zero set at any jet being counted has dimension ≤ ambient dimension minus the Jacobian rank there, by stratification or the ordinary implicit function theorem for the independent rows. Projecting to the (L−1)-jet of the induced metric cannot increase semialgebraic dimension. For L chosen large this leaves positive codimension, even codimension >n, in the N binom(n+L−1,n)-dimensional space of metric jets. Taking the finite number of rank/normalization charts and permutations preserves the bound. Hence a residual metric avoids all projected bad jets, either by jet transversality to finite semialgebraic strata or by imposing genericity at a countable dense set of test points (which suffices to exclude an open set of such pairs).

## 3. Generic rank and gluing

For any immersion F, the bad condition rank B_F<q is a proper algebraic condition on the 2-jet: one can choose Euclidean graph Hessians freely, making rank B_F=q. If F satisfies rank B_F<q on an open set, then on some smaller open set the combined map B_F has constant rank b<q. In local jet coordinates for the normal Hessian, the smooth constant-rank stratum is cut out by nontrivial minors; at rank b choose a (b+1)-minor with differential nonzero in a Hessian entry, using a b-pivot. Its full symbol as an equation on F is nonzero: a nonzero linear functional on the normal-valued Hessian is a nonzero polynomial in ξ. Prolong this one row exactly as above. Immersion jets satisfying rank defect throughout the patch have function count ≤N−1, so after projection to metric jets they are excluded for residual g. (If b=0 this uses one Hessian component.) It follows that each realization of such g has full second-fundamental-form rank on a dense open subset. The intersection of the two dense open sets for F and G is dense.

If A were nonzero anywhere, it would remain so on an open set, meeting the full-rank locus of both. Shrinking to the open locus of maximal joint rank on a further open subset makes k constant. Steps 1–2 rule out this situation for residual g. Hence A=0 everywhere.

On the open subset where B_i have full rank, equality of their Gram matrices identifies the two normal bundles isometrically by B_F(a)↦B_G(a). The difference Ω of the identified normal connections is skew-adjoint. Codazzi gives Ω_i B_jk symmetric in all three indices. The tensor T_{ijklm}=⟨Ω_i B_jk,B_lm⟩ is invariant under permutations of {1,2,3}; it changes sign under (24)(35). Conjugating by this permutation shows invariance under the permutations of {1,4,5} as well; the two triples generate S₅. Thus T=0 and surjectivity gives Ω=0. Matching first, second and normal data give local Euclidean congruence, directly by differentiating the tangent-plus-normal orthogonal identification.

To glue across possible exceptional sets, choose a uniform finite K such that
N binom(n+K−1,n)−(N−1)binom(n+K,n)>n.
The smooth metric (K−1)-jets arising from K-jets of maps to R^{N−1} form a semialgebraic subset of codimension >n. Jet transversality ensures that generically the metric meets none of these jets at any point. Every realization F then has its derivatives through order K spanning R^N at every point, because if they lay in a fixed hyperplane there, orthogonal projection would preserve its metric (K−1)-jet. The Gram equalities of all derivatives through order K that follow from local rigid motions on the dense open set extend by continuity to all of M. In any coordinate chart the resulting unique orthogonal map O(p) sending the F-derivatives to the G-derivatives through order K is smooth, by a locally invertible subframe. It is invariant under change of source coordinates and locally constant on the dense open regular subset. Thus dO=0 everywhere and O is constant by connectedness; G−OF is then constant too.

## Limitation

A pointwise joint stress merely on one fixed hypersurface, including a reflection core, does not meet the hypotheses on an open set. The theorem does not produce such a stress throughout a closed manifold, nor imply global nonembeddability.
