# A transverse square fold: C² suffices, C¹ fails even after C⁰ alignment

Author calculation, pending independent review. Compact local boxes; shrink their interiors when passing to derivatives. All endpoints are smooth, with no prescribed singularity type for competitors. Results concern complete induced metrics and target dimension equal to the source dimension. The upper estimate also holds for q≤n under the q-column minor assumptions in end-stability-audit-and-corank-one.md.

**Upper bound.** Suppose g_j→f uniformly after one-motion normalization, their metrics m_j→m_f in C², rank df≥q−1, and at every deficient point a q-column determinant vanishes transversely. Then dg_j→df uniformly on smaller compacta. In fact the Hessians of the normalized maps are locally uniformly bounded. On compact regular subsets, the first Christoffel formula bounds the Hessian from the C¹ metric and a uniformly invertible q-column frame, giving uniform convergence of the derivatives there.

Fix a deficient point, with n source variables and q ambient dimensions. Choose q−1 independent columns, arranged as a matrix U, and one last column w, of the indicated competitor frame J (use constant adapted coordinates if necessary). Set G=UᵀU, d=Uᵀw and D=det m_{JJ}. The fixed transverse source coordinate t need not occur in J. In a small box ∂ttD_f>c>0 because D_f is the square of a simple determinant. Both transverse faces are regular and, by regular-subset C¹ convergence, the two face determinants of dg_{j,J} have opposite signs. On each line there is a zero t_j; C² convergence makes D_j uniformly strictly convex on that line and D_j≥c′|t−t_j|², with no need for derivatives of t_j.

For H=∂ab g_j, compute c=UᵀH and c_w=w·H by the first Christoffel formula (first derivatives of the measured metric). The residual

    R=c_w−dᵀG⁻¹c=(w−UG⁻¹d)·H

has bounded t derivative using only the C² bound, since G is uniformly invertible. It vanishes at t_j. The length of the perpendicular column w−UG⁻¹d is sqrt(D_j/det G), at least a constant times |t−t_j|. Its nonzero multiples span the one-dimensional perpendicular space. Thus the perpendicular part of H is uniformly bounded; the parallel part is UG⁻¹c and is bounded as well. Continuity of each smooth H extends its bound to t_j. Arzelà–Ascoli on smaller boxes and uniqueness of the given uniform limit finish the proof. The q=1 case also follows from the direct small-speed argument in the previous note with uniform metric control, assuming C⁰ alignment.

**Failure with a C¹ metric in dimension two.** Choose x near zero and a smooth unit-speed curved plane arc γ₀ with tangent T₀=exp(iψ(x)) and unit normal N₀=iT₀, using complex notation for the Euclidean plane. On a fixed small box take
     
    f(x,t)=γ₀(x)+(t²/2)N₀(x).

It has a transverse fold at t=0. With ψ(x)=x its wall contains a circular arc and has full affine span. Construct gδ→f uniformly, m(gδ)→m(f) in C¹, but with a fixed angle of derivative discrepancy at the origin. Let δ→0, L=δ⁴ and ε=δ². Choose a(t)=1 near 0, supported in |t|<δ, with its derivatives of orders one and two bounded by C/δ and C/δ². Choose h(t) equal to zero for |t|≤δ and to t²/2 for |t|≥2δ, with |h|≤Cδ², |h′|≤Cδ, |h″|≤C on the transition band. Take an even smooth angle θ, identically 1 near zero, supported in |x|≤L and satisfying |xθ′(x)|≤Cε, 0≤θ≤1. Explicitly use χ(ε log(L/|x|)), where χ is smooth, zero on (−∞,0] and one on [1,∞); extend by one at x=0. Set
     
    Γ(x,t)=γ₀(0)+∫₀ˣ exp(i[ψ(u)+a(t)θ(u)]) du,
    gδ(x,t)=Γ(x,t)+h(t)N₀(x).

When |t|≥δ the curve Γ equals γ₀. The transition metric is diagonal, with entries (1−ψ′h)² and h′². These differ from the entries for t²/2 by O(δ) in C¹ on fixed compact boxes (differentiate explicitly using bounded ψ′,ψ″). On |t|<δ write T=Γ_x, N=iT and V=Γ_t. There the metric entries are 1, T·V and |V|². With b=min(|x|,L), the integral formula gives |V|≤Cb/δ, |V_t|≤Cb/δ², |V_x|=|T_t|≤C/δ. Since T·V_x=0 identically,
     
    |∂x(T·V)|=|(ψ′+aθ′)N·V|≤C(L+ε)/δ.
    |∂t(T·V)|+|∂x |V|²|≤CL/δ²,     |∂t |V|²|≤CL²/δ³.

The values themselves tend to zero, and the core metric of f converges on this shrinking band in C¹ to the constant diag(1,0). This verifies the full C¹ claim. The positions differ by O(L+δ²) globally on the box. But gδ,x(0,0)=exp(i)T₀(0), a fixed rotation from f_x(0,0). Any motions aligning in C¹ on a smaller fixed box would tend to identity by evaluation at affinely independent fixed regular points, where gδ=f for small δ. The angles at the origin contradict such alignment. Taking a Cartesian product with the identity gives the same failure in every equal dimension n≥2. Competitors may have a rank-deficient open strip; no conclusion for competitors required to have only transverse folds follows from this example.

The C⁰ alignment hypothesis is essential for the upper estimate as stated. For a flat wall f=(x,t²/2), competitors (x,∫₀ᵗ sqrt(s²+ε) ds) give a constant metric error εdt² tending to zero even in C∞, with a limit differing from f by incompatible motions on the two sides. This flat-wall example also applies in one dimension. The curved-wall C¹ obstruction above already converges in C⁰ to the prescribed endpoint. Sharpness here refers to the integer sequence C¹,C² and does not decide intermediate Hölder or Dini scales.
