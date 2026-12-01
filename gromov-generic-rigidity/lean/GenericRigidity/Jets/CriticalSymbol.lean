module

public import GenericRigidity.Jets.TotalDerivative
public import GenericRigidity.Exceptional.PolynomialSymbol

@[expose] public section

namespace GenericRigidity.Jets

open MvPolynomial

variable {n q s t : ℕ}

/-- Increasing the recorded jet order does not change a formal total derivative. -/
theorem totalDerivative_include (h : s ≤ t) (i : Fin n)
    (P : MvPolynomial (JetVariable n q s) ℝ) :
    totalDerivative i (rename (includeJetVariable h) P) =
      rename (includeJetVariable (Nat.add_le_add_right h 1)) (totalDerivative i P) := by
  induction P using MvPolynomial.induction_on with
  | C a => simp
  | add P Q hp hq => simp only [map_add, totalDerivative_add, hp, hq]
  | mul_X P v hp =>
    simp only [map_mul, rename_X, totalDerivative_mul, totalDerivative_X, hp, map_add,
      rename_rename]
    rfl

/-- The highest-order polynomial in a fixed target component, with the ordinary
jet partials as its coefficients. -/
noncomputable def criticalTopSymbol (P : MvPolynomial (JetVariable n q s) ℝ)
    (u : JetVariable n q s → ℝ) (a : Fin q) : MvPolynomial (Fin n) ℝ :=
  ∑ α : JetIndex n s, monomial α.val
    (if order α.val = s then eval u (pderiv (a, α) P) else 0)

theorem coeff_criticalTopSymbol (P : MvPolynomial (JetVariable n q s) ℝ)
    (u : JetVariable n q s → ℝ) (a : Fin q) (α : JetIndex n s) :
    (criticalTopSymbol P u a).coeff α.val =
      if order α.val = s then eval u (pderiv (a, α) P) else 0 := by
  classical
  simp [criticalTopSymbol, coeff_monomial, Subtype.coe_inj]

theorem criticalTopSymbol_homogeneous (P : MvPolynomial (JetVariable n q s) ℝ)
    (u : JetVariable n q s → ℝ) (a : Fin q) :
    (criticalTopSymbol P u a).IsHomogeneous s := by
  classical
  apply IsHomogeneous.sum
  intro α _
  by_cases hα : order α.val = s
  · simp only [ite_eq_left hα]
    exact isHomogeneous_monomial _ hα
  · simp only [ite_eq_right hα, monomial_zero]
    exact isHomogeneous_zero _ _ _

theorem criticalTopSymbol_ne_zero (P : MvPolynomial (JetVariable n q s) ℝ)
    (u : JetVariable n q s → ℝ) (a : Fin q) (α : JetIndex n s)
    (hα : order α.val = s) (hP : eval u (pderiv (a, α) P) ≠ 0) :
    criticalTopSymbol P u a ≠ 0 := by
  intro hz
  have hc := congrArg (fun Q : MvPolynomial (Fin n) ℝ => Q.coeff α.val) hz
  apply hP
  simpa [coeff_criticalTopSymbol, hα] using hc

/-- A nonzero highest-order partial makes contraction onto the n total-derivative
coordinates surjective using only symmetric coordinates of order exactly s+1. -/
theorem criticalTopSymbol_contraction_surjective
    (P : MvPolynomial (JetVariable n q s) ℝ) (u : JetVariable n q s → ℝ)
    (a : Fin q) (α : JetIndex n s) (hα : order α.val = s)
    (hP : eval u (pderiv (a, α) P) ≠ 0) :
    Function.Surjective
      (Exceptional.orderSymbolContraction (criticalTopSymbol P u a) (s + 1)) := by
  apply Exceptional.orderSymbolContraction_surjective (criticalTopSymbol_ne_zero P u a α hα hP)
  intro β hβ
  simpa only [Finsupp.degree_eq_weight_one, Pi.one_def] using
    (criticalTopSymbol_homogeneous P u a) (mem_support_iff.mp hβ)

/-- Add a variation in one target component of the higher jet. -/
noncomputable def addComponentVariation (u : JetVariable n q (s + 1) → ℝ)
    (a : Fin q) (δ : MultiIndex n → ℝ) : JetVariable n q (s + 1) → ℝ :=
  fun v => u v + if v.1 = a then δ v.2.val else 0

theorem addComponentVariation_include (u : JetVariable n q (s + 1) → ℝ)
    (a : Fin q) (δ : MultiIndex n → ℝ) (hδ : ∀ β, order β ≤ s → δ β = 0) :
    addComponentVariation u a δ ∘ includeJetVariable (Nat.le_succ s) =
      u ∘ includeJetVariable (Nat.le_succ s) := by
  funext v
  simp [addComponentVariation, includeJetVariable, hδ v.2.val v.2.property]

/-- The fresh-coordinate dependence of a total derivative is affine linear. -/
theorem eval_totalDerivative_addComponentVariation
    (P : MvPolynomial (JetVariable n q s) ℝ) (u : JetVariable n q (s + 1) → ℝ)
    (a : Fin q) (δ : MultiIndex n → ℝ) (hδ : ∀ β, order β ≤ s → δ β = 0) (i : Fin n) :
    eval (addComponentVariation u a δ) (totalDerivative i P) =
      eval u (totalDerivative i P) +
        ∑ β : JetIndex n s,
          eval (u ∘ includeJetVariable (Nat.le_succ s)) (pderiv (a, β) P) *
            δ (β.val + Finsupp.single i 1) := by
  classical
  rw [eval_totalDerivative, addComponentVariation_include u a δ hδ, eval_totalDerivative]
  simp only [addComponentVariation, mul_add, Finset.sum_add_distrib]
  congr 1
  rw [Fintype.sum_prod_type]
  change (∑ b : Fin q, ∑ β : JetIndex n s,
    eval (u ∘ includeJetVariable (Nat.le_succ s)) (pderiv (b, β) P) *
      (if b = a then δ (β.val + Finsupp.single i 1) else 0)) = _
  simp [mul_ite]

/-- Coefficient pairing is additive in the polynomial. -/
noncomputable def criticalSymbolPairing (δ : MultiIndex n → ℝ) (i : Fin n) :
    MvPolynomial (Fin n) ℝ →+ ℝ where
  toFun A := A.coeff.sum fun β c => c * δ (β + Finsupp.single i 1)
  map_zero' := by simp
  map_add' A B := by
    change (A.coeff + B.coeff).sum (fun β c => c * δ (β + Finsupp.single i 1)) = _
    exact Finsupp.sum_add_index' (fun _ => zero_mul _) (fun _ _ _ => add_mul _ _ _)

theorem criticalSymbolPairing_eq (A : MvPolynomial (Fin n) ℝ)
    (δ : MultiIndex n → ℝ) (i : Fin n) :
    criticalSymbolPairing δ i A =
      ∑ β ∈ A.support, A.coeff β * δ (β + Finsupp.single i 1) := by
  rfl

/-- The concrete coefficient pairing is onto. This proof follows the polynomial
dual argument of `Exceptional.symbolContraction_surjective`; a local public
computation interface is needed because the fixed imported definition is opaque. -/
theorem criticalSymbolPairing_surjective {A : MvPolynomial (Fin n) ℝ} (hA : A ≠ 0) :
    Function.Surjective (fun δ : MultiIndex n → ℝ => fun i => criticalSymbolPairing δ i A) := by
  classical
  let M : MvPolynomial (Fin n) ℝ →ₗ[ℝ] MvPolynomial (Fin n) ℝ := Algebra.lmul ℝ _ A
  have hM : Function.Injective M := mul_right_injective₀ hA
  obtain ⟨L, hL⟩ := M.exists_leftInverse_of_injective (LinearMap.ker_eq_bot.mpr hM)
  intro y
  let l : MvPolynomial (Fin n) ℝ →ₗ[ℝ] ℝ :=
    ∑ i, y i • (MvPolynomial.lcoeff ℝ (Finsupp.single i 1))
  let φ := l.comp L
  refine ⟨fun γ => φ (monomial γ 1), ?_⟩
  funext i
  change criticalSymbolPairing (fun γ => φ (monomial γ 1)) i A = y i
  rw [criticalSymbolPairing_eq]
  have hexpand : A * X i =
      ∑ β ∈ A.support, A.coeff β • monomial (β + Finsupp.single i 1) 1 := by
    calc
      A * X i = (∑ β ∈ A.support, monomial β (A.coeff β)) * X i :=
        congrArg (· * X i) A.as_sum
      _ = _ := by
        rw [Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro β _
        rw [smul_monomial, smul_eq_mul, mul_one, monomial_add_single, pow_one]
  have hLi : L (A * X i) = X i := LinearMap.congr_fun hL (X i)
  calc
    _ = φ (A * X i) := by rw [hexpand]; simp
    _ = l (X i) := congrArg l hLi
    _ = y i := by simp [l, LinearMap.sum_apply, MvPolynomial.lcoeff]

/-- For a homogeneous polynomial, the concrete pairing is already onto using
only coordinates of exactly the next order. -/
theorem exists_criticalSymbolPairing_variation {A : MvPolynomial (Fin n) ℝ}
    (hA : A ≠ 0) (hhom : ∀ β ∈ A.support, order β = s) (y : Fin n → ℝ) :
    ∃ δ : MultiIndex n → ℝ, (∀ β, order β ≠ s + 1 → δ β = 0) ∧
      (fun i => criticalSymbolPairing δ i A) = y := by
  classical
  obtain ⟨w, hw⟩ := criticalSymbolPairing_surjective hA y
  refine ⟨fun β => if order β = s + 1 then w β else 0, ?_, ?_⟩
  · intro β hβ
    simp [hβ]
  · rw [← hw]
    funext i
    simp only [criticalSymbolPairing_eq]
    apply Finset.sum_congr rfl
    intro β hβ
    have hb : order (β + Finsupp.single i 1) = s + 1 := by
      change Finsupp.degree (β + Finsupp.single i 1) = s + 1
      rw [map_add, Finsupp.degree_single]
      exact congrArg (· + 1) (hhom β hβ)
    simp [hb]

theorem criticalSymbolPairing_monomial (δ : MultiIndex n → ℝ) (i : Fin n)
    (β : MultiIndex n) (c : ℝ) :
    criticalSymbolPairing δ i (monomial β c) = c * δ (β + Finsupp.single i 1) := by
  change (monomial β c).coeff.sum (fun γ c => c * δ (γ + Finsupp.single i 1)) = _
  exact sum_monomial_eq (b := fun γ c => c * δ (γ + Finsupp.single i 1)) (by simp)

/-- On a variation supported at order s+1, contraction has exactly the coefficients
appearing in the ordinary total-derivative formula. -/
theorem criticalSymbolPairing_topSymbol
    (P : MvPolynomial (JetVariable n q s) ℝ) (u : JetVariable n q s → ℝ)
    (a : Fin q) (δ : MultiIndex n → ℝ) (hδ : ∀ β, order β ≠ s + 1 → δ β = 0)
    (i : Fin n) :
    criticalSymbolPairing δ i (criticalTopSymbol P u a) =
      ∑ β : JetIndex n s, eval u (pderiv (a, β) P) * δ (β.val + Finsupp.single i 1) := by
  rw [criticalTopSymbol, map_sum]
  apply Finset.sum_congr rfl
  intro β _
  rw [criticalSymbolPairing_monomial]
  by_cases hβ : order β.val = s
  · simp [hβ]
  · have hz : δ (β.val + Finsupp.single i 1) = 0 := by
      apply hδ
      change Finsupp.degree (β.val + Finsupp.single i 1) ≠ s + 1
      rw [map_add, Finsupp.degree_single]
      change Finsupp.degree β.val ≠ s at hβ
      omega
    simp [hβ, hz]

/-- The highest-order symbol is the exact change of the total-derivative vector
when only the fresh coordinates of one component are varied. -/
theorem eval_totalDerivative_fresh_variation
    (P : MvPolynomial (JetVariable n q s) ℝ) (u : JetVariable n q (s + 1) → ℝ)
    (a : Fin q) (δ : MultiIndex n → ℝ) (hδ : ∀ β, order β ≠ s + 1 → δ β = 0)
    (i : Fin n) :
    eval (addComponentVariation u a δ) (totalDerivative i P) =
      eval u (totalDerivative i P) +
        criticalSymbolPairing δ i
          (criticalTopSymbol P (u ∘ includeJetVariable (Nat.le_succ s)) a) := by
  rw [criticalSymbolPairing_topSymbol P _ a δ hδ,
    eval_totalDerivative_addComponentVariation P u a δ (fun β hβ => hδ β (by omega))]

/-- A surviving top-order partial allows every prescribed change of the n total
derivatives while fixing every lower jet coordinate. -/
theorem exists_fresh_variation_totalDerivative
    (P : MvPolynomial (JetVariable n q s) ℝ) (u : JetVariable n q (s + 1) → ℝ)
    (a : Fin q) (α : JetIndex n s) (hα : order α.val = s)
    (hP : eval (u ∘ includeJetVariable (Nat.le_succ s)) (pderiv (a, α) P) ≠ 0)
    (y : Fin n → ℝ) :
    ∃ v : JetVariable n q (s + 1) → ℝ,
      v ∘ includeJetVariable (Nat.le_succ s) = u ∘ includeJetVariable (Nat.le_succ s) ∧
      ∀ i, eval v (totalDerivative i P) = eval u (totalDerivative i P) + y i := by
  let A := criticalTopSymbol P (u ∘ includeJetVariable (Nat.le_succ s)) a
  have hA : A ≠ 0 := criticalTopSymbol_ne_zero P _ a α hα hP
  have hhom : ∀ β ∈ A.support, β.degree = s := by
    intro β hβ
    simpa only [Finsupp.degree_eq_weight_one, Pi.one_def] using
      (criticalTopSymbol_homogeneous P _ a) (mem_support_iff.mp hβ)
  obtain ⟨δ, hδ, he⟩ := exists_criticalSymbolPairing_variation hA hhom y
  refine ⟨addComponentVariation u a δ, addComponentVariation_include u a δ ?_, ?_⟩
  · intro β hβ
    exact hδ β (by omega)
  · intro i
    rw [eval_totalDerivative_fresh_variation P u a δ hδ i]
    exact congrArg (eval u (totalDerivative i P) + ·) (congrFun he i)

end GenericRigidity.Jets
