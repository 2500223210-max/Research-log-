# Sharp metric stability on a domain with calibrated boundary trace

Under the divergence-form conclusion of positive-equilibrium-stresses-from-the-separating-symbol.md, let Ω be a relatively compact smooth connected domain and assume f and A smooth enough on its closure, with A uniformly positive definite. Fix Euclidean coordinates, or use one smooth background metric and density. Every W^{1,2} comparison g with the *same boundary trace* satisfies
$$
 \int_Ω |d(g-f)|_A^2=\int_Ω A:(m_g-m_f),\qquad
 \|g-f\|_{W^{1,2}(Ω)}\le C\|m_g-m_f\|_{L^1(Ω)}^{1/2}.
$$
The trace contraction on the right is signed pointwise and its integral is nonnegative. This introduces no size, closeness, second-derivative or harmonicity condition on g, which may take values in any larger Euclidean space containing the target of f. Indeed expansion of the quadratic form leaves twice the cross term ∫⟨df,d(g−f)⟩_A, which is zero by the weak equation and zero trace. Uniform positivity, boundedness of A and Poincaré give the estimate. For varying trace the exact correction on the right is −2∫_{∂Ω}⟨g−f,∂_{ν,A} f⟩. In particular the boundary trace is part of the data in this estimate.

**Optimality on every immersed positive-codimension patch, even with C² convergence.** Suppose f is smooth and q>n. Choose a smaller coordinate cube inside Ω on which f has a smooth unit normal η and a nonzero smooth cutoff χ compactly supported there. Extend by zero outside the cube and set, for integers L≥2,
$$
   v_L=L^{-2}(\log L)^{-1}\,χ(x)\sin(Lx_1)η(x), \qquad g_L=f+v_L .
$$
Both maps agree on a fixed collar of the boundary and g_L→f in C². The derivative of the oscillatory factor is perpendicular to all tangent vectors of f, so the whole *linear* metric variation is bounded by C L^{-2}/log L (indeed derivatives of χ also multiply a normal). The quadratic term is O(L^{-2}/(log L)^2). Hence the full metric difference is O(L^{-2}/log L) even in the supremum norm. The squared oscillation of χ cos(Lx₁)η has L² mean converging to ½∥χ∥²; all other terms in the derivative are smaller. Thus ∥dv_L∥₂≥c/(L log L).

The same lower bound applies after taking the best ambient motion: the rescaled derivative L log L dv_L converges weakly to zero in L² and its norm stays bounded below. Its orthogonal projection to the fixed finite-dimensional space {B df : B a constant real matrix} tends strongly to zero. This space contains every derivative discrepancy contributed by applying a Euclidean motion to f. No uniform exponent β>½ can therefore replace the square root, even inside a C² neighborhood and even using the *supremum* metric error on the right. The small perturbations preserve immersion; the example is compatible with local or compact-domain embedding when the original map is embedded. This lower bound uses a high-frequency normal variation, so it applies also to a calibrated patch having no nonzero compactly supported exact infinitesimal bending. It does not establish the optimal exponent in a parametrized class with uniform higher-than-second derivative bounds.
