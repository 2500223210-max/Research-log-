module

public import GenericRigidity.Local.HessianSymbol
public import Mathlib.Algebra.MvPolynomial.PDeriv

public section

open scoped BigOperators
open MvPolynomial

namespace GenericRigidity

variable {ι K : Type*} [DecidableEq ι] [Field K]

private def coordIndicator (i j : ι) : K := if i = j then 1 else 0

private theorem pderiv_X_indicator (i j : ι) :
    pderiv i (X j : MvPolynomial ι K) = C (coordIndicator i j) := by
  by_cases h : i = j
  · subst j
    simp [coordIndicator]
  · simp [pderiv_X_of_ne (Ne.symm h), coordIndicator, h]

@[expose] noncomputable def polynomialHessianAtOne (P : MvPolynomial ι K) (i j : ι) : K :=
  eval (fun _ => 1) (pderiv i (pderiv j P))

private theorem polynomialHessianAtOne_pair (a b i j : ι) :
    polynomialHessianAtOne (X a * X b : MvPolynomial ι K) i j =
      coordIndicator i a * coordIndicator j b + coordIndicator j a * coordIndicator i b := by
  simp only [polynomialHessianAtOne, pderiv_mul, map_add, pderiv_X_indicator,
    pderiv_C, zero_mul, mul_zero, zero_add, add_zero, map_mul, eval_C]
  ring

private theorem polynomialHessianAtOne_triple (a b c i j : ι) :
    polynomialHessianAtOne (X a * X b * X c : MvPolynomial ι K) i j =
      ((coordIndicator i a * coordIndicator j b + coordIndicator j a * coordIndicator i b) +
        (coordIndicator i a * coordIndicator j c + coordIndicator j a * coordIndicator i c)) +
        (coordIndicator i b * coordIndicator j c + coordIndicator j b * coordIndicator i c) := by
  simp only [polynomialHessianAtOne, pderiv_mul, map_add, pderiv_X_indicator,
    pderiv_C, zero_mul, mul_zero, zero_add, add_zero, map_mul, eval_X, eval_C]
  ring


open Sum (inl inr)

private def pairCoefficients {k : ℕ} (a b : Fin k) (i j : Fin k) : K :=
  coordIndicator i a * coordIndicator j b + coordIndicator i b * coordIndicator j a

private theorem row_pairCoefficients {k : ℕ} (a b i : Fin k) :
    (∑ j, pairCoefficients (K := K) a b i j) =
      coordIndicator i a + coordIndicator i b := by
  simp only [pairCoefficients, Finset.sum_add_distrib, ← Finset.mul_sum]
  have hsum (v : Fin k) : (∑ j : Fin k, (coordIndicator j v : K)) = 1 := by
    simp [coordIndicator]
  simp [hsum]

private theorem polynomialHessianAtOne_Axx {k : ℕ} (a b : Fin k) :
    polynomialHessianAtOne
        (X (inr false) * X (inl a) * X (inl b) : MvPolynomial (HessianGraphCoord k) K) =
      hessianGraphForm (pairCoefficients a b) 0 0 := by
  funext i j
  rw [polynomialHessianAtOne_triple]
  cases i <;> cases j
  · simp [hessianGraphForm, coordIndicator, pairCoefficients, mul_comm]
  · rename_i i j
    cases j <;> simp [hessianGraphForm, coordIndicator, row_pairCoefficients]
  · rename_i i j
    cases i <;> simp [hessianGraphForm, coordIndicator, row_pairCoefficients]
  · rename_i i j
    cases i <;> cases j <;> simp [hessianGraphForm, coordIndicator]

private theorem polynomialHessianAtOne_Bx {k : ℕ} (a : Fin k) :
    polynomialHessianAtOne
        (X (inr true) * X (inl a) : MvPolynomial (HessianGraphCoord k) K) =
      hessianGraphForm 0 (fun i => coordIndicator i a) 0 := by
  funext i j
  rw [polynomialHessianAtOne_pair]
  cases i <;> cases j
  · simp [hessianGraphForm, coordIndicator]
  · rename_i i j
    cases j <;> simp [hessianGraphForm, coordIndicator]
  · rename_i i j
    cases i <;> simp [hessianGraphForm, coordIndicator]
  · rename_i i j
    cases i <;> cases j <;> simp [hessianGraphForm, coordIndicator]

private theorem polynomialHessianAtOne_ABx {k : ℕ} (a : Fin k) :
    polynomialHessianAtOne
        (X (inr false) * X (inr true) * X (inl a) : MvPolynomial (HessianGraphCoord k) K) =
      hessianGraphForm 0 0 (fun i => coordIndicator i a) := by
  funext i j
  rw [polynomialHessianAtOne_triple]
  cases i <;> cases j
  · simp [hessianGraphForm, coordIndicator]
  · rename_i i j
    cases j <;> simp [hessianGraphForm, coordIndicator]
  · rename_i i j
    cases i <;> simp [hessianGraphForm, coordIndicator]
  · rename_i i j
    cases i <;> cases j <;> simp [hessianGraphForm, coordIndicator]


private theorem pairCoefficients_sum [NeZero (2 : K)] {k : ℕ}
    (p : Fin k → Fin k → K) (hp : ∀ i j, p i j = p j i) :
    (∑ a : Fin k, ∑ b : Fin k, (p a b / 2) • pairCoefficients a b) = p := by
  funext i j
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, pairCoefficients, mul_add,
    Finset.sum_add_distrib]
  have hfirst :
      (∑ a : Fin k, ∑ b : Fin k, (p a b / 2) *
        (coordIndicator i a * coordIndicator j b)) = p i j / 2 := by
    simp [coordIndicator, mul_ite]
  have hsecond :
      (∑ a : Fin k, ∑ b : Fin k, (p a b / 2) *
        (coordIndicator i b * coordIndicator j a)) = p j i / 2 := by
    simp [coordIndicator, mul_ite]
  rw [hfirst, hsecond, hp j i]
  field_simp [NeZero.ne (2 : K)]
  ring

private theorem singletonCoefficients_sum {k : ℕ} (q : Fin k → K) :
    (∑ a : Fin k, q a • (fun i : Fin k => (coordIndicator i a : K))) = q := by
  funext i
  simp [Finset.sum_apply, Pi.smul_apply, coordIndicator, mul_ite]

private abbrev GraphCoefficients (k : ℕ) (K : Type*) :=
  (Fin k → Fin k → K) × ((Fin k → K) × (Fin k → K))

private def hessianGraphFormLinear {k : ℕ} :
    GraphCoefficients k K →ₗ[K] (HessianGraphCoord k → HessianGraphCoord k → K) where
  toFun z := hessianGraphForm z.1 z.2.1 z.2.2
  map_add' z w := by
    funext i j
    cases i <;> cases j
    · rfl
    · rename_i i j
      cases j <;> simp [hessianGraphForm, Finset.sum_add_distrib] <;> ring
    · rename_i i j
      cases i <;> simp [hessianGraphForm, Finset.sum_add_distrib] <;> ring
    · rename_i i j
      cases i <;> cases j <;> simp [hessianGraphForm, Finset.sum_add_distrib]
  map_smul' c z := by
    funext i j
    cases i <;> cases j
    · rfl
    · rename_i i j
      cases j <;> simp [hessianGraphForm, Finset.mul_sum, mul_add]
    · rename_i i j
      cases i <;> simp [hessianGraphForm, Finset.mul_sum, mul_add]
    · rename_i i j
      cases i <;> cases j <;> simp [hessianGraphForm, Finset.mul_sum]

private noncomputable def polynomialHessianAtOneLinear :
    MvPolynomial ι K →ₗ[K] (ι → ι → K) where
  toFun := polynomialHessianAtOne
  map_add' P Q := by
    funext i j
    simp [polynomialHessianAtOne]
  map_smul' c P := by
    funext i j
    simp [polynomialHessianAtOne, smul_eq_C_mul]

/-- The vertical combination of graph coordinates with symmetric (x_i x_j)
coefficients, counted over ordered pairs with factor one half. -/
@[expose] noncomputable def polynomialGraphCombination {k : ℕ}
    (p : Fin k → Fin k → K) (q r : Fin k → K) :
    MvPolynomial (HessianGraphCoord k) K :=
  (∑ a : Fin k, ∑ b : Fin k,
    (p a b / 2) • (X (inr false) * X (inl a) * X (inl b))) +
  (∑ a : Fin k, q a • (X (inr true) * X (inl a))) +
  (∑ a : Fin k, r a • (X (inr false) * X (inr true) * X (inl a)))

/-- At the all-ones point the second derivatives of the graph combination are
exactly the entries used in the fixed-model Hessian calculation. -/
theorem polynomialGraphCombination_hessian [NeZero (2 : K)] {k : ℕ}
    (p : Fin k → Fin k → K) (q r : Fin k → K)
    (hp : ∀ i j, p i j = p j i) :
    polynomialHessianAtOne (polynomialGraphCombination p q r) = hessianGraphForm p q r := by
  change polynomialHessianAtOneLinear (polynomialGraphCombination p q r) = _
  simp only [polynomialGraphCombination, map_add, map_sum, map_smul]
  change (∑ a : Fin k, ∑ b : Fin k,
      (p a b / 2) • polynomialHessianAtOne (X (inr false) * X (inl a) * X (inl b))) +
    (∑ a : Fin k, q a • polynomialHessianAtOne (X (inr true) * X (inl a))) +
    (∑ a : Fin k, r a • polynomialHessianAtOne (X (inr false) * X (inr true) * X (inl a))) = _
  simp only [polynomialHessianAtOne_Axx, polynomialHessianAtOne_Bx, polynomialHessianAtOne_ABx]
  change (∑ a : Fin k, ∑ b : Fin k,
      (p a b / 2) • hessianGraphFormLinear (pairCoefficients a b, 0, 0)) +
    (∑ a : Fin k, q a • hessianGraphFormLinear (0, (fun i => coordIndicator i a), 0)) +
    (∑ a : Fin k, r a • hessianGraphFormLinear (0, 0, (fun i => coordIndicator i a))) =
    hessianGraphFormLinear (p, q, r)
  simp only [← map_smul, ← map_sum, ← map_add]
  apply congrArg hessianGraphFormLinear
  apply Prod.ext
  · simpa [Prod.fst_sum] using pairCoefficients_sum p hp
  · apply Prod.ext
    · simpa [Prod.fst_sum, Prod.snd_sum] using singletonCoefficients_sum q
    · simpa [Prod.snd_sum] using singletonCoefficients_sum r


omit [DecidableEq ι] in
/-- For symmetric arrays, the Hessians of the vertical model polynomials have
exactly the diagonal and weighted equations of the fixed model. -/
theorem polynomial_graph_hessian_span_iff [NeZero (2 : K)] {k : ℕ}
    (b : HessianGraphCoord k → HessianGraphCoord k → K)
    (hs : ∀ i j, b i j = b j i) :
    (∃ (p : Fin k → Fin k → K) (q r : Fin k → K),
      (∀ i j, p i j = p j i) ∧ (∀ i, p i i = 0) ∧
      polynomialHessianAtOne (polynomialGraphCombination p q r) = b) ↔
    (∀ i, b i i = 0) ∧ weightedHessianEntries hessianGraphWeight b = 0 := by
  constructor
  · rintro ⟨p, q, r, hp, hdp, h⟩
    rw [polynomialGraphCombination_hessian p q r hp] at h
    have hd : ∀ i, b i i = 0 := by
      intro i
      rw [← h]
      cases i with
      | inl i => exact hdp i
      | inr i => simp [hessianGraphForm]
    exact ⟨hd, (hessianGraphForm_exists_iff b hs hd).mp ⟨p, q, r, hp, hdp, h⟩⟩
  · rintro ⟨hd, hw⟩
    obtain ⟨p, q, r, hp, hdp, h⟩ := (hessianGraphForm_exists_iff b hs hd).mpr hw
    exact ⟨p, q, r, hp, hdp, (polynomialGraphCombination_hessian p q r hp).trans h⟩


omit [DecidableEq ι] in
private theorem hessianGraphForm_symm {k : ℕ}
    (p : Fin k → Fin k → K) (q r : Fin k → K)
    (hp : ∀ i j, p i j = p j i) :
    ∀ i j, hessianGraphForm p q r i j = hessianGraphForm p q r j i := by
  intro i j
  cases i <;> cases j
  · exact hp _ _
  · rename_i i j
    cases j <;> rfl
  · rename_i i j
    cases i <;> rfl
  · rename_i i j
    cases i <;> cases j <;> rfl

omit [DecidableEq ι] in
/-- The common part of the principal-open covector spaces is exactly the span
of the Hessians of the vertical polynomial coordinates at one. -/
theorem polynomial_graph_hessian_recovery [Infinite K] [NeZero (2 : K)] {k : ℕ}
    (b : HessianGraphCoord k → HessianGraphCoord k → K)
    (hs : ∀ i j, b i j = b j i) {P : MvPolynomial (HessianGraphCoord k) K} (hP : P ≠ 0) :
    (∀ x : HessianGraphCoord k → K, eval x P ≠ 0 → (∀ i, x i ≠ 0) →
      ∃ (p : Fin k → Fin k → K) (q r : Fin k → K) (η : HessianGraphCoord k → K),
        (∀ i j, p i j = p j i) ∧ (∀ i, p i i = 0) ∧
        b = polynomialHessianAtOne (polynomialGraphCombination p q r) +
          hessianCovectorProduct x η) ↔
    (∃ (p : Fin k → Fin k → K) (q r : Fin k → K),
      (∀ i j, p i j = p j i) ∧ (∀ i, p i i = 0) ∧
      polynomialHessianAtOne (polynomialGraphCombination p q r) = b) := by
  constructor
  · intro h
    apply (polynomial_graph_hessian_span_iff b hs).mpr
    apply (hessian_graph_recovery b hP).mp
    intro x hx hx₀
    obtain ⟨p, q, r, η, hp, hdp, hb⟩ := h x hx hx₀
    let a := polynomialHessianAtOne (polynomialGraphCombination p q r)
    have ha : a = hessianGraphForm p q r := polynomialGraphCombination_hessian p q r hp
    have has : ∀ i j, a i j = a j i := by
      rw [ha]
      exact hessianGraphForm_symm p q r hp
    obtain ⟨had, haw⟩ := (polynomial_graph_hessian_span_iff a has).mp ⟨p, q, r, hp, hdp, rfl⟩
    exact ⟨a, η, had, haw, hb⟩
  · rintro ⟨p, q, r, hp, hdp, hb⟩ x _ _
    refine ⟨p, q, r, 0, hp, hdp, ?_⟩
    rw [hb]
    funext i j
    simp [hessianCovectorProduct]

end GenericRigidity

