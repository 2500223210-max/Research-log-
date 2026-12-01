import GenericRigidity.Jets.BadParameterImage

open GenericRigidity.Jets.Ordinary
#print axioms badParameter_iff_mem_image
#print axioms badParameter_set_eq_image

open GenericRigidity.Jets
open scoped ContDiff

example {n q s : ℕ} {f : (Fin n → ℝ) → (Fin q → ℝ)} (hf : ContDiff ℝ ∞ f)
    (a : GenericRigidity.Jets.OrdinaryJet n q s) (c : Fin n → ℝ) :
    a ∈ solveParameter s f '' ({jetAt s (f + parameterPolynomial a) c} ×ˢ {c}) := by
  apply (badParameter_iff_mem_image s hf _ _ a).mp
  exact ⟨c, rfl, rfl⟩
