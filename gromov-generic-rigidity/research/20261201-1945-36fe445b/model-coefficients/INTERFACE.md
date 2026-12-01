# Explicit model coefficient equivalence (root, v1)

Own source: Algebra/ModelCoefficientEquiv.lean. Fixed inputs: PrimaryModelSpan hash4935d028af7de1d5e253255e1bdc47ec98388ab376396fbc213be352b7a16ac3, ModelKernelSpan hash3f92d9247bcfa1645c748e4a09feb8543407e5a20afe7b11e18520a6aaf19e16; full paper scalar/kernel proof and all dependencies have been read. No generic-map coefficient constancy is claimed; that belongs to other sessions.

Let Coefficients k := Option (GraphGeometry.Component k) → ℝ, with none the constant. Let Kernel k be the standard LinearMap.ker of PrimaryModelKernel.residual k at ones. Define synthesis k as Fintype.linearCombination ℝ PrimaryModelSpan.generator. Prove range_synthesis = Kernel and synthesis_injective from the already checked actual-generator span and independence. Construct coefficientEquiv : Coefficients k ≃ₗ[ℝ] Kernel k, with explicit synthesis formula. For each local smooth scalar u satisfying prolonged E_F vanishing, prove ∃! a, synthesis k a = scalarJet (k+4) ones u. This strengthens the public existential endpoint to an actual unique coordinate map, not a supplied coefficient-choice premise.

All k : ℕ are included, especially k=0 (1,A,B). No file owned by another author changes. Source, proof and current axiom audit are separately checked before aggregate inclusion.
