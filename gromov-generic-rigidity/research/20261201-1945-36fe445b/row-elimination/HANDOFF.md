# Exact abstract row elimination

Source Algebra/RowElimination.lean, SHA256 0096016af0b4a7cab0d9f815579525766f6f0c27c36e9559ffc21b97408677ea. Standard pinned mathlib linear maps/equivalences, Lean4.36/mathlibfc4f59e. This implements the linear-algebra paragraph following the model finite-kernel argument in manuscript00f80f4c.

For invertible selected block A and remaining block B, eliminate(w,z)=z−B(A⁻¹w) is a surjective LinearMap. Its kernel is exactly the original column graph. Every row system C annihilating that graph factors as (C∘inr)∘eliminate. If the kernels agree and the common output space is finite dimensional, C∘inr is injective and therefore bijective. rowEquiv is the genuine LinearEquiv obtained from that actual restriction; factor_of_ker_eq and inverse_factor_of_ker_eq prove both directions. The row change is computed by restricting C to complementary columns, as in the paper.

Actual pinned lake build passed cleanly (3265 jobs). All15 public declarations were audited with only standard axioms. Different-author review is graph-geometry/REVIEW_ROW_ELIMINATION.md. No new axiom or placeholder. Initial ext p descended too far through the product domain; using explicit LinearMap.ext kept p as a pair. The deprecated Real import was replaced by the current Basic.Real.Basic.

This abstract theorem does not claim that arbitrary geometric row systems have equal kernels or that point-dependent inverse fields are smooth. GraphGeometry supplies the concrete model kernel equality; ModelElimination is actively constructing the selected rows, and MatrixVanishing handles local prolongation. General f rational dependence and the nonzero rank-minor transfer remain outside this module.
