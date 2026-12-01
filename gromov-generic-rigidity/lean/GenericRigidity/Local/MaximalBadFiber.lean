module

public import GenericRigidity.GraphDimensions
public import GenericRigidity.Exceptional.CombinedBadSet

/-! # The closed exceptional fiber at the maximal target dimension -/

@[expose] public section

open Set MvPolynomial GenericRigidity.Jets GenericRigidity.Exceptional
open scoped ContDiff ENNReal

namespace GenericRigidity.Local

variable {n s : ℕ}

local notation "Nₘ" => (n * (n + 1) / 2 - 1)
local notation "Jₘ" => (Fin Nₘ × JetIndex n (s+1))

/-- One closed exceptional fiber simultaneously enforces dense nonvanishing and
full first/second row rank for every smooth map section that avoids it. -/
theorem exists_maximal_bad_fiber (hn : 2 ≤ n) (hs : 1 ≤ s)
    (R : MvPolynomial (Fin Nₘ × JetIndex n s) ℝ) (hR : R ≠ 0) :
    ∃ B : Set (Jₘ → ℝ), IsClosed B ∧
      HasCoordinateRelations (Fintype.card Jₘ - (n+1)) B ∧
      dimH B ≤ (Fintype.card Jₘ - (n+1) : ℕ) ∧
      ∀ (f : (Fin n → ℝ) → Fin Nₘ → ℝ) (U : Set (Fin n → ℝ)),
        IsOpen U → ContDiffOn ℝ ∞ f U →
        (∀ x ∈ U, Function.uncurry (jetAt (s+1) f x) ∉ B) →
        U ⊆ closure (U ∩ {x | eval (Function.uncurry (jetAt s f x)) R ≠ 0}) ∧
        ∀ x ∈ U, (Matrix.of (fun i a =>
          jetAt (s+1) f x a (firstSecondSelector n (by omega : 2 ≤ s+1) i))).rank = Nₘ := by
  obtain ⟨d, hN, hd⟩ := Graph.model_target_predecessor n hn
  revert hR R
  rw [hN]
  intro R hR
  obtain ⟨m, _, r, _, hcl, hrel, hdim, hav⟩ :=
    exists_combined_bad_family (by omega : 2 ≤ s+1) hd R hR
  exact ⟨_, hcl, hrel, hdim, hav⟩

end GenericRigidity.Local
