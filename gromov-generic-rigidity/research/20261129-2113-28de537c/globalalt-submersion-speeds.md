# Exactly n directional speeds suffice when q<n

New derivation, pending independent review. Fix n≥2, 1≤q<n, a shared affine source chart, and observe the n functions |∂_i f|². At a generic finite jet these determine every actual smooth partner germ up to a Euclidean motion. Pairing this with the q≥n projected theorem gives the sharp local threshold max(n,q+1) among lists of fixed directional squared speeds in the subcritical range q<n(n+1)/2.

Work at a generic submersion f with first q columns f_i independent. For each j=q+1,...,n consider the q+1 selected speeds on axes I_j={1,...,q,j}. (When all speeds are known these are known.) Monomial counting on M-jets gives a nonzero universal polynomial relation, since (q+1)binom(n+M,n)>q binom(n+M+1,n) once M+1>qn. A least-degree identity has nonzero principal row λ(ξ) at generic f, at its true order k. Impose these finitely many dense opens. In case k=0 the same first-variation argument below works; in fact the independent speeds alone admit no order-zero relation.

For actual equal-speed g, variation by an ambient constant times (ξ·x)^(k+1)/(k+1)! gives

    sum_{i∈I_j} λ_i(ξ) ξ_i f_i = 0,
    sum_{i∈I_j} λ_i(ξ) ξ_i g_i = 0.

The row is shared because it depends on the measured metric jet only. Over the rational covector field the first relation is nonzero (each coordinate ξ_i is a nonzero polynomial). The columns f_i have rank q over the reals, so their scalar dependence is one-dimensional already over the rational extension. For signed real minors c_i of the q×(q+1) column matrix this gives λ_i ξ_i=F(ξ)c_i with a single nonzero rational F. The second equation then says sum c_i g_i=0. Since c_j≠0, the relations for all j>q span ker df. Hence ker df⊂ker dg throughout a sufficiently small good patch. In submersion coordinates (f,x_(q+1),...,x_n), g factors on a product neighborhood as G(f), with G smooth. No assumption on dg was made.

Let Z=∂_(q+1)−sum_{i≤q}b_i∂_i where the smooth b_i solve df(Z)=0. Equality of the first measured speed gives

    < C(f), f_1 f_1ᵗ >=0,        C=(dG)ᵗdG−I.

Repeated Z derivatives do not differentiate C(f). For a generic finite f-jet the symmetric matrices Z^j(f_1 f_1ᵗ), through a fixed finite order, span all symmetric q×q matrices. This is a rational rank condition, denominators powers of the submersion minor. A real polynomial witness at the origin is f=A(t)(x₁,...,x_q)ᵗ, t=x_(q+1), with first column a(t)=(1,t³,t⁹,...,t^(3^(q−1)))ᵗ and remaining columns e₂,...,e_q. Along the fiber x₁=...=x_q=0 the field Z equals ∂_t; f_1=a(t). The monomial exponents in the distinct unordered entries of a(t)a(t)ᵗ are all different, by uniqueness of sums of powers of three including the exponent zero and repetitions. Therefore the derivatives isolate every symmetric coordinate (q=1 is immediate). Intersect this nonempty open with the independent principal-row opens. At every good point C(f)=0, giving C=0 on an open set of submersion values. The local Euclidean isometry G has zero second derivatives (differentiate its orthonormal frame, using mixed derivative symmetry), so G is a single Euclidean motion on a smaller connected neighborhood.

With fewer than n fixed directions their span is proper, independently of the target dimension. Adding a nonconstant vector-valued function of transverse coordinates does not change any directional measurement; choose the perturbation so the full metric changes, precluding congruence. Thus n is necessary here. For q=n, the q+1 projective-frame proof works with H=0, and the noncharacteristic analytic lower example still applies with no normal components. As before, the local upper result can be fed into the fixed-domain constant-direction atlas mask and gluing argument.
