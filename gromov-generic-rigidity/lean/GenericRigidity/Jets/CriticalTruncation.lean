module

public import GenericRigidity.Jets.CriticalSymbol
public import GenericRigidity.Jets.PolynomialTruncation

@[expose] public section

namespace GenericRigidity.Jets

open MvPolynomial

variable {n q s : ℕ}

/-- The highest-order variation can be chosen to fix every coordinate of every
other target component, as well as all coordinates outside the fresh order. -/
theorem exists_fresh_component_variation
    (P : MvPolynomial (JetVariable n q s) ℝ) (u : JetVariable n q (s+1) → ℝ)
    (a : Fin q) (α : JetIndex n s) (hα : order α.val = s)
    (hP : eval (u ∘ includeJetVariable (Nat.le_succ s)) (pderiv (a,α) P) ≠ 0)
    (y : Fin n → ℝ) :
    ∃ w : JetVariable n q (s+1) → ℝ,
      (∀ z, z.1 ≠ a ∨ order z.2.val ≠ s+1 → w z = u z) ∧
      w ∘ includeJetVariable (Nat.le_succ s) = u ∘ includeJetVariable (Nat.le_succ s) ∧
      ∀ i, eval w (totalDerivative i P) = eval u (totalDerivative i P) + y i := by
  let A := criticalTopSymbol P (u ∘ includeJetVariable (Nat.le_succ s)) a
  have hA : A ≠ 0 := criticalTopSymbol_ne_zero P _ a α hα hP
  have hhom : ∀ β ∈ A.support, order β = s := by
    intro β hβ
    change Finsupp.degree β = s
    simpa only [Finsupp.degree_eq_weight_one, Pi.one_def] using
      (criticalTopSymbol_homogeneous P _ a) (mem_support_iff.mp hβ)
  obtain ⟨δ, hδ, he⟩ := exists_criticalSymbolPairing_variation hA hhom y
  refine ⟨addComponentVariation u a δ, ?_,
    addComponentVariation_include u a δ (fun β hβ => hδ β (by omega)), ?_⟩
  · intro z hz
    rcases hz with hz | hz
    · simp [addComponentVariation, hz]
    · simp [addComponentVariation, hδ z.2.val hz]
  · intro i
    rw [eval_totalDerivative_fresh_variation P u a δ hδ i]
    exact congrArg (eval u (totalDerivative i P) + ·) (congrFun he i)

/-- Use the actual maximal derivative order of P, even when its ambient jet
order is larger. All other components and all other orders are kept fixed. -/
theorem exists_variation_totalDerivative_of_maximal_order
    (P : MvPolynomial (JetVariable n q s) ℝ) (u : JetVariable n q (s+1) → ℝ)
    (a : Fin q) (α : JetIndex n s)
    (hmax : ∀ z, pderiv z P ≠ 0 → order z.2.val ≤ order α.val)
    (hP : eval (u ∘ includeJetVariable (Nat.le_succ s)) (pderiv (a,α) P) ≠ 0)
    (y : Fin n → ℝ) :
    ∃ v : JetVariable n q (s+1) → ℝ,
      (∀ z, z.1 ≠ a ∨ order z.2.val ≠ order α.val + 1 → v z = u z) ∧
      eval (v ∘ includeJetVariable (Nat.le_succ s)) P =
        eval (u ∘ includeJetVariable (Nat.le_succ s)) P ∧
      ∀ i, eval v (totalDerivative i P) = eval u (totalDerivative i P) + y i := by
  let t := order α.val
  have ht : t ≤ s := α.property
  have ht' : t+1 ≤ s+1 := Nat.add_le_add_right ht 1
  obtain ⟨Q, hQ⟩ := exists_jetPolynomial_of_pderiv_order_le ht P hmax
  let β : JetIndex n t := ⟨α.val, le_rfl⟩
  let u₀ := u ∘ includeJetVariable ht'
  have hi : includeJetVariable ht (a,β) = (a,α) := Prod.ext rfl (Subtype.ext rfl)
  have hQ' : eval (u₀ ∘ includeJetVariable (Nat.le_succ t)) (pderiv (a,β) Q) ≠ 0 := by
    intro hz
    apply hP
    rw [← hQ, ← hi, pderiv_includeJetVariable, eval_rename]
    exact hz
  obtain ⟨w, hw, hwl, hwd⟩ := exists_fresh_component_variation Q u₀ a β rfl hQ' y
  let v := extendJetValues w u
  have hv : v ∘ includeJetVariable ht' = w := extendJetValues_include ht' w u
  have hvl : (v ∘ includeJetVariable (Nat.le_succ s)) ∘ includeJetVariable ht =
      w ∘ includeJetVariable (Nat.le_succ t) := by
    change (v ∘ includeJetVariable ht') ∘ includeJetVariable (Nat.le_succ t) = _
    rw [hv]
  refine ⟨v, ?_, ?_, ?_⟩
  · intro z hz
    by_cases hzt : order z.2.val ≤ t+1
    · change (if h : order z.2.val ≤ t+1 then w (z.1,⟨z.2.val,h⟩) else u z) = u z
      rw [dite_eq_left hzt]
      exact hw (z.1,⟨z.2.val,hzt⟩) hz
    · exact extendJetValues_above w u z hzt
  · rw [← hQ, eval_rename, eval_rename, hvl, hwl]
    rfl
  · intro i
    have hDi : totalDerivative i P =
        rename (includeJetVariable ht') (totalDerivative i Q) := by
      rw [← hQ, totalDerivative_include]
    simp only [hDi, eval_rename, hv]
    exact hwd i

end GenericRigidity.Jets
