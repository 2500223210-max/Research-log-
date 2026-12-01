# Dense derivative interface

Use namespace `GenericRigidity.Gluing`. In real normed spaces E, F, a C¹ map on open U and a dense set s with zero Fréchet derivative on U ∩ s has zero derivative on U and is constant on a neighborhood of each x ∈ U. For a boundaryless real C¹ manifold with charts modelled on E, a map f : M → F with ContMDiff 𝓘(ℝ,E) 𝓘(ℝ,F) 1 f and mfderiv zero on dense s is locally constant (isLocallyConstant_of_dense_mfderiv_zero). Under PreconnectedSpace M this gives f x = f y (eq_of_dense_mfderiv_zero). No compactness or inhabitant of M is required. The manifold theorem will use ordinary chartAt and pull the dense set into the chart. The field f may take values in a normed matrix space. The construction of the matrix field from frames is an external prerequisite.

Implemented additional entry points for comparing patch fields and motions:

* `mfderiv_zero_of_eventually_const (h : f =ᶠ[𝓝 x] fun _ => a)` computes the derivative of a constant germ.
* `isLocallyConstant_of_dense_eventually_const hf hs hc` takes `hc : ∀ x ∈ s, ∃ a : F, f =ᶠ[𝓝 x] fun _ => a`.
* `mfderiv_zero_of_dense_mfderiv_zero hf hs hz x` computes the extended derivative everywhere.
* The Euclidean theorems use the relative density form `U ⊆ closure (U ∩ s)`. Ambient `Dense s` implies this by `hs.open_subset_closure_inter hU`.
