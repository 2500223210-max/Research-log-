# Polynomial rank interface

The implementation works with an arbitrary type of variables σ and finite row and column types m,n. Coefficients are multivariate real polynomials. In the namespace GenericRigidity.LocalRigidity, evalMatrix A x evaluates every entry at x. For the paper this is the affine space of jet coordinates.

* exists_rank_minor takes a model x₀, a polynomial matrix A, and an equality (evalMatrix A x₀).rank = r. It chooses injective row and column maps from Fin r. The determinant P of this order-r minor is a nonzero polynomial, evaluates nonzero at x₀, and its nonvanishing implies r ≤ (evalMatrix A x).rank. The same statement includes the empty determinant.
* exists_kernel_span_locus takes a polynomial matrix A, a chart polynomial Q nonzero at x₀, and an explicitly indexed family v x k of kernel vectors. On the chart one must prove linear independence and membership in the kernel. If the kernel is their span at x₀, there is a polynomial P nonzero at x₀ such that Q is nonzero and the kernel is their span everywhere P is nonzero. For an unrestricted family take Q = 1.

Source is the rank transfer in Section 2 of the reviewed manuscript at commit 98f2a08cd9771f65dffec2af562e912dc3ec6385, blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1. The geometrical construction of a prolonged scalar operator and its rational entry formulas are separate inputs.
