import GenericRigidity.Algebra.ModelWitness
open GenericRigidity.Algebra.ModelWitness
open scoped Manifold ContDiff
#print axioms E
#print axioms N
#print axioms ones
#print axioms derivativeRow
#print axioms target_bounds
#print axioms exists_model

example : ∃ F : C^∞⟮𝓘(ℝ, E 2), E 2; 𝓘(ℝ, E 2), E 2⟯,
    (∀ x : E 2, Function.Injective (mvfderiv 𝓘(ℝ, E 2) F x)) ∧
    Submodule.span ℝ (Set.range (derivativeRow F (ones 2))) = ⊤ :=
  exists_model 2 (by decide)
