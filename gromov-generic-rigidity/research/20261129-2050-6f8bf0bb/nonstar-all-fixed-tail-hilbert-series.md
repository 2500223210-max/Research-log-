# All fixed multiplier layers on a general actual graph

In the setting of nonstar-two-step-hilbert-series.md, for all 1≤k<b with b+k<n the actual Hilbert series of Fₖ/Fₖ₋₁ equals
\[
 z^{(b-k)n+k(2n-1)}(1-z)^{-n}
 s_{(b,k)}[p_i=(n+1)-nz^i].
\]
For k=0 this computes F₀=Iᵇ if b<n; the shift is bn. The assumption on b+k is sufficient and only imposed at the vertex.

Apply a primitive Young projector of shape (b,k) to the tensor power of D=[S(−1)ⁿ→Sⁿ⁺¹] with signed permutations, as in the two-step proof. Its H₀ is the associated Schur module. At a prime where A has corank d, remove unit pivots. The local complex has length at most min(b,d)+min(k,d). Indeed realize the projector with row symmetrization applied last: in each row the totally symmetric permutations of odd entries become exterior permutations of the d-dimensional odd source. A row containing more than d odd slots therefore yields zero, by first symmetrizing that subgroup. Cancellation preserves the equivariant homotopy type, and all equivalent primitive projectors give isomorphic complexes. Ordinary corank zero gives length zero and, for k>0, zero module. Corank one gives length at most two. For general symmetric matrices, each nonvertex stratum of corank at least d has codimension at least d(d+1), by arbitrary evaluation of all A entries at each fixed nonzero ξ and the usual matrix incidence dimension. Hence the depth of every nonvertex local ring in corank d≥2 is strictly greater than the local complex length. At the vertex length≤b+k<n. The usual minimal-support acyclicity argument first at the ordinary locus (height at least two) and then at the deeper locus proves exactness in positive degree. The resolution also excludes associated primes on the deeper locus and at the vertex because of the strict depth inequality there. The local layer isomorphism in nonstar-schur-tail-filtration.md therefore extends to an isomorphism of graded modules by its surjection. For k=0 use linear type of the ordinary two-generator complete intersection and the analogous global surjection. The Euler numerator of the free complex is the Schur character at the indicated power sums: the signed Euler trace of an i-cycle on tensor slots is (n+1)−nzⁱ.

For j=K+O(1), K=n²−an+O(1), take h=j−n. Normalize by the number of degree-K monomials in n variables. For each fixed b,k the layer limit is
\[
 e^{-(1+b+k)}s_{(b,k)}[p_i=1+i].
\]
Indeed expand each pᵢ=1+n(1−z)(1+⋯+zⁱ⁻¹). A term with t factors n(1−z) contributes nᵗ times the number of monomials in n−t variables in residual degree K−(1+b+k)n+O(1), whose normalized limit is exp(−1−b−k), by factorial ratios. The i bounded shifts each give the same limit.

Write z₀=exp(−1) and cⱼ=[tʲ](1−t)⁻¹ exp(t/(1−t)), c₀=1. The extra increment above the pure powers is
\[
 \sum_{b\ge2,1\le k<b} z_0^{1+b+k}(c_b c_k-c_{b+1}c_{k-1})=0.08922529372\ldots .
\]
The expression comes from Jacobi–Trudi. Absolute convergence follows by the generating function's analyticity on every radius <1. For numerical computation group by l=b+k; its inner sum telescopes to c_{l−a}c_a−c_l, a=floor((l−1)/2), l≥3. This is a limit of fixed windows as the window increases; no uniform-in-b rank assumption is used. Add the pre-existing pure-power constant exp(1/(e−1))/(e−1) to obtain the new subleading bound in the paired-terminal count. The coefficient is sharp for this specific all-fixed-window IJ^{b−1} calculation and does not bound the full terminal kernel from above.
