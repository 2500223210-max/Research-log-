# Analytic closed flat tori with full first normal space in the Janet dimension

**Theorem.** For every n≥2²⁰ with n≡0 or 3 modulo 4, some flat n-torus has a real-analytic isometric embedding in R^N, N=n(n+1)/2, whose first normal space has dimension N−n at every point. Equivalently the first and second osculating space is all of R^N everywhere. The lattice is constructed along with the metric; this theorem alone does not cover every prescribed flat metric or assert the existence of an ordinary flag at every point. An ordinary example in dimension four is given at the end.

Put s_j=j(j+1)/2. We first give a lifting construction with an even target D=2r. Suppose n=a+m, d=r−a, and there is an analytic flat G:T^m→R^d with full first normal space (rank s=r−n=d−m). Assume either r≤s_a, or s_a−4a≥2m−1. In the latter case require s_n−2r+n+1>m. Below r>a. The torus lattice for G may be arbitrary.

## Integer frames

Select an r×a integer matrix A with its first a rows equal to the identity, writing its rows as covectors u_j. If r≤s_a, select it so the u_j² are independent. If r>s_a, require every a rows of A to be independent, every s_a squares to be independent, and Σu_j² to avoid the spans of all subsets with fewer than s_a members. Each is a nonempty real Zariski open condition: rank-one squares span the space of quadrics; when testing the total sum against a fixed proper subset vary one of the omitted rows. For finitely many such conditions their intersection is dense. Right multiplication by GL(a) preserves them, so a general matrix whose first a rows form an invertible matrix may be normalized to have first a rows I. Integral matrices in the remaining affine coordinates are Zariski dense. The identity block makes the column lattice primitive.

Let W₀=(im A)^⊥⊂R^r (dimension d) and choose a linear isometry U:R^d→W₀. Set

    F(t,y)=(exp(i θ_j(t,y)))_{j=1}^r,    θ=A t+ε U G(y),

where t∈R^a/(2π Z^a) and ε>0. Its metric is exactly the flat product (AᵀA)dt² ⊕ ε²G*e. The image of Z^r under projection to W₀ is discrete, as the orthogonal projector has rational entries. Make ε diam G(T^m) smaller than the length of its shortest nonzero period vector in the projection of 2π Z^r. If F(t,y)=F(t',y'), projecting the difference of phases then proves G(y)=G(y'); hence y=y'. The first a rows of A prove t=t' modulo periods. Thus F is an embedding. Its first normal space splits into the old s-dimensional normal contribution, supported as shapes on the y-direction only, and up to r independent new radial normal components represented by dθ_j². More precisely the ambient normal bundle is the orthogonal sum of the old s normals inside the phase torus and r Clifford-radial normals. It is full exactly when the r radial shape forms are linearly independent modulo the old s-dimensional space S_y⊂Sym² T_y* T^m. Scaling ε does not affect this question, by rescaling the m tangent variables and old shape forms.

## Generic rotation avoids every dependence

When r≤s_a the restrictions of the radial shapes to t⊗t are the independent u_j², so the assertion is immediate. When r>s_a mark a nonzero dependence c∈P^{r−1}, D_c=diag(c₁,…,c_r). Use an orthonormal frame on (T^m,G*e) at y, and let B be the r×m orthonormal column matrix U dG_y, lying in W₀. The dependence is equivalent to the three conditions

    AᵀD_c A=0,       AᵀD_c B=0,       BᵀD_c B∈S_y.

The first restricts c to a projective linear space of dimension r−s_a−1. Every nonzero c therein satisfies rank(D_c−λI)≥s_a for every real λ. For λ=0 this follows from independence of every s_a squares. For λ≠0, fewer than s_a entries differing from λ would express Σu_j² in the span of fewer than s_a squares. In particular D_c A has rank a by the full-spark row condition, and the first equation says im D_c A is perpendicular to im A. The second equation now costs am dimensions of the Stiefel frame B: it must lie in W=(im A⊕im D_cA)^⊥. If dim W<m no such frame exists. Otherwise let Q be the orthogonal compression of D_c to W. As deleting k rows and columns loses at most 2k in rank, rank(Q−λI)≥s_a−4a≥2m−1 for all λ.

**Uniform Stiefel fiber bound.** For a real symmetric operator Q on R^k with rank(Q−λI)≥2m−1 for all λ, and every symmetric m×m matrix Y, the real algebraic fiber of B↦BᵀQB on the orthonormal m-frames has dimension at most km−m(m+1), i.e. its codimension in the frame space is ≥s_m. Empty fibers are allowed. At a regular point this is the implicit function theorem. At a singular point, differentiating the map on the Stiefel manifold gives symmetric matrices D≠0 and A₁ such that QB D=B A₁. Multiplying by Bᵀ gives A₁=YD, so Y,D commute and have a common real orthonormal eigenbasis. Take an eigenvector v of D with nonzero eigenvalue which is also a Y-eigenvector, Yv=λv; then QBv=λ Bv. For fixed Y,Q the eigenvalue has only finitely many choices. Mark v at a cost ≤m−1, and its image z=Bv at a cost ≤k−R−1 with R=min_λ rank(Q−λI). The remaining frame maps v^⊥ into z^⊥ with prescribed compressed Y, and Q|z^⊥ has minimum shifted rank ≥R−1. By induction its dimension is at most (k−1)(m−1)−m(m−1). Summing gives km−R−1−m(m−1)≤km−m(m+1). For m=1 the same proof has the empty residual frame; alternatively its fibers are intersections of a unit sphere with a genuine quadric and have codimension ≥1.

For fixed c and y, allow Y∈S_y of dimension s. The third condition then has codimension ≥s_m−s on frames in W. Including the second condition, and returning the freedom of c, the codimension of the bad frame choices in the frames on W₀ is at least

    am+s_m−s−(r−s_a−1)=s_n−2r+n+1.

At each y the map U↦U dG_y surjects submersively onto the Stiefel frames in W₀. The bad U form at most the same dimensional incidence after pullback, and allowing y adds at most m dimensions. For rigor with analytic rather than globally polynomial G, take finite relatively compact analytic charts and use the fiber-dimension theorem for relatively compact subanalytic sets; the sphere/orthogonal/projective spaces and the incidence constraints are semialgebraic in each fiber and analytic in the compact base. Equivalently stratify the parameterized incidence subanalytically. Under the stated inequality some U avoids all bad y simultaneously. The resulting F has full first normal rank.

## Recursive integer choices

Start with n₀≥2²⁰ and even D₀=s_{n₀}. At every step n denotes the current source dimension and D the current even target with 2n≤D≤s_n. If D=2n use the ordinary product of n circles in R^{2n}: its n independent normal shapes are the individual coordinate squares. Otherwise r=D/2, a_b=2n−r, a₀=ceil(4√n)+10.

* If a_b≥a₀, take a=a_b, m=n−a and d=r−a=2m. Supply G as the product of m circles. Since D>2n, m>0.
* If a_b<a₀, choose a=a₀ or a₀+1 so that d=r−a is even. Then m=n−a and d−2m=a−a_b>0. The smaller problem now has (m,d) as its source and target. While n≥n₀/2, a<n/10, hence d≤s_n/2≤s_m and the induction inequalities hold. In either branch a≥a₀ implies s_a−4a≥2m−1, and D≤s_n gives s_n−D+n+1≥n+1>m.

There are fewer than 2 log₂(n₀) nonterminal steps since each target decreases by a factor strictly larger than two and D₀<n₀². Before the terminal step, the total dimension drop is bounded by 2(4√n₀+12)log₂(n₀)<n₀/2 for n₀≥2²⁰. Therefore every nonterminal source dimension is large enough for the stated arithmetic; no circular threshold is needed. Reversing the finite steps, using analytic Clifford bases and the analytic lifting construction, proves the theorem.

## Dimension four, with an ordinary flag

Take n=4, r=5, a=3, m=1. The rows of A are e₁,e₂,e₃,e₁+e₂,e₁+e₃. Let U identify R² orthogonally with (im A)^⊥ and G(y)=(cos y,sin y). The construction gives an embedded flat T⁴ in R¹⁰ with full first normal rank. It even has a fixed good hyperplane in tangent coordinates, H={dy=dt₂+dt₃}. As ε→0 the five radial shapes on H tend uniformly to u_j², five independent forms missing the cross monomial dt₂dt₃. The old normal shape is a nonzero multiple of dy², giving the sixth independent form on H. Thus all points have an ordinary flag for sufficiently small ε.
