# Euclidean graph realization

The source SHA256 is 1e8b8c24708b359f7e6b5df2795daccaf603d875141db0f1d2c7c0dbc01a4208. Imports use GraphGeometry 30182bc7e834834a0a03599a46f997e1da087c731b8b45e7ba8726d7c9824015, SmoothResidual 66911560a2eb3d413b88bc341d40deff142856c9426e411683207c19dc6e9b66 and PullbackCoordinates 0c10ee85b6a31630820a19a68e4549263995edd41398a62a592e4fb6ddc1182c.

The finite-L² graph has the absolute polynomial coordinates of the fixed paper (equation graph). Differentiating its horizontal component functions recovers every source component of every tangent vector at every point. This proves injectivity of the Fréchet and manifold derivatives. On the all-nonzero coordinate locus the actual first and second derivative vectors (one copy per packed Hessian row) span the Euclidean target. Orthogonality in the target makes the ordinary coordinate vector of an annihilator solve graphColumnMap w = 0. The previously verified rank theorem forces this vector to vanish. The result is pointwise and includes the all-ones center. No arbitrary graph, density, or generic pencil premise enters.

Lean 4.36.0 and the repository-pinned mathlib successfully ran the following commands from lean:

    lake build GenericRigidity.Algebra.EuclideanModel
    lake env lean ../research/20261201-1945-36fe445b/euclidean-model/Audit.lean

The build reported 5333 jobs. The audit tested all public definitions and theorems including a concrete k=0 target dimension of 2 and the spanning theorem specialized at the two-dimensional all-ones point. The proof used explicit componentwise projections of finite sums after simp alone left unevaluated function sums. No unresolved proof holes remain in this module.
