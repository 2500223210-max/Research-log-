# Detecting all constant Hessian columns at high defect

Use the full metric graph operator of pointwise-full-symbol.md. Write W for its m=n+δ dimensional output row space of quadrics, and b_j(k)=binom(k+j,k). A sufficient marked order for constant Hessian recovery, for δ≥n−1, is
$$
 O\!\left(\min\{n,(n^2/(n+δ))\log(2n)\}\right).
$$
This concerns actual variable-coefficient compatibility rows and arbitrary partners. It does not assert the same order for full rational symbol rank.

**Hyperplane capacity.** For a hyperplane U in W, let k_s(U) be the dimension of the kernel of the constant-coefficient operator j^s(sym d projected to U*) on polynomial covector fields of degree at most s+1, including constant inputs. Its marked annihilator has dimension (m−1)b_s(n)−n b_(s+1)(n)+k_s(U). If some fixed nonzero output column escapes all actual leading-symbol tests, each graded piece of the order filtration of the ordinary annihilator injects into the corresponding homogeneous coefficient-kernel for the fixed hyperplane U annihilating that column. Thus the preceding number bounds its entire dimension. The actual annihilator has dimension at least m b_s(n)−n b_(s+1)(n)+K, where K≥n counts the ordinary input kernel. It suffices that max_U k_s(U)<b_s(n)+K. No ordinary rows at the special symbol need survive specialization. Kernel dimension is upper semicontinuous in (W,U), and the flag-to-Grassmann projection is projective. Therefore a strict uniform bound at one W yields it on a generic open neighborhood in the algebraic sense.

**Diagonal torus reduction.** Choose W spanned by distinct coordinate monomials. The diagonal torus acts on its projective hyperplanes with distinct weights. Each orbit closure contains a coordinate hyperplane (choose a one-parameter diagonal with all weights distinct). Upper semicontinuity gives max_U k_s(U) at some coordinate hyperplane. Only deletion of a single measurement needs consideration.

**Combinatorial witness.** Put B=ceil(16n²/m). When B>n/8, or ceil(40B log(2n))>n, the earlier 2n−1 estimate already has the asserted asymptotic size. Otherwise partition indices into B blocks differing by at most one in size, and choose a connected graph on the blocks with a triangle and maximum degree three, for instance a triangle with a path attached to one vertex. Select every coordinate product across adjacent blocks. The number selected is at most (3B/2)ceil(n/B)^2≤6n²/B≤m. Include arbitrary remaining coordinate monomials up to m.

For an input monomial x^(β−e_i) in component i use multidegree β, so |β|≤s+2 and β_i>0. A measured off-diagonal pair i,j on the support gives the equation β_j c_i+β_i c_j=0. Thus c_i/β_i alternates sign across each edge. When every block contains at least three distinct indices of the support, the induced graph is connected and contains an odd cycle even after any single edge deletion. Indeed each complete bipartite link between occupied adjacent blocks remains connected after deletion; the block triangle has three disjoint choices of vertices in each block and admits a triangle surviving the deletion. Hence this multidegree contributes zero. Extra selected edges or loops can only reduce the kernel.

**Counting.** Each exceptional β uses at most two distinct indices in some block, so there are at most B n² b_(s+2)(n−a+2) possible β, a=floor(n/B), for all degrees combined. Each supplies at most n input coefficients. For s≤n, n≥2,
$$
 \frac{b_{s+2}(n-a+2)}{b_s(n)}
 \le (3n)^2\left(\frac n{n+s}\right)^{a-2}
 \le 9n^2\exp(-s/(4B)).
$$
The first inequality increases degree by two and then removes a−2 variables one at a time. The second uses a−2≥n/(2B) and log(1+s/n)≥s/(2n). Therefore k_s(U)/b_s(n)≤9n^6 exp(−s/(4B))<1 for s=ceil(40B log(2n)). This proves the announced bound. It leaves a logarithmic factor above the O(n²/δ) target in the range δ/n→∞.

**Comparison.** At remote 1d564d2 the 2050 notes penultimate-target-full-symbol.md and nonmaximal-first-orders.md use directional-node star configurations at defects two and n−1; full-symbol-line-gap.md and full-symbol-kronecker-flag.md bound rational rank by determinant and flag restrictions. Our earlier all-defect star calculation uses the entire Hilbert function from successive deletion for every 1≤δ<n to remove Buchsbaum–Rim. The present argument tests only constant columns, uses a different monomial graph, and works above the affine expected-grade range.
