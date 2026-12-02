module

public import GenericRigidity.Jets.Metric

@[expose] public section

namespace GenericRigidity.Jets

variable {n q s t : ℕ}

/-- Inclusion of the same ordinary derivative coordinate into a higher jet order. -/
def includeJetVariable (h : s ≤ t) : JetVariable n q s → JetVariable n q t :=
  fun v => (v.1, ⟨v.2.val, v.2.property.trans h⟩)

theorem includeJetVariable_injective (h : s ≤ t) :
    Function.Injective (includeJetVariable (n := n) (q := q) h) := by
  rintro ⟨a, α⟩ ⟨b, β⟩ hab
  obtain ⟨hab, hαβ⟩ := Prod.mk.inj hab
  have hval := congrArg Subtype.val hαβ
  exact Prod.ext hab (Subtype.ext hval)

/-- A coordinate differentiation raises the ordinary multi-index by one. -/
noncomputable def shiftJetVariable (i : Fin n) : JetVariable n q s → JetVariable n q (s + 1) :=
  fun v => (v.1, ⟨v.2.val + Finsupp.single i 1, by
    change Finsupp.degree (v.2.val + Finsupp.single i 1) ≤ s + 1
    rw [map_add, Finsupp.degree_single]
    exact Nat.add_le_add_right v.2.property 1⟩)

/-- Reading a lower-order coordinate from a higher-order actual jet is truncation. -/
theorem jetAt_includeVariable (h : s ≤ t) (f : (Fin n → ℝ) → Fin q → ℝ)
    (x : Fin n → ℝ) :
    Function.uncurry (jetAt t f x) ∘ includeJetVariable h =
      Function.uncurry (jetAt s f x) := rfl

end GenericRigidity.Jets
