# A superlinear lower bound for generically displaced coordinate pairs

For h variables over the reals let I(a)=⋂_(i<j)(x_i−a_ij,x_j−a_ji) and let δ(h) be the least ordinary degree with a nonzero polynomial for generic independent real offsets. For every finite field size q with h≤q²,

    δ(h) ≥ Σ_(d=1,…,q) max(h−dq,0).

In particular δ(q²)≥q²(q−1)/2. Taking the least power of two q≥√h gives δ(h)≥h^(3/2)/4−O(h) for every h and proves δ(h)/h→∞. Taking primes q=(1+o(1))√h by the prime number theorem improves the all-h leading lower coefficient to 1/2. Only the labels use a finite field: the witnessed restriction maps and polynomials themselves are over the real numbers.

**Construction.** Choose h distinct affine functions l_i(s)=m_i s+b_i over F_q. Order the q inputs and identify their ranks with distinct real labels 1,…,q. When l_i and l_j agree at an input s, set a_ij=a_ji equal to its real label. There is at most one such input. Assign arbitrary real labels to parallel pairs. The following property holds simultaneously for each d. Among any dq+1 vertices, if every vertex chooses a label from 1,…,d, two chosen graph points coincide: there are only dq possible (input,output) pairs. Their two affine functions intersect there, and their assigned edge captures both chosen labels.

**Reading off a leading exponent.** Take a nonzero P in the ideal for this single specialization. Fix a degree-compatible monomial order and let its leading monomial be x^α. For each d independently put φ_d(z)=Π_(s=1,…,d)(z−s). The polynomials

    Π_i φ_d(x_i)^{β_i} x_i^{γ_i},     β_i≥0, 0≤γ_i<d,

form a triangular basis, since they are monic with distinct leading monomials indexing all exponents. Write P=Σ_β Π_i φ_d(x_i)^{β_i} R_β(x), with R_β of individual degrees <d. The block corresponding to β_i=floor(α_i/d) is nonzero, by triangularity. If two vertices i,j have offsets in the d labels, evaluating P on their assigned affine flat kills all terms with β_i or β_j positive. Uniqueness of the same triangular basis in the other variables implies that each eligible R_β vanishes on this flat separately.

If more than dq indices of the selected β vanish, choose labels from 1,…,d for all variables arbitrarily. Among those indices some assigned edge matches by the graph-point property. Hence R_β vanishes at every point of the d^h grid; its individual degree bounds force it identically zero, a contradiction. Thus for this same α one has #{i:α_i<d}≤dq simultaneously for every d, despite using different triangular bases. Sum #{i:α_i≥d} over d to obtain the claimed total-degree bound.

For D below the displayed integer, restriction from all polynomials of degree ≤D to the direct sum of the affine-flat polynomial spaces is therefore injective at the constructed real offsets. The matrix in ordinary monomials has polynomial entries in the offsets, so a full column minor remains nonzero on a real Zariski open. Intersect with distinct offsets within each coordinate; that open is nonempty. No distinctness assumption is imposed on the rank witness. The numerical lower bound follows also from Σ_(d≥1)(h−dq)_+ ≥ h²/(2q)−h/2 by summing the arithmetic progression. No exact finite-dimensional value or matching upper asymptotic is asserted.
