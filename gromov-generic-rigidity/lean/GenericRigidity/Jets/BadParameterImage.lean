module

public import GenericRigidity.Jets.PolynomialTrivialization

/-! Bad parameters of the actual polynomial perturbations as an image of jet-point pairs. -/

public section

namespace GenericRigidity.Jets.Ordinary

open scoped ContDiff

variable {n q : ℕ}
local notation "E" => (Fin n → ℝ)
local notation "F" => (Fin q → ℝ)

theorem badParameter_iff_mem_image (s : ℕ) {f : E → F} (hf : ContDiff ℝ ∞ f)
    (B : Set (Jets.OrdinaryJet n q s)) (U : Set E) (a : Jets.OrdinaryJet n q s) :
    (∃ x ∈ U, jetAt s (f + parameterPolynomial a) x ∈ B) ↔
      a ∈ solveParameter s f '' (B ×ˢ U) := by
  constructor
  · rintro ⟨x,hx,hB⟩
    exact ⟨(jetAt s (f + parameterPolynomial a) x, x), ⟨hB,hx⟩, solveParameter_jetAt s hf a x⟩
  · rintro ⟨⟨J,x⟩,⟨hJ,hx⟩,rfl⟩
    exact ⟨x,hx,(jetAt_solveParameter s hf J x).symm ▸ hJ⟩

theorem badParameter_set_eq_image (s : ℕ) {f : E → F} (hf : ContDiff ℝ ∞ f)
    (B : Set (Jets.OrdinaryJet n q s)) (U : Set E) :
    {a | ∃ x ∈ U, jetAt s (f + parameterPolynomial a) x ∈ B} =
      solveParameter s f '' (B ×ˢ U) := by
  ext a
  exact badParameter_iff_mem_image s hf B U a

end GenericRigidity.Jets.Ordinary
