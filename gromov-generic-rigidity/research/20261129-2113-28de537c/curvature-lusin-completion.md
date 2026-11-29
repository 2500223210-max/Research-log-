# Pointwise numerical completion of a mixed-order distributional system

On an open set \(\Omega\subset\mathbb R^n\), let \(b\in L^1_{\rm loc}(\Omega;\mathbb R^m)\), let \(a_j\in W^{d_j,2}_{\rm loc}\) be finitely many vector columns of that same target dimension, and let \(u_j\in L^2_{\rm loc}\) be scalar. Here source dimension is arbitrary and \(|\alpha_j|=d_j\). Define the product distribution \(a_jD^{\alpha_j}u_j\) by integrating \(u_j\) against \((-1)^{d_j}D^{\alpha_j}(a_j\cdot\varphi)\) for smooth compactly supported vector tests. If
$$
 b=\sum_j a_j D^{\alpha_j}u_j
$$
as distributions, then almost everywhere
$$
 b(x)-\sum_{d_j=0}a_j(x)u_j(x)\ \in\
 \operatorname{span}\{a_j(x):d_j>0\}.
$$
Thus there is a simultaneous numerical completion of the positive-order scalar slots in all m equations. Repeated copies of one and the same derivative slot can first be collected into one column. No pointwise value of a distributional derivative is asserted. The proof needs neither a Sobolev embedding nor an extension of jets from closed sets.

Move the order-zero terms to the left; these products are locally integrable. Order the remaining columns by decreasing \(d_j\), breaking ties by their indices. At each point greedily retain a column if it increases the current rank. Partition measurably according to this pivot list and chosen nonzero row minors of each pivot prefix. Refine countably by bounds on the column values and reciprocal absolute pivot minors. Thus on each stratum a nonpivot \(a_j\) is a combination with bounded scalar coefficients of earlier pivots, all of order at least \(d_j\). Empty prefixes simply give zero. Work at density points of each stratum which are simultaneous \(L^2\)-Lebesgue points of all weak derivatives of the columns (up to their own orders), of all \(u_j\), and ordinary Lebesgue points of the new left side b. These form a full-measure set.

For clarity the elementary mean-square Taylor estimate at such x is
$$
 \|D^i(a-P_x)(x+\cdot)\|_{L^2_{\rm avg}(B_\epsilon)}
      =o(\epsilon^{d-i}),\qquad 0\le i\le d,
$$
where \(P_x\) is the polynomial with the values of all weak derivatives through d at x. At top order this is differentiation of integrals. For an induction step, Poincaré gives the required bound on the oscillation about the mean from the derivative bound. The absolute value of the mean is bounded by telescoping its differences on concentric dyadic balls to its value zero at x. Each difference is at most a dimensional constant times the oscillation on the larger ball, and the geometric series converges at every lower step because \(d-i>0\). This proves the estimate componentwise.

At the fixed x replace every pivot by its own Taylor polynomial \(P_i\) of degree \(d_i\). Use a single tuple of smooth weight rows \(\theta(y)\) annihilating **all** these polynomial columns for y near x, with the values \(\theta(x)\) spanning the full left nullspace. A fixed nonzero pivot minor stays invertible near x; one may solve for its coordinates and prescribe the remaining row coordinates as standard unit vectors. Alternatively clear the minor to obtain polynomial weights. Only smooth tests will be used. Fix one such row. For each positive-order column put \(f_j=\theta a_j\in W^{d_j,2}_{\rm loc}\) near x. On the stratum and a ball of radius \(\epsilon\), a nonpivot \(f_j\) is bounded in absolute value by a fixed constant times the sum of \(|a_i-P_i|\) over its earlier pivots, because their polynomial parts are killed exactly. The same bound for a pivot holds with its own polynomial. Consequently
$$
 \left(\frac1{|B_\epsilon|}\int_{B_\epsilon(x)\cap{\rm stratum}}|f_j|^2\right)^{1/2}
 =o(\epsilon^{d_j}).
$$
No differentiability of the numerical combination coefficients on the stratum is used.

On the entire ball the product of the smooth weight with the individual Sobolev column has the mean-square Taylor expansion through \(d_j\), by the product rule applied to the Taylor estimate. Its Taylor polynomial must vanish identically. Indeed a nonzero lowest homogeneous component of degree \(k\le d_j\), rescaled by \(\epsilon^{-k}\), has positive limiting mean-square norm on the stratum: it has positive norm on the unit ball, and the relative complement of the stratum tends to zero. This contradicts the preceding estimate. In particular \(\|D^i f_j\|_{L^2_{\rm avg}(B_\epsilon(x))}=o(\epsilon^{d_j-i})\) for \(0\le i\le d_j\).

Finally test the original vector identity with \(\theta(y)^{\mathsf T}\rho_\epsilon(y-x)\), for a smooth unit-mass bump supported in the ball. The definition of the product distribution, the ordinary weak product rule with the smooth bump, and Cauchy–Schwarz bound its j-th contribution by
$$
 C\|u_j\|_{L^2_{\rm avg}}
       \sum_{i=0}^{d_j}\epsilon^{-(d_j-i)}
                \|D^if_j\|_{L^2_{\rm avg}}=o(1).
$$
The first factor stays bounded and every summand tends to zero. No subtraction of a constant from \(u_j\) is necessary because the full \(d_j\)-jet of \(f_j\) vanishes. The left side converges to \(\theta(x)b(x)\). All left null rows therefore kill b(x), proving the claimed completion. This argument applies in every source dimension; the smooth pivot rows, chosen separately for each x, only occur in legitimate distribution tests.
