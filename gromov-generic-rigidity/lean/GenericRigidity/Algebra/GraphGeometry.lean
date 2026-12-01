module

public import GenericRigidity.Algebra.ScalarDimension
public import GenericRigidity.Jets.FiniteDeterminacy
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! # Derivative rank of the explicit polynomial graph

For n = k+2, the horizontal variables are x₁,…,xₖ,A,B. Vertical Hessians
are separated by the mixed ij, Ai and Bi rows at the all-ones point.
-/

@[expose] public noncomputable section

namespace GenericRigidity.Algebra.GraphGeometry

open MvPolynomial ScalarModel
open scoped BigOperators

abbrev PairIndex (k : ℕ) := {p : Fin k × Fin k // p.1 < p.2}
abbrev Vertical (k : ℕ) := PairIndex k ⊕ (Fin k ⊕ Fin k)
abbrev Component (k : ℕ) := Var k ⊕ Vertical k

variable {k : ℕ}

def verticalPolynomial : Vertical k → Poly k
  | .inl ⟨(i,j), _⟩ => X A * X (x i) * X (x j)
  | .inr (.inl i) => X B * X (x i)
  | .inr (.inr i) => X A * X B * X (x i)

def graphPolynomial : Component k → Poly k
  | .inl i => X i
  | .inr c => verticalPolynomial c

/-- Ordinary Hessian entry at the point where all coordinates are one. -/
def hessianAtOne (p : Poly k) (row : Var k × Var k) : ℝ :=
  eval (fun _ ↦ 1) (pderiv row.1 (pderiv row.2 p))

def derivativeColumn (p : Poly k) (row : Var k ⊕ (Var k × Var k)) : ℝ :=
  match row with
  | .inl i => eval (fun _ ↦ 1) (pderiv i p)
  | .inr ij => hessianAtOne p ij

private theorem hPair (p t : PairIndex k) :
    hessianAtOne (verticalPolynomial (.inl t)) (x p.val.1, x p.val.2) =
      if t = p then 1 else 0 := by
  rcases p with ⟨⟨i,j⟩,hij⟩
  rcases t with ⟨⟨m,n⟩,hmn⟩
  change i < j at hij
  change m < n at hmn
  by_cases hmi : m = i <;> by_cases hnj : n = j <;>
    by_cases hmj : m = j <;> by_cases hni : n = i <;>
    simp_all [verticalPolynomial, hessianAtOne, pderiv_X,
      x, A, Subtype.ext_iff, Prod.ext_iff] <;> omega

private theorem hPairBx (p : PairIndex k) (i : Fin k) :
    hessianAtOne (verticalPolynomial (.inr (.inl i))) (x p.val.1, x p.val.2) = 0 := by
  simp [verticalPolynomial, hessianAtOne, pderiv_X, Pi.single_apply, x, B, apply_ite]

private theorem hPairABx (p : PairIndex k) (i : Fin k) :
    hessianAtOne (verticalPolynomial (.inr (.inr i))) (x p.val.1, x p.val.2) = 0 := by
  simp [verticalPolynomial, hessianAtOne, pderiv_X, Pi.single_apply,
    x, A, B, apply_ite]

private theorem hABx (i j : Fin k) :
    hessianAtOne (verticalPolynomial (.inr (.inl j))) (A, x i) = 0 := by
  simp [verticalPolynomial, hessianAtOne, pderiv_X, Pi.single_apply, x, A, B, apply_ite]

private theorem hAABx (i j : Fin k) :
    hessianAtOne (verticalPolynomial (.inr (.inr j))) (A, x i) =
      if j = i then 1 else 0 := by
  by_cases h : j = i <;>
    simp [verticalPolynomial, hessianAtOne, pderiv_X, x, A, B, h]

private theorem hBBx (i j : Fin k) :
    hessianAtOne (verticalPolynomial (.inr (.inl j))) (B, x i) =
      if j = i then 1 else 0 := by
  by_cases h : j = i <;>
    simp [verticalPolynomial, hessianAtOne, pderiv_X, x, B, h]

theorem verticalHessians_linearIndependent (k : ℕ) :
    LinearIndependent ℝ (fun c : Vertical k ↦ hessianAtOne (verticalPolynomial c)) := by
  classical
  apply Fintype.linearIndependent_iff.mpr
  intro c h
  have hr (u v : Var k) : _ := congrFun h (u,v)
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply, Fintype.sum_sum_type] at hr
  have hm (p : PairIndex k) : c (.inl p) = 0 := by
    simpa [hPair, hPairBx, hPairABx] using hr (x p.val.1) (x p.val.2)
  have ha (i : Fin k) : c (.inr (.inr i)) = 0 := by
    simpa [hm, hABx, hAABx] using hr A (x i)
  have hb (i : Fin k) : c (.inr (.inl i)) = 0 := by
    simpa [hm, ha, hBBx] using hr B (x i)
  rintro (p | (i | i))
  · exact hm p
  · exact hb i
  · exact ha i

private theorem hessian_X (v : Var k) (r : Var k × Var k) :
    hessianAtOne (X v) r = 0 := by
  by_cases h : v = r.2 <;> simp [hessianAtOne, pderiv_X, h]

private theorem gradient_X (i v : Var k) :
    derivativeColumn (X v) (.inl i) = if v = i then 1 else 0 := by
  by_cases h : v = i <;> simp [derivativeColumn, pderiv_X, h]

theorem graphDerivativeColumns_linearIndependent (k : ℕ) :
    LinearIndependent ℝ (fun c : Component k ↦ derivativeColumn (graphPolynomial c)) := by
  classical
  apply Fintype.linearIndependent_iff.mpr
  intro c h
  have hzero : ∑ v : Vertical k, c (.inr v) • hessianAtOne (verticalPolynomial v) = 0 := by
    funext r
    simpa [Fintype.sum_sum_type, Finset.sum_apply, graphPolynomial, derivativeColumn, hessian_X]
      using congrFun h (.inr r)
  have hv := Fintype.linearIndependent_iff.mp (verticalHessians_linearIndependent k) _ hzero
  rintro (i | v)
  · simpa [Fintype.sum_sum_type, Finset.sum_apply, graphPolynomial, gradient_X, hv]
      using congrFun h (.inl i)
  · exact hv v

theorem card_pairIndex (k : ℕ) : Fintype.card (PairIndex k) = k.choose 2 := by
  classical
  rw [Fintype.card_subtype]
  simpa using Finset.card_product_filter_lt (s := (Finset.univ : Finset (Fin k)))

theorem card_component (k : ℕ) : Fintype.card (Component k) = (k+2)*(k+3)/2-1 := by
  have he : (k+3).choose 2 = k.choose 2 + 3*k + 3 := by
    simp [Nat.choose_succ_succ]
    omega
  rw [Nat.choose_two_right] at he
  have hh : (k+3)*(k+3-1) = (k+2)*(k+3) := by rw [show k+3-1=k+2 by omega, Nat.mul_comm]
  rw [hh] at he
  simp [Component, Vertical, Var, card_pairIndex]
  omega

theorem finrank_graphDerivativeColumns (k : ℕ) :
    Module.finrank ℝ (Submodule.span ℝ (Set.range
      (fun c : Component k ↦ derivativeColumn (graphPolynomial c)))) = (k+2)*(k+3)/2-1 :=
  (finrank_span_eq_card (graphDerivativeColumns_linearIndependent k)).trans (card_component k)

private def coordinateExponent : Component k → Exp k
  | .inl i => Finsupp.single i 1
  | .inr (.inl ⟨(i,j),_⟩) => Finsupp.single A 1 + Finsupp.single (x i) 1 + Finsupp.single (x j) 1
  | .inr (.inr (.inl i)) => Finsupp.single B 1 + Finsupp.single (x i) 1
  | .inr (.inr (.inr i)) => Finsupp.single A 1 + Finsupp.single B 1 + Finsupp.single (x i) 1

private theorem graphPolynomial_as_monomial (c : Component k) :
    graphPolynomial c = monomial (coordinateExponent c) 1 := by
  rcases c with i | (⟨⟨i,j⟩,h⟩ | (i | i)) <;>
    simp [graphPolynomial, verticalPolynomial, coordinateExponent, X]

private theorem coordinateExponent_admissible (c : Component k) :
    squarefree (coordinateExponent c) ∧ graphIndex (coordinateExponent c) := by
  constructor
  · intro v
    rcases c with i | (⟨⟨i,j⟩,h⟩ | (i | i))
    · simp [coordinateExponent, Finsupp.single_apply]; split <;> decide
    · change i < j at h
      rcases v with t | b
      · simp [coordinateExponent, x, A, Finsupp.single_apply]
        split_ifs <;> omega
      · cases b <;> simp [coordinateExponent, x, A]
    · rcases v with t | b
      · simp [coordinateExponent, x, B, Finsupp.single_apply]; split <;> decide
      · cases b <;> simp [coordinateExponent, x, B]
    · rcases v with t | b
      · simp [coordinateExponent, x, A, B, Finsupp.single_apply]; split <;> decide
      · cases b <;> simp [coordinateExponent, x, A, B]
  · rcases c with (i | b) | (⟨⟨i,j⟩,_⟩ | (i | i))
    · simp [graphIndex, coordinateExponent, degreeX, x, A, Finsupp.single_apply]
    · cases b <;> simp [graphIndex, coordinateExponent, degreeX, x, A, B]
    · simp [graphIndex, coordinateExponent, degreeX, x, A, B, Finsupp.single_apply, Finset.sum_add_distrib]
    · simp [graphIndex, coordinateExponent, degreeX, x, A, B, Finsupp.single_apply]
    · simp [graphIndex, coordinateExponent, degreeX, x, A, B, Finsupp.single_apply]

/-- Each actual coordinate solves the diagonal equations and the variable-coefficient
mixed equation identically as a polynomial, not only at the marked point. -/
theorem graphPolynomial_solves (c : Component k) :
    (∀ v, pderiv v (pderiv v (graphPolynomial c)) = 0) ∧ L (graphPolynomial c) = 0 := by
  apply (graph_system_iff _).mpr
  intro m hm
  rw [graphPolynomial_as_monomial, mem_support_iff, coeff_monomial] at hm
  split_ifs at hm with h
  · have he := coordinateExponent_admissible c
    simpa [h] using he
  · exact (hm rfl).elim

/-- Entries of a symmetric Hessian, listing each off-diagonal pair once. -/
abbrev HessianRow (k : ℕ) := Var k ⊕ (Vertical k ⊕ Unit)

def rowPair : HessianRow k → Var k × Var k
  | .inl v => (v,v)
  | .inr (.inl (.inl p)) => (x p.val.1, x p.val.2)
  | .inr (.inl (.inr (.inl i))) => (B, x i)
  | .inr (.inl (.inr (.inr i))) => (A, x i)
  | .inr (.inr ()) => (A,B)

def packedHessian (p : Poly k) (r : HessianRow k) : ℝ := hessianAtOne p (rowPair r)

theorem packedHessians_linearIndependent (k : ℕ) :
    LinearIndependent ℝ (fun c : Vertical k ↦ packedHessian (verticalPolynomial c)) := by
  classical
  apply Fintype.linearIndependent_iff.mpr
  intro c h
  have hr (r : Vertical k) : _ := congrFun h (.inr (.inl r))
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply, Fintype.sum_sum_type,
    packedHessian] at hr
  have hm (p : PairIndex k) : c (.inl p) = 0 := by
    simpa [rowPair, hPair, hPairBx, hPairABx] using hr (.inl p)
  have ha (i : Fin k) : c (.inr (.inr i)) = 0 := by
    simpa [rowPair, hm, hABx, hAABx] using hr (.inr (.inr i))
  have hb (i : Fin k) : c (.inr (.inl i)) = 0 := by
    simpa [rowPair, hm, ha, hBBx] using hr (.inr (.inl i))
  rintro (p | (i | i))
  · exact hm p
  · exact hb i
  · exact ha i

/-- Symmetric weights 2 on ij, -1 on Ai, 0 on Bi and 1 on AB. -/
def mixedConstraint (H : HessianRow k → ℝ) : ℝ :=
  2 * (∑ i : Fin k, ∑ j : Fin k, if h : i < j then H (.inr (.inl (.inl ⟨(i,j),h⟩))) else 0) -
    (∑ i : Fin k, H (.inr (.inl (.inr (.inr i))))) + H (.inr (.inr ()))

theorem mixedConstraint_packedHessian (p : Poly k) :
    mixedConstraint (packedHessian p) = eval (fun _ ↦ 1) (L p) := by
  classical
  rw [L_eq_unordered]
  simp only [mixedConstraint, packedHessian, rowPair, hessianAtOne, ScalarModel.mixed,
    map_add, map_sub, map_mul, map_ofNat, map_sum, eval_X, one_mul, Finset.sum_filter]
  simp [apply_ite]

def hessianConstraints (k : ℕ) : (HessianRow k → ℝ) →ₗ[ℝ] (Var k → ℝ) × ℝ where
  toFun H := (fun v ↦ H (.inl v), mixedConstraint H)
  map_add' H K := by
    apply Prod.ext
    · rfl
    · have addPair (i j : Fin k) :
          (if h : i < j then H (.inr (.inl (.inl ⟨(i,j),h⟩))) + K (.inr (.inl (.inl ⟨(i,j),h⟩))) else 0) =
          (if h : i < j then H (.inr (.inl (.inl ⟨(i,j),h⟩))) else 0) +
          (if h : i < j then K (.inr (.inl (.inl ⟨(i,j),h⟩))) else 0) := by split <;> simp_all
      simp [mixedConstraint, addPair, Finset.sum_add_distrib]
      ring
  map_smul' a H := by
    apply Prod.ext
    · rfl
    · simp [mixedConstraint, apply_dite, Finset.mul_sum, mul_add, mul_sub, mul_left_comm]

theorem hessianConstraints_surjective (k : ℕ) : Function.Surjective (hessianConstraints k) := by
  rintro ⟨d,t⟩
  refine ⟨Sum.elim d (Sum.elim (fun _ ↦ 0) (fun _ ↦ t)), ?_⟩
  apply Prod.ext
  · rfl
  · simp [hessianConstraints, mixedConstraint]

theorem span_verticalHessians_eq_ker (k : ℕ) :
    Submodule.span ℝ (Set.range (fun c : Vertical k ↦ packedHessian (verticalPolynomial c))) =
      LinearMap.ker (hessianConstraints k) := by
  apply Submodule.eq_of_le_of_finrank_eq
  · apply Submodule.span_le.mpr
    rintro _ ⟨c, rfl⟩
    obtain ⟨hd, hL⟩ := graphPolynomial_solves (Sum.inr c : Component k)
    apply Prod.ext
    · funext v
      exact show eval (fun _ ↦ 1) (pderiv v (pderiv v (verticalPolynomial c))) = 0 by
        simpa [graphPolynomial] using congrArg (eval (fun _ ↦ 1)) (hd v)
    · change mixedConstraint (packedHessian (verticalPolynomial c)) = 0
      rw [mixedConstraint_packedHessian]
      simpa [graphPolynomial] using congrArg (eval (fun _ ↦ 1)) hL
  · rw [finrank_span_eq_card (packedHessians_linearIndependent k)]
    have h := (hessianConstraints k).finrank_range_add_finrank_ker
    rw [LinearMap.range_eq_top.mpr (hessianConstraints_surjective k), finrank_top] at h
    simp [HessianRow, Vertical, Var, Module.finrank_prod] at h
    simp [Vertical]
    have h' : (k + 2 + 1) + Module.finrank ℝ (LinearMap.ker (hessianConstraints k)) =
        (k + 2 + 1) + (Fintype.card (PairIndex k) + (k+k)) := h.trans (by ac_rfl)
    exact (Nat.add_left_cancel h').symm

/-- Euclidean orthogonality to each first coordinate derivative of the graph at one. -/
def normalAtOne (N : Component k → ℝ) : Prop :=
  ∀ i : Var k, ∑ c, N c * derivativeColumn (graphPolynomial c) (.inl i) = 0

/-- The normal vector (-DZᵀw,w) in horizontal and vertical coordinates. -/
def normalLift (w : Vertical k → ℝ) : Component k → ℝ
  | .inl i => - ∑ c, w c * derivativeColumn (verticalPolynomial c) (.inl i)
  | .inr c => w c

theorem normalLift_normalAtOne (w : Vertical k → ℝ) : normalAtOne (normalLift w) := by
  intro i
  rw [Fintype.sum_sum_type]
  simp [normalLift, graphPolynomial, gradient_X]

private theorem sum_graph_hessian (N : Component k → ℝ) :
    ∑ c, N c • packedHessian (graphPolynomial c) =
    ∑ c : Vertical k, N (.inr c) • packedHessian (verticalPolynomial c) := by
  funext i
  simp [Fintype.sum_sum_type, Finset.sum_apply, graphPolynomial, packedHessian, hessian_X]

/-- The Hessian forms obtained by dotting second graph derivatives with actual
normal vectors are exactly the zero-diagonal forms satisfying the weighted equation. -/
theorem normalHessianImage_eq_ker (k : ℕ) :
    {H : HessianRow k → ℝ | ∃ N : Component k → ℝ, normalAtOne N ∧
      H = ∑ c, N c • packedHessian (graphPolynomial c)} =
      (LinearMap.ker (hessianConstraints k) : Set (HessianRow k → ℝ)) := by
  rw [← span_verticalHessians_eq_ker]
  ext H
  constructor
  · rintro ⟨N, _, rfl⟩
    exact (Submodule.mem_span_range_iff_exists_fun ℝ).mpr ⟨fun c ↦ N (.inr c), (sum_graph_hessian N).symm⟩
  · intro hH
    obtain ⟨w, hw⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hH
    exact ⟨normalLift w, normalLift_normalAtOne w, hw.symm.trans (sum_graph_hessian (normalLift w)).symm⟩

/-- First derivatives followed by one copy of each symmetric second derivative. -/
def packedDerivativeColumn (p : Poly k) : (Var k → ℝ) × (HessianRow k → ℝ) :=
  (fun v ↦ derivativeColumn p (.inl v), packedHessian p)

/-- At the model point the derivative-column test for arbitrary first/second
data is exactly the diagonal and weighted mixed Hessian equations. -/
theorem mem_graphDerivativeSpan_iff (g : Var k → ℝ) (H : HessianRow k → ℝ) :
    (g,H) ∈ Submodule.span ℝ (Set.range
      (fun c : Component k ↦ packedDerivativeColumn (graphPolynomial c))) ↔
      H ∈ LinearMap.ker (hessianConstraints k) := by
  rw [← span_verticalHessians_eq_ker]
  constructor
  · intro h
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp h
    refine (Submodule.mem_span_range_iff_exists_fun ℝ).mpr ⟨fun v ↦ c (.inr v), ?_⟩
    rw [← sum_graph_hessian c]
    simpa [packedDerivativeColumn, Prod.snd_sum] using congrArg Prod.snd hc
  · intro h
    obtain ⟨w, hw⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp h
    let a (i : Var k) := g i - ∑ c, w c * derivativeColumn (verticalPolynomial c) (.inl i)
    refine (Submodule.mem_span_range_iff_exists_fun ℝ).mpr ⟨Sum.elim a w, ?_⟩
    apply Prod.ext
    · funext i
      rw [Prod.fst_sum, Finset.sum_apply, Fintype.sum_sum_type]
      simp [packedDerivativeColumn, graphPolynomial, gradient_X, a, -Fintype.sum_sum_type]
    · rw [Prod.snd_sum]
      change (∑ c, Sum.elim a w c • packedHessian (graphPolynomial c)) = H
      exact (sum_graph_hessian (Sum.elim a w)).trans hw

/-- First derivatives and symmetric second derivatives, in the graph coordinate order. -/
abbrev Data (k : ℕ) := (Var k → ℝ) × (HessianRow k → ℝ)

def packedDerivativeAt (z : Var k → ℝ) (p : Poly k) : Data k :=
  (fun i ↦ eval z (pderiv i p), fun r ↦ eval z (pderiv (rowPair r).1 (pderiv (rowPair r).2 p)))

def scaleData (z : Var k → ℝ) : Data k →ₗ[ℝ] Data k where
  toFun t := (fun i ↦ z i * t.1 i, fun r ↦ (z (rowPair r).1 * z (rowPair r).2) * t.2 r)
  map_add' t u := by ext <;> simp [mul_add]
  map_smul' a t := by ext <;> simp [mul_left_comm]

private theorem scaleData_injective (z : Var k → ℝ) (hz : ∀ i, z i ≠ 0) :
    Function.Injective (scaleData z) := by
  intro a b h
  apply Prod.ext
  · funext i
    exact mul_left_cancel₀ (hz i) (congrFun (congrArg Prod.fst h) i)
  · funext r
    exact mul_left_cancel₀ (mul_ne_zero (hz _) (hz _)) (congrFun (congrArg Prod.snd h) r)

private theorem eval_graph_one (c : Component k) : eval (fun _ ↦ 1) (graphPolynomial c) = 1 := by
  rcases c with i | (⟨⟨i,j⟩,_⟩ | (i | i)) <;> simp [graphPolynomial, verticalPolynomial]

private theorem eval_graph_ne_zero (c : Component k) (z : Var k → ℝ) (hz : ∀ i, z i ≠ 0) :
    eval z (graphPolynomial c) ≠ 0 := by
  rcases c with i | (⟨⟨i,j⟩,_⟩ | (i | i)) <;> simp [graphPolynomial, verticalPolynomial, hz]

private theorem euler_graph (c : Component k) (i : Var k) (z : Var k → ℝ) :
    z i * eval z (pderiv i (graphPolynomial c)) =
      ((coordinateExponent c i : ℕ) : ℝ) * eval z (graphPolynomial c) := by
  rw [graphPolynomial_as_monomial]
  simpa [nsmul_eq_mul] using congrArg (eval z)
    (X_mul_pderiv_monomial (i := i) (m := coordinateExponent c) (r := (1 : ℝ)))

private theorem mixed_euler_graph (c : Component k) {i j : Var k} (h : i ≠ j) (z : Var k → ℝ) :
    (z i * z j) * eval z (pderiv i (pderiv j (graphPolynomial c))) =
      ((coordinateExponent c i : ℕ) : ℝ) * (coordinateExponent c j : ℕ) * eval z (graphPolynomial c) := by
  let m := coordinateExponent c
  have he : ScalarModel.mixed i j (monomial m (1 : ℝ)) = monomial m ((m i : ℝ) * (m j : ℝ)) := by
    ext s
    rw [coeff_mixed _ _ h]
    by_cases hs : m = s <;> simp [coeff_monomial, hs]
  rw [graphPolynomial_as_monomial]
  simpa [ScalarModel.mixed, eval_monomial, m, mul_assoc] using congrArg (eval z) he

/-- Multiplying derivative rows by their coordinate factors simply rescales
each graph component column by the value of its own monomial. -/
theorem scaleData_graphColumn (z : Var k → ℝ) (c : Component k) :
    scaleData z (packedDerivativeAt z (graphPolynomial c)) =
      eval z (graphPolynomial c) • packedDerivativeColumn (graphPolynomial c) := by
  apply Prod.ext
  · funext i
    change z i * eval z (pderiv i _) = eval z (graphPolynomial c) * eval (fun _ ↦ 1) (pderiv i _)
    have h1 := euler_graph c i (fun _ ↦ 1)
    simp only [one_mul, eval_graph_one, mul_one] at h1
    rw [euler_graph, h1, mul_comm]
  · funext r
    let i := (rowPair r).1
    let j := (rowPair r).2
    change z i * z j * eval z (pderiv i (pderiv j _)) =
      eval z (graphPolynomial c) * eval (fun _ ↦ 1) (pderiv i (pderiv j _))
    by_cases h : i = j
    · rw [h]
      simp [(graphPolynomial_solves c).1]
    · have h1 := mixed_euler_graph c h (fun _ ↦ 1)
      simp only [one_mul, eval_graph_one, mul_one] at h1
      rw [mixed_euler_graph c h, h1, mul_comm]

/-- The graph first/second derivative matrix as a linear map on coefficients. -/
def graphColumnMap (z : Var k → ℝ) : (Component k → ℝ) →ₗ[ℝ] Data k :=
  Fintype.linearCombination ℝ (fun c ↦ packedDerivativeAt z (graphPolynomial c))

/-- The pure second derivatives are unweighted; the last constraint is the
variable-coefficient scalar equation of the graph at the given point. -/
def graphConstraintMap (z : Var k → ℝ) : Data k →ₗ[ℝ] (Var k → ℝ) × ℝ :=
  ((LinearMap.fst ℝ _ _).comp ((hessianConstraints k).comp (LinearMap.snd ℝ _ _))).prod
    ((LinearMap.snd ℝ _ _).comp ((hessianConstraints k).comp
      ((LinearMap.snd ℝ _ _).comp (scaleData z))))

theorem graphConstraintMap_apply (z : Var k → ℝ) (u : Data k) :
    graphConstraintMap z u = (fun i ↦ u.2 (.inl i), mixedConstraint (scaleData z u).2) := rfl

private theorem scaleData_mem_iff (z : Var k → ℝ) (hz : ∀ i, z i ≠ 0) (t : Data k) :
    t ∈ LinearMap.range (graphColumnMap z) ↔
      scaleData z t ∈ Submodule.span ℝ (Set.range
        (fun c : Component k ↦ packedDerivativeColumn (graphPolynomial c))) := by
  rw [Submodule.mem_span_range_iff_exists_fun]
  constructor
  · rintro ⟨a, rfl⟩
    refine ⟨fun c ↦ a c * eval z (graphPolynomial c), ?_⟩
    simp [graphColumnMap, Fintype.linearCombination_apply, map_sum, scaleData_graphColumn, smul_smul]
  · rintro ⟨w, hw⟩
    refine ⟨fun c ↦ w c / eval z (graphPolynomial c), (scaleData_injective z hz) ?_⟩
    rw [← hw]
    simp [graphColumnMap, Fintype.linearCombination_apply, map_sum, scaleData_graphColumn,
      smul_smul, eval_graph_ne_zero _ _ hz]

/-- The actual derivative-column image is the kernel of the paper's n+1
scalar equations throughout the open set of nonzero coordinates. -/
theorem range_graphColumnMap_eq_ker (z : Var k → ℝ) (hz : ∀ i, z i ≠ 0) :
    LinearMap.range (graphColumnMap z) = LinearMap.ker (graphConstraintMap z) := by
  ext t
  rw [scaleData_mem_iff z hz, ← Prod.eta (scaleData z t), mem_graphDerivativeSpan_iff]
  change ((fun v ↦ (z v * z v) * t.2 (.inl v)), mixedConstraint (scaleData z t).2) = (0,0) ↔
    ((fun v ↦ t.2 (.inl v)), mixedConstraint (scaleData z t).2) = (0,0)
  simp [Prod.ext_iff, funext_iff, hz]

/-- In the standard graph-coordinate reindexing these are ordinary derivatives
along coordinate lines, not just formal polynomial entries. -/
theorem coordinatePartial_graph (p : Poly k) (i : Var k) (z : Fin (k+2) → ℝ) :
    Jets.Ordinary.coordinatePartial (Jets.Ordinary.graphCoordinates k i)
      (fun t ↦ eval t (rename (Jets.Ordinary.graphCoordinates k) p)) z =
      eval (z ∘ Jets.Ordinary.graphCoordinates k) (pderiv i p) := by
  rw [Jets.Ordinary.coordinatePartial_eval, pderiv_rename (Jets.Ordinary.graphCoordinates k).injective]
  exact eval_rename _ _ _

theorem coordinatePartial_twice_graph (p : Poly k) (i j : Var k) (z : Fin (k+2) → ℝ) :
    Jets.Ordinary.coordinatePartial (Jets.Ordinary.graphCoordinates k i)
      (Jets.Ordinary.coordinatePartial (Jets.Ordinary.graphCoordinates k j)
        (fun t ↦ eval t (rename (Jets.Ordinary.graphCoordinates k) p))) z =
      eval (z ∘ Jets.Ordinary.graphCoordinates k) (pderiv i (pderiv j p)) := by
  rw [Jets.Ordinary.coordinatePartial_eval, Jets.Ordinary.coordinatePartial_eval,
    pderiv_rename (Jets.Ordinary.graphCoordinates k).injective,
    pderiv_rename (Jets.Ordinary.graphCoordinates k).injective]
  exact eval_rename _ _ _

/-- On scalar polynomial derivative data the constraint map computes the true
diagonal polynomial derivatives and the value of the original operator L. -/
theorem graphConstraintMap_packedDerivativeAt (z : Var k → ℝ) (p : Poly k) :
    graphConstraintMap z (packedDerivativeAt z p) =
      (fun i ↦ eval z (pderiv i (pderiv i p)), eval z (L p)) := by
  apply Prod.ext
  · rfl
  · rw [L_eq_unordered]
    simp [graphConstraintMap_apply, mixedConstraint, scaleData, packedDerivativeAt, rowPair,
      ScalarModel.mixed, Finset.sum_filter, apply_ite]

/-- The AB entry is a pivot for the mixed residual independently of the diagonals. -/
theorem graphConstraintMap_surjective (z : Var k → ℝ) (hz : z A * z B ≠ 0) :
    Function.Surjective (graphConstraintMap z) := by
  rintro ⟨d,t⟩
  let H : HessianRow k → ℝ := Sum.elim d (Sum.elim (fun _ ↦ 0) (fun _ ↦ t / (z A * z B)))
  refine ⟨(0,H), ?_⟩
  apply Prod.ext
  · rfl
  · simp [graphConstraintMap_apply, mixedConstraint, scaleData, rowPair, H]
    rw [mul_comm, div_mul_cancel₀ _ hz]

theorem graphColumnMap_injective (z : Var k → ℝ) (hz : ∀ i, z i ≠ 0) :
    Function.Injective (graphColumnMap z) := by
  apply LinearMap.ker_eq_bot.mp
  apply LinearMap.ker_eq_bot'.mpr
  intro w hw
  have he := congrArg (scaleData z) hw
  simp only [graphColumnMap, Fintype.linearCombination_apply, map_sum, map_smul,
    scaleData_graphColumn, smul_smul, map_zero] at he
  let a (c : Component k) := w c * eval z (graphPolynomial c)
  have hvSum : ∑ c : Vertical k, a (.inr c) • packedHessian (verticalPolynomial c) = 0 := by
    rw [← sum_graph_hessian a]
    simpa only [Prod.snd_sum, Prod.smul_snd, packedDerivativeColumn, Prod.snd_zero] using congrArg Prod.snd he
  have hv := Fintype.linearIndependent_iff.mp (packedHessians_linearIndependent k) _ hvSum
  have hzero (c : Component k) : a c = 0 := by
    rcases c with i | c
    · have hi := congrFun (congrArg Prod.fst he) i
      change (∑ c, a c • packedDerivativeColumn (graphPolynomial c)).1 i = 0 at hi
      rw [Prod.fst_sum, Finset.sum_apply, Fintype.sum_sum_type] at hi
      simpa [packedDerivativeColumn, graphPolynomial, gradient_X, hv, -Fintype.sum_sum_type] using hi
    · exact hv c
  exact funext fun c ↦ (mul_eq_zero.mp (hzero c)).resolve_right (eval_graph_ne_zero c z hz)

end GenericRigidity.Algebra.GraphGeometry
