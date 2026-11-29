# Non-diagonal jet incidence in dimension three and codimension two

Team session 20261129-2000-f4ae3762. Input main fbf21edf44d99590bc382dd973868248a8798c29. New argument, author-checked, **unverified**. No historical proof, numerical certificate or prior verifier decision is used as a premise.

## Scope and historical comparison

Gromov, *Isometric immersions of Riemannian manifolds*, Astérisque S131 (1985), printed p. 132, asks for injectivity on an open dense part of the space of maps modulo Euclidean motions when the target dimension is below the number of metric components. A fixed-point germ is an intermediate target.

Berger, Bryant and Griffiths, *The Gauss equations and rigidity of isometric embeddings*, Duke Math. J. 50 (1983), 803–892, doi:10.1215/S0012-7094-83-05039-1. Checked the image of printed p. 804 (the OCR drops inequality signs), and the text on p. 805. In codimension r their exact local uniqueness clause (iii) covers r≤3 for n=4, r≤4 for n=5,6, r≤6 for n=7, and r≤n for n≥8. The redundant n=8 case in the printed small-dimensional list gives no additional range. The introduction's footnote describes generality by a second-fundamental-form condition. In the actual argument the definition on printed p. 844 also excludes a specified finite curvature-jet subvariety, and the proof on p. 853 begins with two general isometric embeddings. We use the dimension table only and do not infer an unrestricted-comparator theorem from the introduction. Clause (i), dependence only on constants for r≤(n−1)(n−2)/2, does not imply uniqueness. The authors explicitly distinguish the unresolved generic threefold in five-space issue on p. 805. These are statements about that paper, without a priority claim about subsequent literature. Primary sources: https://publications.ias.edu/sites/default/files/gausseq.pdf and https://www.numdam.org/article/AST_1985__S131__129_0.pdf .

Archive context: fact 4a1240f534823a89 and a752597c087ad6b9 list the BBG ranges; edfee3f0d89bb757 identifies the pointwise Gauss fiber as an intersection of a Gram stratum and a quartic translate. The historical manuscript, Theorem 1.2, concerns nearby comparators. The argument below keeps *both* sets of higher derivatives as variables before projecting and permits arbitrary comparison germs.

## Claim

Let n=3, q=5, r=2. At a fixed interior point of a smooth three-manifold there is an invariant open dense set of real immersed 11-jets such that if the smooth map f has this jet, every smooth g inducing the same metric near the marked point equals A f on a possibly smaller connected neighborhood for one Euclidean isometry A. Both maps have the same fixed source coordinates, without reparametrization. There is no closeness assumption, compactness assumption, or global conclusion here. The finite-jet open set pulls back to an open dense set of maps in either usual smooth Whitney topology at a fixed point by local polynomial bump perturbations, including among all smooth maps because rank-three 1-jets are open dense. The assertions below are a proposed proof pending independent review.

## 1. A separating property of a pencil of ternary quadrics

Write V=R³, S=Sym² V*, H⊂S for the span of the two normal component forms of the second fundamental form of f. For indeterminates X=(x,y,z) put K=R(x,y,z). Use the trace pairing between S and symmetric contravariant matrices. Generically H has dimension two and the system
     
    T in H^perp ⊗ K,    T X=0

has dimension one over K. Moreover a polynomial generator after clearing denominators has coefficient matrices spanning H^perp over R. Here a generator means a basis over K, not a claim of integral primitivity. Consequently for *any* real H'⊂S not contained in H the analogous system with H+H' in place of H has zero solutions over K.

Indeed take H spanned by I and diag(d1,d2,d3) with pairwise distinct real entries. The allowable diagonal of T is s·a with a=(d2−d3,d3−d1,d1−d2). The three off-diagonal entries are uniquely determined by s over K, since their coefficient determinant in TX is −2xyz up to ordering sign. Choose s=2xyz. In positions 12,13,23 the solutions are respectively

    z(−a1 x²−a2 y²+a3 z²),
    y(−a1 x²+a2 y²−a3 z²),
    x(a1 x²−a2 y²−a3 z²).

The coefficients of xyz,z³,y³,x³ then exhibit four independent directions. On a rational Grassmann chart use any basis of H^perp, and form the vector of signed maximal minors of the 3×4 matrix T↦TX. Its entries are homogeneous cubics and on the rank-three locus this vector spans the kernel over K. In the displayed example this construction agrees with the displayed solution up to a nonzero constant (use the minor of the off-diagonal columns). Rank three and coefficient rank four are open polynomial conditions, hence hold on a nonempty Zariski open dense set. Any added form outside H pairs nontrivially with at least one coefficient. This kills the entire rational kernel. The property is invariant under frame changes.

## 2. Joint metric equation on successively higher homogeneous pieces

For comparing two immersion jets with equal constant metric, translate both values to zero, rotate their target frames separately and use one common linear source coordinate change to arrange both differentials to be (I,0). Thus write tangential and normal Taylor coefficients of degrees j as t_j and b_j respectively, in dimensions 3 and 2. Write P_j for homogeneous ternary scalar polynomials of degree j. The normal Hessian of b_2 gives the two forms spanning H or H'. Given all lower weighted blocks, at weight m≥3 vary only t_{m+1}=u and b_m=v. All lower homogeneous metric coefficients stay fixed and the degree-m metric coefficient changes by

    ∂_i u_j + ∂_j u_i
    + ⟨∂_i b_2, ∂_j v⟩ + ⟨∂_j b_2, ∂_i v⟩.

Products of new normal terms have degree 2m−2>m. Replacing u_i by u_i+⟨∂_i b_2,v⟩ in the symmetric gradient leaves the term −2⟨∂_i∂_j b_2,v⟩. Consequently the new-variable image for the metric *difference* is precisely

    symgrad(P_{m+1} ⊗ V*) + P_m ⊗ (H+H')   in P_m ⊗ S.

Use the factorial pairing on polynomial coefficients, under which differentiation is transpose to multiplication by X_i. The annihilator consists precisely of degree-m homogeneous contravariant symmetric matrices T(X) with T(X)X=0 and coefficients in (H+H')^perp. By §1, this space vanishes when H is good and H' is not contained in H. Therefore at *every* such pair of low-order jets, at all weights m≥3, the joint linear map onto the degree-m equation space is surjective, regardless of the unused lower coefficients. No genericity of the comparator was assumed.

## 3. Elimination with an explicit order and codimension

Work first in the normalized derivative slice. Use f tangential pieces through degree 11, normal pieces through degree 10. Use identical bounds for g. Before the weight-3 step, each factor has freely available tangential degrees 2 and 3 and normal degree 2, totalling 3·6+3·10+2·6=60. We can discard all metric equations up to degree 2 in this upper bound. At each weight m=3,…,10 the dimension of the equation space is E_m=6 binom(m+2,2). The g-factor gains U_m=3 binom(m+3,2)+2 binom(m+2,2) variables; f gains the same number. The affine fibers of the joint recursion have dimension 2U_m−E_m by surjectivity. Thus compared with the dimension of the full f-space the noncontainment incidence has excess at most

    60 − sum_{m=3}^{10} (E_m−U_m)
    = 60 − sum_{m=3}^{10} (m+2)(m−5)/2 = −12.

Indeed the summands are −5,−3,0,4,9,15,22,30. The asserted estimate also follows by selecting nonzero maximal minors locally and solving the affine equations by elimination. The incidence and its projection are semialgebraic. Their real dimensions bound the dimension of the closure of the projection, so outside a closed set of codimension at least 12 **among the good H stratum** no comparison jet of this type exists. Adding the unused normal degree 11 on f gives a cylinder with the same bound. For an invariant definition take the projection using equality of the entire metric 10-jet, including degrees 0, 1 and 2. This true incidence is contained in the relaxed incidence just bounded. Taking its closure relative to all immersed jets after adjoining the exceptional H locus gives a proper closed bad set; the codimension-12 estimate does not apply to that added locus. Changing frames does not affect these existence conditions. Equivalently one can use local semialgebraic orthonormal frames depending on df, transport the derivative slice and add the free f-value and derivative dimensions. Every actual comparison admits the specified Euclidean normalization, with no need to impose a comparison gauge on its 60 low-order coefficients. Finite jet equality is necessary for actual metric equality; no lifting of formal solutions is assumed.

## 4. The contained-span case and congruence

The Gauss equation maps the symmetric matrix of coefficients on a fixed pencil H linearly to a curvature tensor. More explicitly, if h_f=(A,B) is a basis of H and h_g=C h_f in chosen orthonormal normal frames, equality of curvature says the image of CᵗC−I under the polarized Gauss map Sym²H→Curv is zero (identifying the coefficient matrix with its tensor in this basis). This linear map is generically injective. For A=I,B=diag(d_i), its three sectional components indexed by i<j are the rows (1,d_i+d_j,d_i d_j). Their determinant is nonzero when the d_i are distinct, as follows by subtracting two pairs of rows with a common index. This gives a second invariant open dense condition. Thus H'⊂H for isometric maps implies CᵗC=I, in particular excludes a proper subspan including normal rank loss. Equality of curvature here uses true metric equality or its second jet.

The open good 11-jet condition persists in a neighborhood of a good base point. Applying the preceding calculations at each point gives a unique normal isometry L mapping h_f to h_g. It is smooth because the normal second fundamental form is surjective: pick two of its vector values giving a local normal frame, then define L by their corresponding g-values. Pull back the g normal connection by L. Its difference with the f connection is a skew-normal endomorphism valued one-form, so in a local orthonormal frame it equals α⊗J for a 1-form α and the invertible quarter-turn J. Subtracting the Codazzi equations gives α(X)h_f(Y,Z)=α(Y)h_f(X,Z). If α were nonzero, h_f would vanish on ker α in its first slot, hence by symmetry be of the form α⊗α times one normal vector, contradicting surjectivity. The normal connections therefore agree. Identify df(X) with dg(X) and normal vectors via L in the two ambient trivial bundles. The Gauss and Weingarten formulas now say this orthogonal bundle map intertwines ordinary differentiation; it is a constant matrix on a connected neighborhood. Integration gives a single translation. This completes the proposed pointed claim.

## Limits and next check

Only the two-dimensional pencil in three variables has been checked. For other dimensions or codimensions, adjoining one new form need not make the joint rational annihilator vanish. A generalization requires estimating the Hilbert function of the joint cokernel, plus separate control of the contained-span curvature equations. A global assertion additionally needs propagation through points outside the good stratum and through critical points; a single open dense set of good germs is insufficient on its own. The most informative independent checks are the weight filtration in §2, the normalization and projection inequality in §3, and the scope of the codimension estimate. No fact-graph admission is requested.

### Independent check of the team's general transverse-rank argument

On projective covector space the map H⊗O ⊕ V*⊗O(−1) → S²V*⊗O, given by addition of H and ξ⊙V*, has rank q off a set of codimension at least p−q+1≥2 for generic H. Indeed at fixed [ξ], choose a line of intersection with the n-plane ξ⊙V*, then a containing r-plane. The dimension bound on affected r-planes is (n−1)+(r−1)(p−r). The incidence bound over projective covectors gives the asserted generic fiber codimension, including empty fibers, over C and thus a real dense open set of allowed H. If a constant quadric b belongs to the rational image, its unique rational coefficient section extends regularly wherever the map has full column rank by an invertible minor. Since projective space is normal and the source is locally free, this section extends over the complement of codimension at least two. Global degree-zero sections are constant and O(−1) has none; hence b∈H. For H' not contained in H the rank increases to at least q+1. Using the weight blocks of §2 in n variables, the transpose contractions (ξ contraction and pairing with H+H') therefore have rank at least (q+1)N_m at every degree m, by multiplying rationally independent constant domain basis vectors by degree-m polynomials. Excess per weight over f is at most nN_{m+1}+rN_m−(q+1)N_m, with divergent negative cumulative excess. This excludes every comparator of differing span, including rank-deficient comparators outside H. Codimension estimates again apply inside the good stratum. The global assembly, including all rank-deficient source points and topology, belongs to the team's synthesis; neither this check nor the scalar argument constitutes independent verification of the integrated result.
