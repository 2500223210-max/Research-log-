module

public import GenericRigidity.Jets.Metric
public import Mathlib.Algebra.MvPolynomial.CommRing
public import Mathlib.Analysis.Calculus.Deriv.Add
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Data.Finsupp.Weight
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring

/-! Principal-symbol tests in ordinary polynomial jet coordinates, centered at zero. -/

@[expose] public section

namespace GenericRigidity.Local.MetricSymbol

open GenericRigidity.Jets MvPolynomial

noncomputable section

variable {n K : ℕ}

abbrev SourcePolynomial (n : ℕ) := MvPolynomial (Fin n) ℝ

/-- The centered linear form with covector `ξ`. -/
def linearForm (ξ : Fin n → ℝ) : SourcePolynomial n :=
  ∑ i, C (ξ i) * X i

/-- The ordinary multi-index power appearing in the symbol. -/
def covectorPower (ξ : Fin n → ℝ) (α : MultiIndex n) : ℝ :=
  ∏ i, ξ i ^ α i

private theorem order_add (α β : MultiIndex n) : order (α + β) = order α + order β :=
  Finsupp.degree.map_add _ _

private theorem order_single (i : Fin n) : order (Finsupp.single i 1) = 1 :=
  Finsupp.degree_single i 1

private theorem order_eq_zero {α : MultiIndex n} (h : order α = 0) : α = 0 := by
  change Finsupp.degree α = 0 at h
  ext i
  have hi := Finsupp.le_degree i α
  rw [h] at hi
  exact Nat.eq_zero_of_le_zero hi

private theorem covectorPower_add_single (ξ : Fin n → ℝ) (α : MultiIndex n) (i : Fin n) :
    covectorPower ξ (α + Finsupp.single i 1) = ξ i * covectorPower ξ α := by
  classical
  unfold covectorPower
  simp only [Finsupp.add_apply, pow_add, Finset.prod_mul_distrib]
  rw [Finset.prod_eq_single i (f := fun j => ξ j ^ (Finsupp.single i 1 : MultiIndex n) j)]
  · simp [mul_comm]
  · intro j _ hj
    simp [Finsupp.single_eq_of_ne hj]
  · simp

theorem pderiv_linearForm (ξ : Fin n → ℝ) (i : Fin n) :
    pderiv i (linearForm ξ) = C (ξ i) := by
  classical
  simp [linearForm, pderiv_X, Pi.single_apply, eq_comm, mul_ite]

private theorem pderiv_linearForm_pow (ξ : Fin n → ℝ) (k : ℕ) (i : Fin n) :
    pderiv i (linearForm ξ ^ (k + 1)) = C ((k + 1 : ℕ) * ξ i) * linearForm ξ ^ k := by
  rw [pderiv_pow, pderiv_linearForm]
  simp [Nat.cast_succ, mul_comm, mul_left_comm, mul_assoc]

private theorem coordinate_C_mul (a : ℝ) (P : SourcePolynomial n) (α : MultiIndex n) :
    polynomialCoordinate (C a * P) α = a * polynomialCoordinate P α := by
  simp [polynomialCoordinate, coeff_C_mul, mul_left_comm]

private theorem list_order (l : List (Fin n)) :
    order (l : Multiset (Fin n)).toFinsupp = l.length := by
  induction l with
  | nil => simp [order]
  | cons i l ih =>
    change order (i ::ₘ (l : Multiset (Fin n))).toFinsupp = _
    rw [← Multiset.singleton_add, map_add, Multiset.toFinsupp_singleton, order_add,
      order_single, ih]
    simp [Nat.add_comm]

private theorem coordinate_linearForm_pow_list (ξ : Fin n → ℝ) (k : ℕ) (l : List (Fin n))
    (h : l.length ≤ k) :
    polynomialCoordinate (linearForm ξ ^ k) (l : Multiset (Fin n)).toFinsupp =
      if l.length = k then (k.factorial : ℝ) * covectorPower ξ (l : Multiset (Fin n)).toFinsupp
      else 0 := by
  induction l generalizing k with
  | nil =>
    cases k with
    | zero => simp [polynomialCoordinate, multiFactorial, covectorPower]
    | succ k =>
      simp [polynomialCoordinate, multiFactorial, linearForm, ← constantCoeff_eq]
  | cons i l ih =>
    cases k with
    | zero => simp at h
    | succ k =>
      have h' : l.length ≤ k := by simpa using h
      have hm : ((i :: l : List (Fin n)) : Multiset (Fin n)).toFinsupp =
          (l : Multiset (Fin n)).toFinsupp + Finsupp.single i 1 := by
        change (i ::ₘ (l : Multiset (Fin n))).toFinsupp = _
        rw [← Multiset.singleton_add, map_add, Multiset.toFinsupp_singleton, add_comm]
      rw [hm, ← polynomialCoordinate_pderiv, pderiv_linearForm_pow, coordinate_C_mul, ih k h',
        covectorPower_add_single]
      simp only [List.length_cons, Nat.succ_inj]
      split <;> simp [Nat.factorial_succ, Nat.cast_mul, mul_assoc, mul_left_comm]

/-- Ordinary derivatives below order `k` vanish, and at order `k` the
coefficient is `k!` times the monomial in the covector components. -/
theorem polynomialCoordinate_linearForm_pow (ξ : Fin n → ℝ) (k : ℕ) (α : MultiIndex n)
    (h : order α ≤ k) :
    polynomialCoordinate (linearForm ξ ^ k) α =
      if order α = k then (k.factorial : ℝ) * covectorPower ξ α else 0 := by
  let l := α.toMultiset.toList
  have hl : (l : Multiset (Fin n)).toFinsupp = α :=
    Multiset.toFinsupp_eq_iff.mpr (Multiset.coe_toList _)
  have hlen := list_order l
  rw [hl] at hlen
  simpa [hl, ← hlen] using coordinate_linearForm_pow_list ξ k l (hlen ▸ h)

/-- Multiplying the pure power test by a polynomial tensor entry retains only its
value at zero in the top block of the tested jet. -/
theorem polynomialCoordinate_linearForm_pow_mul (ξ : Fin n → ℝ) (k : ℕ)
    (Q : SourcePolynomial n) (α : MultiIndex n) (h : order α ≤ k) :
    polynomialCoordinate (linearForm ξ ^ k * Q) α =
      (if order α = k then (k.factorial : ℝ) * covectorPower ξ α else 0) *
        polynomialCoordinate Q 0 := by
  classical
  rw [polynomialCoordinate_mul, Finset.sum_eq_single (α, 0)]
  · simp [splitWeight, polynomialCoordinate_linearForm_pow ξ k α h]
  · intro t ht hne
    have ht' := Finset.mem_antidiagonal.mp ht
    have hlt : order t.1 < k := by
      have heq := (order_add t.1 t.2).symm.trans (congrArg order ht')
      by_contra! hk
      have hz := order_eq_zero (show order t.2 = 0 by omega)
      apply hne
      apply Prod.ext
      · simpa [hz] using ht'
      · exact hz
    simp [polynomialCoordinate_linearForm_pow ξ k t.1 hlt.le, hlt.ne]
  · simp

abbrev SymmetricEntries (n : ℕ) := Sym2 (Fin n) → ℝ
abbrev MetricJetEntries (n K : ℕ) := Sym2 (Fin n) × JetIndex n K → ℝ

/-- The exact-order block of a tensor multiplied by the pure power in direction `ξ`. -/
def symbolJet (ξ : Fin n → ℝ) (h : SymmetricEntries n) : MetricJetEntries n K :=
  fun z => if order z.2.val = K then covectorPower ξ z.2.val * h z.1 else 0

/-- The principal symbol of a linear functional on metric jets. -/
def principalSymbol (L : MetricJetEntries n K →ₗ[ℝ] ℝ) (ξ : Fin n → ℝ)
    (h : SymmetricEntries n) : ℝ :=
  L (symbolJet ξ h)

/-- The jet of a symmetric polynomial tensor in fixed coordinates. -/
def tensorJet (H : Sym2 (Fin n) → SourcePolynomial n) : MetricJetEntries n K :=
  fun z => polynomialCoordinate (H z.1) z.2.val

theorem tensorJet_power_test (ξ : Fin n → ℝ) (H : Sym2 (Fin n) → SourcePolynomial n) :
    tensorJet (K := K) (fun i => linearForm ξ ^ K * H i) =
      (K.factorial : ℝ) • symbolJet ξ (fun i => polynomialCoordinate (H i) 0) := by
  funext z
  rw [tensorJet, polynomialCoordinate_linearForm_pow_mul ξ K (H z.1) _ z.2.property]
  simp only [symbolJet, Pi.smul_apply, smul_eq_mul]
  split <;> simp [mul_assoc]

theorem tensorJet_power_succ_test (ξ : Fin n → ℝ) (H : Sym2 (Fin n) → SourcePolynomial n) :
    tensorJet (K := K) (fun i => linearForm ξ ^ (K+1) * H i) = 0 := by
  funext z
  have hz : order z.2.val < K+1 := Nat.lt_succ_of_le z.2.property
  rw [tensorJet, polynomialCoordinate_linearForm_pow_mul ξ (K+1) (H z.1) _ hz.le]
  simp [hz.ne]

/-- The pure-power scalar test yields the Hessian principal-symbol equation. -/
theorem principalSymbol_annihilates_hessian (L : MetricJetEntries n K →ₗ[ℝ] ℝ)
    (ξ : Fin n → ℝ) (H : Sym2 (Fin n) → SourcePolynomial n)
    (h : L (tensorJet (fun i => linearForm ξ ^ K * H i)) = 0) :
    principalSymbol L ξ (fun i => polynomialCoordinate (H i) 0) = 0 := by
  rw [tensorJet_power_test, map_smul, smul_eq_mul] at h
  have hK : (K.factorial : ℝ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos K).ne'
  exact (mul_eq_zero.mp h).resolve_left hK

/-- The symmetric product of two covectors, with the manuscript's factor of one half. -/
def symProduct (ξ η : Fin n → ℝ) : SymmetricEntries n :=
  Sym2.lift ⟨fun i j => (ξ i * η j + ξ j * η i) / 2, fun i j => by ring⟩

/-- The symmetrized covariant derivative test, including the lower-order
connection term. `Γ` records the connection coefficients as polynomials. -/
def tangentTest (ξ η : Fin n → ℝ) (Γ : Sym2 (Fin n) → Fin n → SourcePolynomial n) :
    Sym2 (Fin n) → SourcePolynomial n :=
  fun p => Sym2.lift ⟨fun i j =>
    C (1 / 2) * (C (η j) * pderiv i (linearForm ξ ^ (K+1)) +
      C (η i) * pderiv j (linearForm ξ ^ (K+1))),
      fun i j => by dsimp only; rw [add_comm]⟩ p -
    linearForm ξ ^ (K+1) * (∑ a, C (η a) * Γ p a)

private theorem coordinate_sub (P Q : SourcePolynomial n) (α : MultiIndex n) :
    polynomialCoordinate (P - Q) α =
      polynomialCoordinate P α - polynomialCoordinate Q α := by
  simp [polynomialCoordinate, MvPolynomial.coeff_sub, mul_sub]

theorem tensorJet_tangent_test (ξ η : Fin n → ℝ)
    (Γ : Sym2 (Fin n) → Fin n → SourcePolynomial n) :
    tensorJet (K := K) (tangentTest (K := K) ξ η Γ) =
      ((K+1 : ℝ) * (K.factorial : ℝ)) • symbolJet ξ (symProduct ξ η) := by
  funext z
  obtain ⟨p, α⟩ := z
  refine Sym2.inductionOn p (fun i j => ?_)
  ·
    have hΓ := congrFun (tensorJet_power_succ_test (K := K) ξ
      (fun p => ∑ a, C (η a) * Γ p a)) (Sym2.mk i j, α)
    change polynomialCoordinate (linearForm ξ ^ (K+1) * _) α.val = 0 at hΓ
    simp only [tensorJet, tangentTest, Sym2.lift_mk, coordinate_sub, hΓ, sub_zero,
      pderiv_linearForm_pow, Pi.smul_apply, smul_eq_mul]
    rw [← mul_assoc, ← mul_assoc (C (η i)), ← add_mul, ← mul_assoc,
      ← map_mul, ← map_mul, ← map_add, ← map_mul, coordinate_C_mul,
      polynomialCoordinate_linearForm_pow ξ K α.val α.property]
    simp only [symbolJet, symProduct, Sym2.lift_mk, Nat.cast_add, Nat.cast_one]
    split <;> ring

/-- The tangent test yields the principal-symbol equation for ξ ⊙ η. -/
theorem principalSymbol_annihilates_tangent (L : MetricJetEntries n K →ₗ[ℝ] ℝ)
    (ξ η : Fin n → ℝ) (Γ : Sym2 (Fin n) → Fin n → SourcePolynomial n)
    (h : L (tensorJet (tangentTest (K := K) ξ η Γ)) = 0) :
    principalSymbol L ξ (symProduct ξ η) = 0 := by
  rw [tensorJet_tangent_test, map_smul, smul_eq_mul] at h
  have hK : (K.factorial : ℝ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos K).ne'
  have hK' : (K + 1 : ℝ) ≠ 0 := by positivity
  exact (mul_eq_zero.mp h).resolve_left (mul_ne_zero hK' hK)

/-- Linearization of a polynomial at a point in its independent coordinate space. -/
def linearization {ι : Type*} [Fintype ι] (P : MvPolynomial ι ℝ) (m : ι → ℝ) :
    (ι → ℝ) →ₗ[ℝ] ℝ where
  toFun h := ∑ z, eval m (pderiv z P) * h z
  map_add' h j := by simp [Pi.add_apply, mul_add, Finset.sum_add_distrib]
  map_smul' c h := by
    simp [Pi.smul_apply, smul_eq_mul, Finset.mul_sum, mul_left_comm]

private theorem hasDerivAt_eval_curve {ι : Type*} [Fintype ι] (P : MvPolynomial ι ℝ)
    (c : ℝ → ι → ℝ) (v : ι → ℝ) (hc : ∀ i, HasDerivAt (fun t => c t i) (v i) 0) :
    HasDerivAt (fun t => eval (c t) P) (linearization P (c 0) v) 0 := by
  classical
  induction P using MvPolynomial.induction_on with
  | C r => simpa [linearization, pderiv_C] using (hasDerivAt_const (0 : ℝ) r)
  | add P Q hp hq =>
    simpa [linearization, add_mul, Finset.sum_add_distrib] using HasDerivAt.fun_add hp hq
  | mul_X P i hp =>
    convert hp.mul (hc i) using 1
    · funext t
      simp
    · simp only [linearization, LinearMap.coe_mk, AddHom.coe_mk, pderiv_mul, map_add,
        map_mul, eval_X, add_mul, Finset.sum_add_distrib]
      rw [show (∑ z, eval (c 0) (pderiv z P) * c 0 i * v z) =
          (∑ z, eval (c 0) (pderiv z P) * v z) * c 0 i by
        simp only [Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro z _
        ring]
      rw [Finset.sum_eq_single i (f := fun z => eval (c 0) P *
        eval (c 0) (pderiv z (X i)) * v z)]
      · simp [add_comm]
      · intro z _ hzi
        simp [pderiv_X_of_ne hzi.symm]
      · simp

/-- If a coordinate curve satisfies the polynomial relation, its velocity
is annihilated by the relation's linearization at the base point. -/
theorem linearization_annihilates_curve {ι : Type*} [Fintype ι]
    (P : MvPolynomial ι ℝ) (c : ℝ → ι → ℝ) (v : ι → ℝ)
    (hc : ∀ i, HasDerivAt (fun t => c t i) (v i) 0)
    (hP : ∀ t, eval (c t) P = 0) :
    linearization P (c 0) v = 0 := by
  have h := (hasDerivAt_eval_curve P c v hc).deriv
  simpa only [hP, deriv_const] using h.symm

/-- The induced metric of a polynomial map, indexed by unordered pairs. -/
def polynomialMetricEntries {q : ℕ} (f : Fin q → SourcePolynomial n) :
    Sym2 (Fin n) → SourcePolynomial n :=
  Sym2.lift ⟨polynomialMetric f, fun i j => by simp [polynomialMetric, mul_comm]⟩

/-- First variation of the induced metric along a polynomial vector field. -/
def variationEntries {q : ℕ} (f w : Fin q → SourcePolynomial n) :
    Sym2 (Fin n) → SourcePolynomial n :=
  Sym2.lift ⟨fun i j => ∑ a, (pderiv i (w a) * pderiv j (f a) +
    pderiv i (f a) * pderiv j (w a)), fun i j => by
      apply Finset.sum_congr rfl
      intro a _
      ring⟩

private theorem polynomialMetricEntries_path {q : ℕ} (f w : Fin q → SourcePolynomial n)
    (t : ℝ) (p : Sym2 (Fin n)) :
    polynomialMetricEntries (fun a => f a + C t * w a) p =
      polynomialMetricEntries f p + C t * variationEntries f w p +
        C (t ^ 2) * polynomialMetricEntries w p := by
  refine Sym2.inductionOn p (fun i j => ?_)
  simp only [polynomialMetricEntries, variationEntries, Sym2.lift_mk, polynomialMetric,
    map_add, pderiv_C_mul, Finset.mul_sum, ← Finset.sum_add_distrib, map_pow]
  apply Finset.sum_congr rfl
  intro a _
  ring

private theorem coordinate_add (P Q : SourcePolynomial n) (α : MultiIndex n) :
    polynomialCoordinate (P + Q) α =
      polynomialCoordinate P α + polynomialCoordinate Q α := by
  simp [polynomialCoordinate, MvPolynomial.coeff_add, mul_add]

/-- The common metric relation annihilates every variation of a polynomial map
whose metric jet is the base point of the linearization. -/
theorem linearization_annihilates_metric_variation {q : ℕ}
    (P : MvPolynomial (MetricVariable n K) ℝ)
    (hP : aeval (metricJetFamily q K) P = 0)
    (f w : Fin q → SourcePolynomial n) (m : MetricJetEntries n K)
    (hm : tensorJet (polynomialMetricEntries f) = m) :
    linearization P m (tensorJet (variationEntries f w)) = 0 := by
  let c : ℝ → MetricJetEntries n K :=
    fun t => tensorJet (polynomialMetricEntries (fun a => f a + C t * w a))
  have hbase : c 0 = m := by
    change tensorJet (polynomialMetricEntries (fun a => f a + C 0 * w a)) = m
    simpa only [map_zero, zero_mul, add_zero] using hm
  rw [← hbase]
  apply linearization_annihilates_curve P c
  · intro z
    change HasDerivAt (fun t => polynomialCoordinate
      (polynomialMetricEntries (fun a => f a + C t * w a) z.1) z.2.val) _ 0
    simp only [polynomialMetricEntries_path, coordinate_add, coordinate_C_mul]
    have h1 := (hasDerivAt_id (0 : ℝ)).mul_const
      (polynomialCoordinate (variationEntries f w z.1) z.2.val)
    have h2 := ((hasDerivAt_id (0 : ℝ)).mul (hasDerivAt_id (0 : ℝ))).mul_const
      (polynomialCoordinate (polynomialMetricEntries w z.1) z.2.val)
    simpa [tensorJet, id, pow_two] using
      HasDerivAt.fun_add (HasDerivAt.fun_add
        (hasDerivAt_const (0 : ℝ) (polynomialCoordinate (polynomialMetricEntries f z.1)
          z.2.val)) h1) h2
  · intro t
    let fₜ : Fin q → SourcePolynomial n := fun a => f a + C t * w a
    let u := Function.uncurry (polynomialMapJet (K+1) fₜ)
    have he : aeval (fun z => aeval u (metricJetFamily q K z)) P = 0 := by
      rw [← comp_aeval_apply, hP, map_zero]
    have hc : c t = fun z => aeval u (metricJetFamily q K z) := by
      funext z
      obtain ⟨p, α⟩ := z
      refine Sym2.inductionOn p (fun i j => ?_)
      simp [c, tensorJet, polynomialMetricEntries, u, fₜ, eval_metricJetPoly,
        metricJet_polynomialMap]
    simpa only [hc, aeval_eq_eval] using he

/-- Evaluate an ordinary zeroth derivative as the constant coefficient. -/
theorem polynomialCoordinate_zero (Q : SourcePolynomial n) :
    polynomialCoordinate Q 0 = constantCoeff Q := by
  simp [polynomialCoordinate, multiFactorial, constantCoeff_eq]

/-- The tangent covector produced by a constant ambient vector at the base point. -/
def tangentCovector {q : ℕ} (f : Fin q → SourcePolynomial n) (A : Fin q → ℝ) :
    Fin n → ℝ :=
  fun i => ∑ a, A a * polynomialCoordinate (pderiv i (f a)) 0

private theorem tensorJet_ambient_tangent_test {q : ℕ}
    (f : Fin q → SourcePolynomial n) (A : Fin q → ℝ) (ξ : Fin n → ℝ) :
    tensorJet (K := K) (variationEntries f (fun a => C (A a) * linearForm ξ ^ (K+1))) =
      (2 * (K+1 : ℝ) * (K.factorial : ℝ)) • symbolJet ξ (symProduct ξ (tangentCovector f A)) := by
  funext z
  obtain ⟨p, α⟩ := z
  refine Sym2.inductionOn p (fun i j => ?_)
  let Q : SourcePolynomial n := C (K+1 : ℝ) *
    (C (ξ i) * (∑ a, C (A a) * pderiv j (f a)) +
      C (ξ j) * (∑ a, C (A a) * pderiv i (f a)))
  have hQ : variationEntries f (fun a => C (A a) * linearForm ξ ^ (K+1)) (Sym2.mk i j) =
      linearForm ξ ^ K * Q := by
    simp only [variationEntries, Sym2.lift_mk, pderiv_C_mul, pderiv_linearForm_pow, Q,
      Nat.cast_add, Nat.cast_one, map_mul, mul_add, Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro a _
    ring
  simp only [tensorJet, hQ, polynomialCoordinate_linearForm_pow_mul ξ K Q _ α.property,
    Pi.smul_apply, smul_eq_mul, symbolJet, symProduct, Sym2.lift_mk]
  simp only [polynomialCoordinate_zero, Q, map_mul, map_add, map_sum, constantCoeff_C,
    tangentCovector]
  split <;> ring

/-- A relation on metric jets annihilates the tangent symbol at every polynomial
map whose first derivatives span all source covectors via the ambient pairing. -/
theorem principalSymbol_metric_tangent {q : ℕ} (P : MvPolynomial (MetricVariable n K) ℝ)
    (hP : aeval (metricJetFamily q K) P = 0) (f : Fin q → SourcePolynomial n)
    (hspan : Function.Surjective (tangentCovector f)) (ξ η : Fin n → ℝ) :
    principalSymbol (linearization P (tensorJet (polynomialMetricEntries f))) ξ
      (symProduct ξ η) = 0 := by
  obtain ⟨A, rfl⟩ := hspan η
  have h := linearization_annihilates_metric_variation P hP f
    (fun a => C (A a) * linearForm ξ ^ (K+1)) _ rfl
  rw [tensorJet_ambient_tangent_test, map_smul, smul_eq_mul] at h
  have hK : (K.factorial : ℝ) ≠ 0 := by exact_mod_cast (Nat.factorial_pos K).ne'
  have hK' : (2 * (K+1 : ℝ)) ≠ 0 := by positivity
  exact (mul_eq_zero.mp h).resolve_left (mul_ne_zero hK' hK)

end
end GenericRigidity.Local.MetricSymbol
