# A Hilbert tail bound for all rational symbol ranks

Write m=n+δ, B_s=binom(n+s,n), and let A be the m-by-n linear-symbol matrix. In this note 1≤δ<n and the ideal of maximal minors has grade δ+1. The latter holds for general graph Hessians by the fixed-covector Schubert incidence (the rank-drop ideal has the expected height, counting the affine origin). All dimensions concern a single marked point. The notation (a)_k means a falling factorial.

Let C_s be the ordinary order-at-most-s compatibility row space, and t the rational rank of all its genuine leading rows. Its order filtration embeds its associated graded degree by degree in the polynomial kernel E of A transpose. The elementary alternating minor rows of degree n span E over the rational function field, by choosing one invertible n-row pivot. Select δ−t of these independent in the quotient by the rational span of the leading rows. All polynomial multiples of these chosen rows remain independent there. Consequently
$$
\dim C_s\leq \dim E_{\leq s}-(\delta-t)B_{s-n}.
$$
This works even though the compatibility rows themselves have variable order and their leading rows need not form a polynomial module. In rank one one may additionally bound by B_{s−n}, since a primitive generator divides any row in the rational line coordinatewise over the factorial polynomial ring, and the smallest nonzero syzygy degree is n. That special bound can be sharper.

The exact Buchsbaum–Rim resolution gives the Hilbert numerator of E as z^n times a polynomial T(z) of degree at most δ−1 (the first relation has degree n and the remaining maps are linear). Since coker(A transpose) is supported in codimension δ+1, exactness gives
$$
 z^n T(z) = (n+δ)-n/z + O((1-z)^{δ+1})
$$
at z=1 (the harmless shift by one in the presentation accounts for 1/z). Expanding after division by z^n gives exactly
$$
 T(z)=\sum_{k=0}^{δ-1}(δ-k)\binom{n+k-1}{k}(1-z)^k .
$$
The degree-δ coefficient already vanishes. The cumulative dimension follows by multiplying by (1−z)^{−n−1} and extracting degree s. In particular for s≥n the coefficient from each k, divided by B_{s−n}, is (δ−k)binom(n+k−1,k)(n)_k/(s)_k.

For completeness, extending this last sum through k=n gives exactly mB_s−nB_{s+1} before dividing by B_{s−n}. Indeed the identity
$$
 \sum_{k=0}^n\binom{n+k-1}{k}\binom{s-k}{n-k}=\binom{s+n}{n}
$$
is the coefficient of X^n in (1+X)^s times (1−X/(1+X))^{−n}. Weighting the kth term by k multiplies the series by nX after substitution, giving n binom(s+n,n−1). This proves the claimed linear combination by Pascal. Thus define the positive tail
$$
 T_{n,δ,s}=\sum_{k=δ+1}^n(k-δ)\binom{n+k-1}{k}\frac{(n)_k}{(s)_k}.
$$
With any certified lower bound K on the dimension of the ordinary truncated input kernel, the rank defect satisfies
$$
 δ-t\le T_{n,δ,s}-K/B_{s−n}.
$$
Here K counts linearly independent projected Killing inputs when these have been verified on the marked jet. Setting K=0 already yields the following estimates.

For s≥n one has (n)_k/(s)_k≤(n/s)^k and binom(n+k−1,k)≤(2n)^k/k!. Put h=δ+1. If s≥6e n²/h then, for k≥h, the kth unweighted term is at most (2en²/(sk))^k≤3^{−k}. The tail is at most (9/4)3^{−h}<1. Thus full rational rank is forced in O(n²/δ) marked order uniformly in 1≤δ<n. The earlier n²−1 bound or the exact positive finite sum gives better small-defect numerical bounds. For fixed δ and n²/s→x>0 the tail tends to Σ_{k>δ}(k−δ)x^k/k! by the same factorial majorant. Thus any x with this tail <1 asymptotically permits s≈n²/x. For δ=2 the separate rank-one line bound remains available.

When δ≥n the expected affine grade δ+1 exceeds the number of variables. The displayed exact resolution argument then has no such hypothesis available. A generic fixed projection to n+(n−1) output slots retains an expected-grade matrix, giving the corresponding O(n) sufficient order for recovering rows in that quotient. To infer full measured row recovery use a finite family of such generic output projections whose kernels intersect trivially for the constant Hessian class, applying the fixed-line no-constant-image test separately in each quotient. This last argument concerns constant Hessian recovery and does not claim full rational symbol rank of the original row space or an O(n²/δ) order for superlinear δ.
