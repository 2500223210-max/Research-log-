# A stronger curvature gap from closed projective geodesics and a finite fourth-moment design

For the unit-curvature real projective M=RP^n set m=n+1 and d=m(m+1)/2−1. For every C² isometric immersion F:M→R^D with D<d, put K=sup_{|v|=1}|II(v,v)|. Then

    K ≥ 2 + 16 sqrt(d−D) / [π³ m(m+2)].

At D=n(n+1)/2 this gives a gap of order n^(−3/2). It applies simultaneously to all harmonic degrees and all realizations. The argument below produces one explicit finite set of points for each n, of size at most m+4m², where the necessary global chord bounds fail for any proposed smaller K. The estimate and finite set concern a bounded range of curvature. They do not exclude a smooth immersion with unrestricted K.

## Closing a geodesic controls both sides of its squared chord

Let γ be the image of any projective geodesic, parametrized with unit speed and period π. Its tangent T has mean zero over a period and |T'|≤K. One has K≥2 by the periodic Wirtinger inequality for the mean-zero vector T and |T|=1. Write δ=K−2. For s,t on the parameter circle, let r be the shorter circular distance (0≤r≤π/2). Spherical distance of the unit tangent vectors is at most min(π,Kr), so

    e(s,t)=T(s)·T(t)−cos(2(s−t)) ≥ −δ r.

Here cos(2r) and cos(min(π,Kr)) differ by at most δr by the 1-Lipschitz property of cosine. The integral of e(s,t) in t is zero for every s. The negative part has integral at most δπ²/4 since the integral of r around the circle is π²/4. The positive part has the same integral. Consequently the integral of e(s,t) on any interval in t has absolute value at most δπ²/4. Integrating also over s in the same interval of length θ gives

    ||F(x)−F(y)|² − sin²θ| ≤ δπ²θ/4 ≤ δπ³/8,

where θ is the intrinsic projective distance between x and y. Every pair lies on a single closed geodesic, so this is a uniform constraint for all pairs. The reference squared chord is the double integral of cos(2(s−t)), namely sin²θ. Whole-circle closure is what makes the upper bound available.

## Centering the distance kernel and forcing its rank

Use the probability measure with mass 2/(m+2) spread uniformly across coordinate axes and mass m/(m+2) on sign vectors x=(±1,…,±1)/sqrt(m) with equal probabilities. Identify antipodes. Then E xxᵀ=I/m and

    E x_i x_j x_k x_l = (δ_ij δ_kl + δ_ik δ_jl + δ_il δ_jk)/[m(m+2)].

Indeed all sign-odd monomials vanish; the diagonal fourth moment is 3/[m(m+2)] and the two-pair moment 1/[m(m+2)]. One may use all sign vectors or the smaller explicit family below.

The ideal positions V(x)=(xxᵀ−I/m)/sqrt(2) in W=Sym²₀ R^m have squared chord sin²θ and mean zero. The fourth moments give E[V⊗V]=I_W/[m(m+2)]. Thus the centered ideal Gram integral operator in the finite probability space has exactly d nonzero eigenvalues, each 1/[m(m+2)]. The centered Gram operator of any R^D positions has rank at most D. Their Hilbert–Schmidt distance is at least sqrt(d−D)/[m(m+2)], by restriction to the kernel of the competing Gram on the ideal rank-d space, or by the least-rank approximation theorem. On the other hand, centering a squared distance kernel on both variables and multiplying by −1/2 gives the Gram. Orthogonal centering contracts the Hilbert–Schmidt norm. The uniform pointwise squared-distance error π³δ/8 thus bounds the Gram error by π³δ/16. This proves the gap and the finite certificate.

For a polynomial-size point set let q=2^t be the least power of two with q≥m and choose distinct c_i∈F_q. Draw a,b independently uniformly from F_q and take signs s_i=(−1)^Tr(a c_i + b c_i³), with field trace to F₂. Any two distinct indices give zero expected product. Four distinct indices do also: if their sum is nonzero the a-average vanishes; if it is zero, their sum of cubes is (c_i+c_j)(c_i+c_k)(c_j+c_k)≠0, so the b-average vanishes. This suffices for all second and fourth moments, including repeats. A common independent sign can be added without changing the projective points. Counting possible coincident points with their combined weights, there are at most m+q²≤m+4m² seeds. Their coordinates, weights and both necessary chord bounds are specified independently of F. This improves the size and the curvature range of the discrete test in note 09 by using each whole geodesic once in the derivation of a pairwise bound.
