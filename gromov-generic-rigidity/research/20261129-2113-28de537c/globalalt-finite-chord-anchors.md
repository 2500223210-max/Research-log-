# Exact chord anchors and the obstruction to finite ordinary samples

Suppose a partner g of f has already been aligned at a set A in the fixed connected source. Let d_m be the infimum of lengths of source paths measured by the common pullback metric (also defined for a degenerate semimetric). For x, suppose finitely many a_i∈A and nonnegative weights summing to 1 satisfy
[
  f(x)=sum_ilambda_i f(a_i),qquad
  d_m(x,a_i)=|f(x)-f(a_i)|quad(lambda_i>0).
]
Then g(x)=f(x). In fact each |g(x)−f(a_i)| is bounded above by d_m(x,a_i); summing squared inequalities yields
[
 |g(x)-f(x)|²lesum_ilambda_i(d_m(x,a_i)^2-|f(x)-f(a_i)|^2).
]
The barycenter identity cancels the linear displacement term. This also gives a quantitative estimate for imperfect chord visibility with perfectly aligned anchors. Points satisfying the equality can be added to A, as can its closure by continuity. A straight ruling whose two endpoints have already been aligned is the simplest example. This criterion uses no smoothness of a wall, but its exact visibility hypotheses do not follow from ordinary generic jet rigidity or connectedness.

For a sharp failure of finite ordinary sampling take n≥3, q=n+2<p, and compact source S¹×S^{n−1}. Let c(t) be the plane unit circle with unit-speed parameter and put f(t,ω)=(c(t),ω). It has full second frame everywhere: the two orthogonal normal directions are supplied by c'' and by the sphere Hessian. Given any finite sample points choose an open arc I in S¹ avoiding their parameters. Write c'(t)=exp(iθ(t)) on I. Vary θ to θ+Σb_jψ_j with three linearly independent smooth real bumps supported in I. Choose the first two supported near parameters where the circle normals are independent. Their contribution to the differential of ∫_I exp(iθ) is then two independent real vectors. The implicit function theorem gives a nonconstant one-parameter family of b near zero preserving the integral exactly. Integrating the varied unit tangent from the left endpoint produces a distinct smooth unit-speed closed curve c̃ equal to c off I, with nonzero curvature for small variations. Then g=(c̃(t),ω) has precisely the same complete metric as f, equals it off the slab over I, and is incongruent: their common image on an unchanged open set affinely spans ℝ^q.

Apply identical arbitrarily small smooth perturbations to f and g in disjoint neighborhoods of the preassigned sample points, all outside the varying slab. Such perturbations realize ordinary good jets at all samples, while by compactness C²-smallness preserves the everywhere spanning second frame and an unchanged open patch still fixes any putative motion. In particular even exact function agreement near each of finitely many ordinary anchors, full affine span on every open subset, all pairwise anchor chords, everywhere second-frame spanning and source connectedness together do not promote local recovery to global congruence. This does not affect proofs assuming dense ordinary recovery plus everywhere finite-type spanning.
