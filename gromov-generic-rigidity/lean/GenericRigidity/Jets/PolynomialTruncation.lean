module

public import GenericRigidity.Jets.TopOrderRelation
public import GenericRigidity.Jets.PolynomialDescent

@[expose] public section

namespace GenericRigidity.Jets

open MvPolynomial

variable {n q s t : ℕ}

theorem includeJetVariable_comp {r : ℕ} (h : s ≤ t) (k : t ≤ r) :
    includeJetVariable (n := n) (q := q) k ∘ includeJetVariable h =
      includeJetVariable (h.trans k) := rfl

/-- Replace precisely the available lower jet coordinates and keep the ambient
ones above that order. -/
noncomputable def extendJetValues (low : JetVariable n q t → ℝ)
    (base : JetVariable n q s → ℝ) (v : JetVariable n q s) : ℝ :=
  if h : order v.2.val ≤ t then low (v.1, ⟨v.2.val, h⟩) else base v

theorem extendJetValues_include (h : t ≤ s) (low : JetVariable n q t → ℝ)
    (base : JetVariable n q s → ℝ) :
    extendJetValues low base ∘ includeJetVariable h = low := by
  funext v
  simp [extendJetValues, includeJetVariable, v.2.property]

theorem extendJetValues_above (low : JetVariable n q t → ℝ)
    (base : JetVariable n q s → ℝ) (v : JetVariable n q s)
    (h : ¬ order v.2.val ≤ t) : extendJetValues low base v = base v := by
  simp [extendJetValues, h]

/-- A polynomial whose active variables have order at most t is a polynomial
on the ordinary order-t jet space, independently of the ambient truncation. -/
theorem exists_jetPolynomial_of_pderiv_order_le (h : t ≤ s)
    (P : MvPolynomial (JetVariable n q s) ℝ)
    (hP : ∀ v, pderiv v P ≠ 0 → order v.2.val ≤ t) :
    ∃ Q : MvPolynomial (JetVariable n q t) ℝ,
      rename (includeJetVariable h) Q = P := by
  apply exists_rename_eq_of_vars_subset_range P _ (includeJetVariable_injective h)
  intro v hv
  refine ⟨(v.1, ⟨v.2.val, hP v (pderiv_ne_zero_of_mem_vars hv)⟩), ?_⟩
  exact Prod.ext rfl (Subtype.ext rfl)

/-- Differentiation in an ordinary coordinate commutes with increasing the
recorded order. This does not create new, independent higher derivatives. -/
theorem pderiv_includeJetVariable (h : t ≤ s)
    (Q : MvPolynomial (JetVariable n q t) ℝ) (v : JetVariable n q t) :
    pderiv (includeJetVariable h v) (rename (includeJetVariable h) Q) =
      rename (includeJetVariable h) (pderiv v Q) :=
  pderiv_rename (includeJetVariable_injective h) v Q

/-- The surviving derivative of a reduced polynomial has the same value in
every extension of the lower jet. -/
theorem eval_pderiv_includeJetVariable (h : t ≤ s)
    (Q : MvPolynomial (JetVariable n q t) ℝ) (v : JetVariable n q t)
    (u : JetVariable n q s → ℝ) :
    eval u (pderiv (includeJetVariable h v) (rename (includeJetVariable h) Q)) =
      eval (u ∘ includeJetVariable h) (pderiv v Q) := by
  rw [pderiv_includeJetVariable, eval_rename]

/-- A nonconstant polynomial can be represented at its actual maximal jet
order with a surviving derivative in that top block. -/
theorem exists_maximal_order_representation
    (P : MvPolynomial (JetVariable n q s) ℝ) (hP : P ≠ C (P.coeff 0)) :
    ∃ (t : ℕ) (h : t ≤ s) (Q : MvPolynomial (JetVariable n q t) ℝ)
      (a : Fin q) (α : JetIndex n t),
      order α.val = t ∧ rename (includeJetVariable h) Q = P ∧
        pderiv (a, α) Q ≠ 0 := by
  obtain ⟨v, hv, hmax⟩ := exists_maximal_pderiv (fun v : JetVariable n q s => order v.2.val) P hP
  let t := order v.2.val
  have ht : t ≤ s := v.2.property
  obtain ⟨Q, hQ⟩ := exists_jetPolynomial_of_pderiv_order_le ht P hmax
  let α : JetIndex n t := ⟨v.2.val, le_rfl⟩
  refine ⟨t, ht, Q, v.1, α, rfl, hQ, ?_⟩
  intro hz
  apply hv
  rw [← hQ]
  have he : includeJetVariable ht (v.1, α) = v := Prod.ext rfl (Subtype.ext rfl)
  rw [← he, pderiv_includeJetVariable, hz, map_zero]

end GenericRigidity.Jets
