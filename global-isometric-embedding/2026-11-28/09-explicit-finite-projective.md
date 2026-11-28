# An explicit finite distance configuration in every dimension

Let n≥3, m=n+1, P=m(m+1)/2, and D<P−1. For the fixed unit round metric on RPⁿ, put M=24mP and K₀=2+1/(8MmP). We describe at most M·binom(P,2) specified projective points, whose necessary distance constraints admit no realization in R^D whenever K≤K₀ is a bound on the extrinsic curvature of all unit-speed geodesics. In particular this excludes D=n(n+1)/2. This finite certificate has no unknown embedding branch and requires only the listed upper and lower inequalities. It covers a bounded range of K, not all K. The separate spectral result gives a larger curvature threshold without this explicit point list.

Take the P seed lines spanned by the vectors e_i and (e_i+e_j)/sqrt(2), i<j, in R^m. For each distinct seed pair with chosen unit representatives x,y, let θ=arccos(x·y)∈{π/4,π/3,π/2} and v=(y−cosθ x)/sinθ. On their unique projective line include all M lines

    [cos(jπ/M)x+sin(jπ/M)v],        0≤j<M.

These include both seed points. Identify coincident points in the union. For each cyclic polygon require adjacent image points to have distance at most h=π/M. For each cyclic separation l with 1≤l≤M/2 require the image distance to be at least L_K(lh)=(2/K)sin(Klh/2). It suffices to use K=K₀ for the test. All these inequalities hold for any genuine isometric immersion with geodesic curvature bounded by K₀: for a unit-speed image arc of length t≤π/2 its unit tangent deviates from the midpoint tangent by angle at most K₀ times distance in parameter. Projecting the chord on the midpoint tangent and integrating the cosine gives L_K₀(t); here K₀t/2<π. The same proof uses Lipschitz tangents for C^{1,1} maps.

For arbitrary Euclidean vertices z_j of a cyclic M-gon, the discrete Fourier identity gives

    Σ_j |z_{j+l}−z_j|² ≤ [sin(lh)/sin h]² Σ_j |z_{j+1}−z_j|².

Indeed for every discrete mode k the ratio of amplitudes is |sin(lkh)|/sin(kh), maximized at k=1 or M−1. For l≥2 reflect kh into [h,π/2]. On [h,min(π/l,π/2)] the first lobe sin(lx)/sin x is decreasing (differentiate, or use strict decrease of x cot x on (0,π)). On the remainder the absolute value is at most 1/sin(π/l), which is at most the first lobe's value at π/(2l) and hence at most its value at h. The case l=1 is an identity.

Write δ=K₀−2. For t≤π/2, L₂(t)=sin t and L_K(t)=2∫₀^{t/2}cos(Ks)ds, implying |∂_K L_K|≤t²/4. For 2≤K≤K₀<3, 0≤L_K≤1, so |L_K²−sin²t|≤2δ. Every summand in the separation-l sum is therefore ≥sin²(lh)−2δ, and the total is at most M·sin²(lh)·(h/sin h)². Subtracting the M−1 lower bounds from this upper bound yields, for each individual pair,

    ||z_{j+l}−z_j|²−sin²(lh)| ≤ M[(h/sin h)²−1]+2Mδ.

For h≤1/4, sin h≥h(1−h²/6) gives (h/sin h)²−1≤h²/2. With the indicated M and δ, the last bound is at most π²/(48mP)+1/(4mP)<1/(2mP). It applies to all pairs of seeds.

On the seeds the ideal squared distances sin²θ are exactly those of the normalized Veronese V(x)=(xxᵀ−I/m)/sqrt(2). Its centered Gram has smallest eigenvalue on the zero-sum coefficient subspace at least 1/(4m). Indeed write coefficients a_i on the axis seeds and b_ij on the pair seeds, Σa+Σb=0. Put t_i=a_i+Σ_{j≠i}b_ij/2. Then

    |Σ a_i V(e_i)+Σ b_ij V((e_i+e_j)/sqrt(2))|² = |t|²/2+|b|²/4.

The unsigned vertex-edge incidence matrix of the complete graph satisfies ||Inc||²=2(m−1), so |a|²+|b|²≤2|t|²+m|b|²≤4m(|t|²/2+|b|²/4). If P seed distances squared differ from the ideal distances squared by at most e, then for any zero-sum unit coefficient vector α the change in |Σα_i z_i|² is at most (1/2)e(Σ|α_i|)²≤Pe/2. Since e<1/(2mP), the P seeds remain affinely independent. This requires ambient dimension at least P−1, proving the assertion.

The necessary lower chord bound used here is sharper than the quartic Taylor bound in 04-finite-distance.md. For the points listed here we assert failure of the sine lower bounds, without asserting failure of the weaker quartic list on exactly the same points.
