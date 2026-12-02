module

public import GenericRigidity.Local.GraphOperatorEvaluation
public import GenericRigidity.ScalarJet
public import Mathlib.Tactic.Abel

/-! A polynomial graph family of the required dimension with injective first and second derivative frame. -/

@[expose] public section

open MvPolynomial GenericRigidity.ScalarModel
open Sum (inl inr)

namespace GenericRigidity.Local

/-- Horizontal coordinates, unordered ordinary pairs, the (Bx_i) terms,
and the (ABx_i) terms. -/
abbrev GraphTargetIndex (k : ℕ) := Var k ⊕ (Selection k 2 ⊕ (Fin k ⊕ Fin k))

/-- Symmetric zero-diagonal pair coefficients determined by their values on two-element sets. -/
def graphPairCoefficients {k : ℕ} (a : GraphTargetIndex k → ℝ)
    (i j : Fin k) : ℝ :=
  if h : i = j then 0 else a (inr (inl ⟨{i, j}, Finset.card_pair h⟩))

theorem graphPairCoefficients_symm {k : ℕ} (a : GraphTargetIndex k → ℝ) (i j : Fin k) :
    graphPairCoefficients a i j = graphPairCoefficients a j i := by
  by_cases h : i = j
  · subst j
    rfl
  · have he : (⟨{i, j}, Finset.card_pair h⟩ : Selection k 2) =
        ⟨{j, i}, Finset.card_pair (Ne.symm h)⟩ := Subtype.ext (Finset.pair_comm _ _)
    simp [graphPairCoefficients, h, Ne.symm h, he]

@[simp] theorem graphPairCoefficients_diag {k : ℕ} (a : GraphTargetIndex k → ℝ) (i : Fin k) :
    graphPairCoefficients a i i = 0 := by simp [graphPairCoefficients]

private theorem graphPairCoefficients_add {k : ℕ} (a b : GraphTargetIndex k → ℝ) :
    graphPairCoefficients (a + b) = graphPairCoefficients a + graphPairCoefficients b := by
  funext i j
  by_cases h : i = j <;> simp [graphPairCoefficients, h]

private theorem graphPairCoefficients_smul {k : ℕ} (c : ℝ) (a : GraphTargetIndex k → ℝ) :
    graphPairCoefficients (c • a) = c • graphPairCoefficients a := by
  funext i j
  by_cases h : i = j <;> simp [graphPairCoefficients, h]

/-- The graph coordinate combination for a choice of ambient coefficients. -/
noncomputable def graphPolynomial {k : ℕ} (a : GraphTargetIndex k → ℝ) : Poly k :=
  polynomialGraphHorizontal (fun i => a (inl i)) +
    polynomialGraphCombination (graphPairCoefficients a)
      (fun i => a (inr (inr (inl i)))) (fun i => a (inr (inr (inr i))))

/-- Linearity in the ambient coefficients of the graph family. -/
noncomputable def graphPolynomialLinear (k : ℕ) : (GraphTargetIndex k → ℝ) →ₗ[ℝ] Poly k where
  toFun := graphPolynomial
  map_add' a b := by
    simp only [graphPolynomial, graphPairCoefficients_add, polynomialGraphHorizontal,
      polynomialGraphCombination, Pi.add_apply, map_add, add_mul, add_div, add_smul,
      Finset.sum_add_distrib]
    abel
  map_smul' c a := by
    simp only [graphPolynomial, graphPairCoefficients_smul, polynomialGraphHorizontal,
      polynomialGraphCombination, Pi.smul_apply, RingHom.id_apply, smul_eq_mul,
      mul_div_assoc, mul_smul, Finset.smul_sum, smul_add]
    congr 1
    apply Finset.sum_congr rfl
    intro i _
    rw [smul_eq_C_mul, map_mul, mul_assoc]

private theorem hessian_horizontal_add {k : ℕ} (x a : Var k → ℝ) (P : Poly k) :
    polynomialHessianAt x (polynomialGraphHorizontal a + P) = polynomialHessianAt x P := by
  funext i j
  simp [polynomialHessianAt, pderiv_polynomialGraphHorizontal]

/-- Every graph coordinate combination belongs to the polynomial scalar solution space. -/
theorem graphPolynomial_mem_graphSpace {k : ℕ} (a : GraphTargetIndex k → ℝ) :
    graphPolynomial a ∈ graphSpace k := by
  let P := graphPolynomial a
  let Q : Poly k := ∏ i : Var k, X i
  have hQ : Q ≠ 0 := by
    intro h
    have he := congrArg (eval (fun _ : Var k => (1 : ℝ))) h
    simpa [Q, map_prod] using he
  have hEquationsAt (x : Var k → ℝ) (hx : eval x Q ≠ 0) :
      (∀ i, polynomialHessianAt x P i i = 0) ∧
      weightedHessianEntries hessianGraphWeight (fun i j => x i * x j * polynomialHessianAt x P i j) = 0 := by
    have hxs (i : Var k) : x i ≠ 0 := by
      intro hz
      apply hx
      simp only [Q, map_prod, eval_X]
      exact Finset.prod_eq_zero (Finset.mem_univ i) hz
    have hsymm (i j : Var k) : polynomialHessianAt x P i j = polynomialHessianAt x P j i := by
      simp only [polynomialHessianAt, pderiv_comm i j P]
    apply (polynomial_graph_derivative_span_iff_at_nonzero x hxs
      (fun i => eval x (pderiv i P)) (polynomialHessianAt x P) hsymm).mp
    exact ⟨_, _, _, _, graphPairCoefficients_symm a, graphPairCoefficients_diag a, fun i => rfl, rfl⟩
  apply (scalar_equations_iff_mem_graphSpace P).mp
  constructor
  · intro i
    apply eq_zero_of_eval_eq_zero_on_basicOpen hQ
    intro x hx
    exact (hEquationsAt x hx).1 i
  · apply eq_zero_of_eval_eq_zero_on_basicOpen hQ
    intro x hx
    have he := (two_mul_eval_operator P x).trans (hEquationsAt x hx).2
    exact (mul_eq_zero.mp he).resolve_left (by norm_num)

/-- The first and second derivatives of a graph combination at all ones
determine its ambient coefficient vector. -/
theorem graphPolynomial_eq_zero_coefficients_of_firstSecond_zero {k : ℕ}
    (a : GraphTargetIndex k → ℝ)
    (h₁ : ∀ i : Var k, eval (fun _ => 1) (pderiv i (graphPolynomial a)) = 0)
    (h₂ : polynomialHessianAtOne (graphPolynomial a) = 0) :
    a = 0 := by
  let h : Var k → ℝ := fun i => a (inl i)
  let b : Fin k → ℝ := fun i => a (inr (inr (inl i)))
  let c : Fin k → ℝ := fun i => a (inr (inr (inr i)))
  have hH : hessianGraphForm (graphPairCoefficients a) b c = 0 := by
    rw [← polynomialGraphCombination_hessian _ _ _ (graphPairCoefficients_symm a)]
    change polynomialHessianAt (fun _ : Var k => 1) (polynomialGraphCombination (graphPairCoefficients a) b c) = 0
    rw [← hessian_horizontal_add _ h]
    exact h₂
  have hZero : hessianGraphForm (0 : Fin k → Fin k → ℝ) 0 0 = 0 := by
    funext i j
    rcases i with i | (_ | _) <;> rcases j with j | (_ | _) <;> simp [hessianGraphForm]
  have ⟨hPairs, hb, hc⟩ := hessianGraphForm_injective (hH.trans hZero.symm)
  have hh (i : Var k) : h i = 0 := by
    have he := h₁ i
    change eval (fun _ : Var k => 1) (pderiv i
      (polynomialGraphHorizontal h + polynomialGraphCombination (graphPairCoefficients a) b c)) = 0 at he
    rw [hPairs, hb, hc] at he
    simpa [polynomialGraphCombination, pderiv_polynomialGraphHorizontal] using he
  funext i
  cases i with
  | inl i => exact hh i
  | inr i =>
    cases i with
    | inl s =>
      obtain ⟨i, j, hij, hs⟩ := Finset.card_eq_two.mp s.property
      have he : s = ⟨{i, j}, Finset.card_pair hij⟩ := Subtype.ext hs
      rw [he]
      simpa [graphPairCoefficients, hij] using congrFun (congrFun hPairs i) j
    | inr i =>
      cases i with
      | inl i => exact congrFun hb i
      | inr i => exact congrFun hc i

theorem card_graphTargetIndex (k : ℕ) :
    Fintype.card (GraphTargetIndex k) + 1 = (k + 2) * (k + 3) / 2 := by
  rw [← graphSpace_finrank_eq_metric_count, graphSpace_finrank]
  simp [GraphTargetIndex, Var, Selection, Fintype.card_finset_len]
  omega

end GenericRigidity.Local
