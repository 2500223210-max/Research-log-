# No universal metric identity below order 2n in maximal subcritical dimension

Author derivation, pending independent review. This is a restricted lower bound on differential order, independent of the proof of rigidity. Let n≥3, p=n(n+1)/2, q=p−1, r=q−n. For fixed parametrized source jets at a point of Rⁿ, the projected map from ordinary (M+1)-jets of smooth maps to Rᑫ to all M-jets of metrics has surjective derivative at some immersion whenever M≤2n−1. In particular no nonzero polynomial on the full metric M-jets through that order vanishes universally. The optimal ternary order is seven by jacobian-ternary-elementary.md; this argument alone only gives the lower bound six there. Base commit 3384830; the proof uses the elementary projective frame in frame-symbol.md and the graph stress calculation in jacobian-ternary-elementary.md.

**Quadratic model.** Take a real projective frame u₀,…,u_n of tangent vectors, set ℓ_j(ξ)=ξ(u_j), and choose its unique linear dependence Σ c_j u_j=0 with every c_j≠0. Write H for the space of quadrics h with h(u_j,u_j)=0 for all j. Its dimension is r, since the n+1 frame squares are independent. Choose any real basis h_a of H. Start with the graph F_a=h_a(x,x)/2 and perturb to F_a+εG_a with G_a homogeneous cubic, chosen below.

A conormal to the metric differential is a symmetric matrix polynomial T(ξ) of degree ≤M satisfying Tξ=0 and (h_a+ε Hess G_a(∂)):T=0 for every a, interpreting h_a as a constant contraction. This follows directly from the graph strain sym∂v−2Σ b_a Hess F_a and the factorial pairing; all tangential variations v and normal graph coefficients b_a are independent. Suppose unit conormals exist along arbitrarily small nonzero ε. A unit limit T⁰ takes values in H^⊥ and therefore has unique polynomial coefficients T_j along u_j². The equation T⁰ξ=0 says T_j(ξ)ℓ_j(ξ)=c_j D(ξ) for a common polynomial D. All the pairwise nonassociated linear forms ℓ_j divide D, so

    T⁰(ξ)=C(ξ)P(ξ),     C(ξ)=Σ_j c_j u_j² Π_(k≠j) ℓ_k(ξ),     deg P≤M−n.

If M<n the only possibility is zero, already a contradiction.

**Two-hyperplane intersections.** Fix indices a≠b. On the flat ℓ_a=ℓ_b=0 choose a real point τ with every other ℓ_j(τ)≠0. Such points form a nonempty relatively open set since n≥3 and every three frame vectors are independent. There is a nonzero covector η_ab annihilating the n−1 other frame vectors. The form τ⊙η_ab belongs to H, and is nonzero. Write it Σ t_i(τ) h_i; the coefficients t_i are linear in τ. Evaluating T(τ)τ=0 gives (τ⊙η_ab):T(τ)=0. Multiply the Hessian equations by the t_i, sum, divide by ε and pass to the limit. One obtains

    0=Σ_i t_i(τ) ((Hess G_i)(∂):T⁰)(τ)
     =Σ_i t_i(τ) [G_i(∂)(Q_τ P)](τ),

where the graph-stress product rule (Hess G)(∂):T=Σ ξ_iξ_j G(∂)T_ij follows by differentiating the identity Tξ=0 twice as in the ternary proof. The polynomial Q_τ(Y)=τᵗ C(Y)τ factors as

    ℓ_a(Y)ℓ_b(Y) [Π_(j≠a,b) ℓ_j(Y)] Σ_(i≠a,b) c_i ℓ_i(τ)² / ℓ_i(Y).

This expression, including its derivatives near Y=τ, has no denominator singularity there in the displayed summands. At Y=τ the final sum vanishes by Σ c_iℓ_i(τ)=0. Its derivative is −Σ_(i≠a,b)c_i dℓ_i = c_a dℓ_a+c_b dℓ_b, which is nonzero. Thus Q_τ vanishes to exactly order three at τ. Its cubic initial term is the nonzero scalar Π_(j≠a,b)ℓ_j(τ) times ℓ_a(Y−τ)ℓ_b(Y−τ)(c_aℓ_a(Y−τ)+c_bℓ_b(Y−τ)). As G_i is cubic, Leibniz gives

    0 = λ_ab(τ) P(τ),    λ_ab(τ)=Σ_i t_i(τ) (G_i(∂) Q_τ)(τ).

For each fixed flat and one such τ, the last scalar is a nonzero linear functional of the collection of cubic perturbations: some t_i(τ)≠0 and a cubic differential operator can detect the nonzero cubic initial term. Choose one real collection avoiding the finitely many resulting hyperplanes for all pairs a,b. Each λ_ab is then polynomial and not identically zero on its flat, so P vanishes identically on every pairwise flat.

**Degree barrier.** Restrict P to ℓ_a=0. The remaining n hyperplanes ℓ_b=0 there are distinct; otherwise a triple of the original linear forms would be dependent. Each restriction ℓ_b divides the restricted polynomial, by its vanishing on that hyperplane. If deg P<n the restricted polynomial must be zero. This holds for every a; hence the n+1 distinct factors ℓ_a divide P and P is zero. For M≤2n−1 this contradicts the unit limit. Therefore every sufficiently small nonzero ε gives surjectivity at the marked graph jet. The submersion theorem gives an open set of metric jets in the image, proving the stated order lower bound. No regularity of a space of isometric pairs is used.

## One more order in all dimensions

In fact no universal full metric relation exists through M=2n. The explicit ternary graph in jacobian-ternary-elementary.md proves n=3. For n≥4 add to G_i a homogeneous degree n+3 polynomial J_i, with the same small parameter ε multiplying the combined perturbation. The unit-stress limit still equals CP with deg P≤n. Repeating the flat computation now gives

    0=λ_ab(τ)P(τ)+Σ_i t_i(τ) [J_i(∂)(Q_τ P)](τ).

On rescaling τ by t the cubic term from each homogeneous P_d has total degree n+d in t, since t_i scales once, Q_τ twice and the polynomial differentiation leaves degree n+d−3. The J term from P_d has total degree d in t (zero automatically if d<3). Consequently for each d≥1 the degrees n+d occur only in the cubic term. For λ nonzero on every flat, P_d vanishes on the flats for each d≥1. This kills P₁,…,P_(n−1) as above. The remaining P_n is in a space I_n of dimension n+1, with basis g_a=Π_(j≠a)ℓ_j. Indeed restricting to ℓ_a=0 gives a scalar multiple of g_a there. Subtract the sum of these multiples for all a: the residual degree-n polynomial is divisible by all n+1 linear forms. The g_a are independent by the same restrictions. The degree-n coefficient in the last displayed identity now only couples P₀ and P_n:

    λ_ab(τ)P₀ + A_τ(P_n)=0,    A_τ(U)=Σ_i t_i(τ)[J_i(∂)(Q_τ U)](τ).

For each individual good sample τ on a flat, varying a single unconstrained operator J(∂) of order n+3 can detect every nonzero U∈I_n in this last pairing. More precisely, the linear map U↦D^(n+3)(Q_τ U)(τ) is injective: the order of vanishing of Q_τ U is at most 3+n there, since Q_τ has exact order three and U nonzero has degree n. If the indicated differential tensor were zero, all its lower derivatives would vanish too by repeated Euler contraction for the homogeneous degree-2n polynomial Q_τ U (n+3≤2n). This contradiction proves injectivity. Duality says that any linear functional on I_n can be prescribed by choosing J.

The characteristic quadrics τ⊙η_ab span H. Use the coordinate frame u_1,…,u_n and u_0 their sum. For a,b in {1,…,n}, take η_ab=e^a−e^b. As τ varies in their flat it spans all coordinate covectors other than e^a,e^b; the requirement to avoid finitely many other hyperplanes preserves the linear span. Thus the characteristic quadrics span all differences between two edges of the complete graph sharing a vertex. Edges connected via shared vertices generate all edge differences. These are exactly the zero-diagonal quadrics with total sum of off-diagonal entries zero, namely H in this frame. Hence the vectors (t_i(τ)) span the r-dimensional coefficient space.

For n≥4 one has r=(n+1)(n−2)/2≥n+1. Take n+1 good flat samples with independent t-vectors. One may assign an independent operator J(∂) to each of these samples simultaneously, by prescribing the n+1 linear combinations Σ_i t_i(τ) J_i separately. The preceding injectivity then permits A_τ to be a dual basis of I_n at these n+1 samples. Take a further good sample on a flat not previously used; there are binom(n+1,2)>n+1 flats. The resulting A:I_n→R^(n+2) still has rank n+1.

Finally the cubic perturbation parameters G_i can prescribe the λ's independently at all n+2 samples. At a sample on the (a,b) flat the corresponding functional on the cubic operators is, up to nonzero scale, the tensor product of t(τ) with the cubic R_ab=ℓ_aℓ_b(c_aℓ_a+c_bℓ_b). For the first n+1 samples these products are independent by independence of the first factors. The final product is independent of them too: if its t-vector is outside their span this is immediate; otherwise expand in the independent first factors. Every one with nonzero coefficient would then need its associated cubic proportional to the new one. Distinct flats give nonproportional cubics because the only original frame factors dividing R_ab are ℓ_a and ℓ_b, any three original factors being independent. This contradiction proves the claim. Choose the vector of λ's outside im A. The finitely many further conditions that λ be nonzero at one point of each flat avoid only proper linear hyperplanes on the cubic parameters, so can be imposed simultaneously. The last degree-n identity then forces P₀=P_n=0. This contradicts the unit limit, proving full rank at M=2n for all sufficiently small nonzero ε.

Consequently the first universal full metric relation in maximal subcritical dimension has order at least 2n+1 for every n≥3. The lower bound is attained for n=3; no sharpness for n≥4 is claimed.
