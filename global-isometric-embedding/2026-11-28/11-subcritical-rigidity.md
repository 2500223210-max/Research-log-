# Generic smooth local uniqueness in every strictly subcritical target

**Statement.** Let n≥3, N=n(n+1)/2 and n≤d<N. Within smooth immersions into R^d, a reference F with sufficiently general finite-order jets is locally rigid in the following strong sense: every smooth realization of its induced metric in R^d on a connected open set is one rigid motion of the restriction of F. Such F are residual, with the bad finite-jet sets avoidable at every point. Here “general” refers to high jets of the reference immersion, not to arbitrary Riemannian metrics and not just to the second fundamental form. The construction in the next note gives a real-analytic periodic-metric application. This is an original proof draft, not an attribution of the assertion to classical 2-jet rigidity results.

## Pointwise algebra

Write s=N−d≥1, b=d−n, h=N−b=n+s. For an isometric pair F,G put B_i:Sym²T→R^b for its second fundamental forms in independent orthonormal normal frames. Put E_i=ker B_i, E=E₁∩E₂, k=dim E, A=B₁*B₁−B₂*B₂, W=im A, r=dim W. We only count pairs with A≠0. No full normal rank is required in the count. The form A is negative definite on E₁ modulo E and positive definite on E₂ modulo E; these quotient directions are mutually A-orthogonal. Thus

    r ≥ dim E₁+dim E₂−2k ≥ 2(h−k).                                  (1)

Suppose k>0. Then r<N since E⊂ker A. For a general covector ξ let r_H be the dimension of W restricted to H=ker ξ. We claim

    2r_H>r   for 0<r<N,              and hence r_H+k>h.               (2)

To see this, complexify. In the incidence of [Q]∈P(W) divisible by [ξ], each nonzero quadric has at most two distinct projective linear factors. For r<n the incidence dimension ≤r−1<n−1 gives r_H=r. For r=n a general fiber is zero dimensional or empty, so r_H≥n−1. For r>n at least one member of W has rank ≥3: a linear space all of whose quadrics have rank ≤2 has dimension ≤max(n,3)=n. Consequently the factorable subset of P(W) has dimension ≤r−2 and the same incidence gives r_H≥n. For completeness, for the rank-two-space assertion fix a rank-two member xy. Any other member supported on the same two-plane is in Sym²span(x,y). If a second rank-two member uses four total independent variables a generic pencil member has rank four. If its supporting plane intersects span(x,y) in a line t, write the two forms in the variables (t,a) and (t,b). The coefficients of the first and second powers of the pencil parameter in its 3×3 determinant respectively force the b² and a² coefficients to vanish, since each original binary form is nonsingular. Thus the common line divides both forms. A rank-one member using a third independent variable gives rank three in the pencil. Therefore the space lies in the union of Sym²span(x,y), xT*, yT*, and thus in one of these three linear spaces. The case with no rank-two member is elementary by taking two independent squares.

The bounds already give 2r_H>r when r<2n. For r>2n use r_H≥r−n. At r=2n, equality would require W to contain ξT* for every general ξ, hence all of Sym²T*, contradicting r<N. These generic restriction ranks are also achieved by real ξ when W is real, by real Zariski density. Combine with (1) to obtain (2).

## Finite-order jet count; projection is directly to the reference map

On a patch of constant k>0, choose k tensor components projecting E isomorphically to R^k, and choose one section S of E by fixing those components to (1,0,…,0) at every point of the patch. There are N−k remaining scalar unknown components, and the variations δS lie in a complement D of E in Sym²T. In particular A(D)=W. The equations are
F*e=G*e, B_F(S)=0 and B_G(S)=0. The latter equations can be written in fixed Euclidean coordinates with the orthogonal normal projector, using rational functions of first and second jets on the immersion locus.

Linearize at a solution jet and write the variations as δF=dF(X)+u and δG=dG(Y)+v, in tangent and orthonormal normal frames. Assign weights 0 to X,Y, 1 to the normal amplitudes u,v, and 3 to δS. At a covector ξ the leading rows, up to a common choice of harmless factors, are

    sym(ξ⊗(X−Y))−B_F* u+B_G* v,                              weight 1,
    S(ξ,ξ)u+B_F(δS),  S(ξ,ξ)v+B_G(δS),                       weight 3.

The normal projector kills the second derivatives of tangential variations; its own variation is at most first order, and hence lower weight in the stress rows. The zeroth order normal terms in the metric row are the Weingarten terms. These calculations work at deficient normal rank as well. Choose ξ attaining r_H and with S(ξ,ξ)≠0. At that ξ solve the last two groups independently for u,v. The first gains n rows from ξ⊙T* and a further r_H rows modulo that space from A(D). Hence there are t=2b+n+r_H symbol rows independent over the rational-function field in ξ.

For a detailed dimension justification, let C(L)=binom(n+L,n). Use all ordinary variables through L+2. Prolong each of the selected rows up to weighted order L; at each weight their highest-weight rows are the corresponding homogeneous monomials times independent polynomial row vectors. No dependence among these rows can occur within the same weight, by independence over the fraction field. Different weights form a triangular filtration. This gives a finite Jacobian rank at least t C(L)−O(L^{n−1}). All unused top derivative layers cost O(L^{n−1}); the zero-order change between variations and their moving-frame components induces an invertible triangular jet change. A row combination made in normal frames may be chosen locally smoothly and prolonged; this gives combinations of the original prolonged equations at their zero jets. All estimates are uniform over the finitely many minor/rank choices because the row orders and number of rows are bounded solely in terms of n,d.

In fixed charts this is a semialgebraic incidence. Indeed the metric and the normal-projector equations are rational, the normalization is linear, and constant center ranks and nonzero minors are semialgebraic. The dimension of the zero locus in each selected stratum is at most the total variable dimension minus the rank bound, by the implicit function theorem at each jet where the bound applies. Consequently its dimension is at most

    (2d+N−k−2b−n−r_H)C(L)+O(L^{n−1})
        = (N+n−k−r_H)C(L)+O(L^{n−1})
        ≤ (d−1)C(L)+O(L^{n−1}).

If k=0 omit S: the metric-difference row already has full rank N because im B_F*+im B_G*=Sym²T*. The analogous leading coefficient is 2d−N≤d−1. Thus all nonzero-Gram-difference constant-rank patches project **directly to F-jets** in a semialgebraic set of codimension >n in the d C(L+2)-dimensional reference jet space for all sufficiently large L. No estimate of the fiber dimension of the induced-metric map and no genericity of G are needed. Take the finite union over ranks and normalization minors. A closed algebraic set of the same dimension may be used by taking its real Zariski closure in a fixed chart.

A reference immersion can avoid all these sets everywhere by jet transversality to their finite smooth strata, using countably many charts on the source if necessary. Simultaneously require first normal rank b everywhere: rank loss in the normal-Hessian matrix has codimension N−b+1=n+s+1>n, as normal second derivatives vary freely on immersion jets. If some competing G has A≠0 anywhere, this holds in an open set. On a smaller open set the joint rank is constant, by choosing a point where it attains its maximum on that open set, giving a counted patch and the contradiction. We conclude A=0 everywhere.

## From Gram equality to actual uniqueness

The common Gram tensor and full normal rank of F identify the normal bundles isometrically by B_F(a)↦B_G(a), and imply the same full rank of G. Under that identification the normal connections differ by a skew one-form Ω. Codazzi gives Ω_i B_jk symmetric in i,j,k. The tensor ⟨Ω_i B_jk,B_lm⟩ is symmetric in its first triple and odd under the permutation (24)(35). Conjugating the first-triple symmetries by this permutation yields symmetry in {1,4,5}; those two triple permutation groups generate S₅. Thus the tensor is zero, and surjectivity of B forces Ω=0. The tangent identification by dF,dG and the normal identification now define an orthogonal map between the two trivial ambient bundles. Differentiating by the Gauss and Weingarten formulas shows this map is parallel, hence constant on a connected domain. The two position maps then differ by that orthogonal map and a fixed translation. This step does not require G to be analytic.

Historical distinction: Berger–Bryant–Griffiths, *The Gauss equations and rigidity of isometric embeddings*, Duke Math. J. 50 (1983), gave their results under genericity of the second fundamental form and obtained upper bounds on deformation functions. Gromov, *Geometric, Algebraic and Analytic Descendants of Nash Isometric Embedding Theorems*, Question 11 (2015), discusses the high-regularity rigidity conjecture based on parameter counts. The argument above explicitly estimates the dependent-symbol strata through a common stress; merely subtracting the counts of unknowns and metric equations would not suffice.

Sources: https://publications.ias.edu/sites/default/files/gausseq.pdf and https://cims.nyu.edu/~gromov/probability%202022-23/NY2023/nash-Dec-2015.pdf .
