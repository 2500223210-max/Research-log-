module

public import GenericRigidity.Jets.Metric
public import Mathlib.Algebra.MvPolynomial.CommRing
public import Mathlib.Algebra.MvPolynomial.Funext
public import Mathlib.Analysis.Calculus.Deriv.Add
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Data.Finsupp.Weight
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.Tactic.Linarith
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

/-- Ordinary coordinates of a power times a factor whose first jet vanishes. -/
theorem polynomialCoordinate_linearForm_pow_mul_of_firstJet_zero (ξ : Fin n → ℝ)
    (Q : SourcePolynomial n) (α : MultiIndex n) (hα : order α ≤ K + 1)
    (hQ : ∀ β : MultiIndex n, order β ≤ 1 → polynomialCoordinate Q β = 0) :
    polynomialCoordinate (linearForm ξ ^ K * Q) α = 0 := by
  rw [polynomialCoordinate_mul]
  apply Finset.sum_eq_zero
  intro t ht
  have ht' := Finset.mem_antidiagonal.mp ht
  have heq := (order_add t.1 t.2).symm.trans (congrArg order ht')
  by_cases h : order t.1 < K
  · simp [polynomialCoordinate_linearForm_pow ξ K t.1 h.le, h.ne]
  · rw [hQ t.2 (by omega)]
    simp

private theorem tensorJet_sub (H J : Sym2 (Fin n) → SourcePolynomial n) :
    tensorJet (K := K) (fun p => H p - J p) = tensorJet H - tensorJet J := by
  funext z
  simp [tensorJet, coordinate_sub]

/-- The pairing of a polynomial vector field with the first derivatives of a map. -/
def pairingCovector {q : ℕ} (f V : Fin q → SourcePolynomial n) (i : Fin n) :
    SourcePolynomial n :=
  ∑ a, V a * pderiv i (f a)

/-- The symmetrized second derivative paired against the vector field. -/
def pairedSecondDerivatives {q : ℕ} (f V : Fin q → SourcePolynomial n) (i j : Fin n) :
    SourcePolynomial n :=
  ∑ a, V a * (pderiv i (pderiv j (f a)) + pderiv j (pderiv i (f a)))

private theorem variationEntries_mul {q : ℕ} (f V : Fin q → SourcePolynomial n)
    (φ : SourcePolynomial n) (i j : Fin n) :
    variationEntries f (fun a => φ * V a) (Sym2.mk i j) =
      pderiv i (φ * pairingCovector f V j) + pderiv j (φ * pairingCovector f V i) -
        φ * pairedSecondDerivatives f V i j := by
  simp only [variationEntries, Sym2.lift_mk, pderiv_mul, pairingCovector,
    pairedSecondDerivatives, Finset.mul_sum, map_sum, ← Finset.sum_add_distrib,
    ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro a _
  ring

/-- The scalar metric variation for the target component numbered `b`. -/
private theorem variationEntries_single {q : ℕ} (g : Fin q → SourcePolynomial n)
    (b : Fin q) (φ : SourcePolynomial n) (i j : Fin n) :
    variationEntries g (fun a => if a = b then φ else 0) (Sym2.mk i j) =
      pderiv i φ * pderiv j (g b) + pderiv i (g b) * pderiv j φ := by
  simp only [variationEntries, Sym2.lift_mk]
  rw [Finset.sum_eq_single b]
  · simp
  · intro a _ hab
    simp [hab]
  · simp

/-- The scalar Hessian with the second derivative of the common metric frame
subtracted. If the pairing field is tangent at the base point and pairs with the
first derivatives as `du`, its value there is the covariant Hessian. -/
def correctedHessian {q : ℕ} (f V : Fin q → SourcePolynomial n) (u : SourcePolynomial n) :
    Sym2 (Fin n) → SourcePolynomial n :=
  Sym2.lift ⟨fun i j => C (1 / 2) *
    (pderiv i (pderiv j u) + pderiv j (pderiv i u) - pairedSecondDerivatives f V i j),
    fun i j => by simp only [pairedSecondDerivatives, add_comm]⟩

private theorem variationEntries_difference {q : ℕ}
    (f g V : Fin q → SourcePolynomial n) (b : Fin q) (φ : SourcePolynomial n) (i j : Fin n) :
    variationEntries f (fun a => φ * V a) (Sym2.mk i j) -
      variationEntries g (fun a => if a = b then φ else 0) (Sym2.mk i j) =
    φ * (C 2 * correctedHessian f V (g b) (Sym2.mk i j)) -
      pderiv i (φ * (pderiv j (g b) - pairingCovector f V j)) -
      pderiv j (φ * (pderiv i (g b) - pairingCovector f V i)) := by
  rw [variationEntries_single, variationEntries_mul]
  simp only [correctedHessian, Sym2.lift_mk]
  rw [← mul_assoc (C 2), ← map_mul, show (2 : ℝ) * (1 / 2) = 1 by norm_num,
    map_one, one_mul]
  simp only [mul_sub, map_sub, pderiv_mul]
  ring

/-- The relation gives a Hessian constraint for polynomial maps with a common
metric jet. The polynomial field `V` only has to match `du` through first order,
which is the amount of matching used in this test. -/
theorem principalSymbol_metric_hessian {q : ℕ} (P : MvPolynomial (MetricVariable n K) ℝ)
    (hP : aeval (metricJetFamily q K) P = 0) (f g V : Fin q → SourcePolynomial n) (b : Fin q)
    (hm : tensorJet (K := K) (polynomialMetricEntries g) =
      tensorJet (polynomialMetricEntries f))
    (hV : ∀ i (α : MultiIndex n), order α ≤ 1 →
      polynomialCoordinate (pderiv i (g b) - pairingCovector f V i) α = 0)
    (ξ : Fin n → ℝ) :
    principalSymbol (linearization P (tensorJet (polynomialMetricEntries f))) ξ
      (fun p => polynomialCoordinate (correctedHessian f V (g b) p) 0) = 0 := by
  let φ := linearForm ξ ^ K
  let Hg := variationEntries g (fun a => if a = b then φ else 0)
  let Hf := variationEntries f (fun a => φ * V a)
  let H := correctedHessian f V (g b)
  let L := linearization P (tensorJet (polynomialMetricEntries f))
  have hHg : L (tensorJet Hg) = 0 :=
    linearization_annihilates_metric_variation P hP g _ _ hm
  have hHf : L (tensorJet Hf) = 0 :=
    linearization_annihilates_metric_variation P hP f _ _ rfl
  have hd : tensorJet (K := K) (fun p => Hf p - Hg p) =
      tensorJet (fun p => φ * (C 2 * H p)) := by
    funext z
    obtain ⟨p, α⟩ := z
    refine Sym2.inductionOn p (fun i j => ?_)
    have he (i j : Fin n) :
        polynomialCoordinate (pderiv i (φ * (pderiv j (g b) - pairingCovector f V j)))
          α.val = 0 := by
      rw [polynomialCoordinate_pderiv]
      apply polynomialCoordinate_linearForm_pow_mul_of_firstJet_zero
      · rw [order_add, order_single]
        exact Nat.add_le_add_right α.property 1
      · exact hV j
    simp only [tensorJet, Hg, Hf, H, variationEntries_difference, coordinate_sub, he, sub_zero]
  have ht : L (tensorJet (fun p => φ * (C 2 * H p))) = 0 := by
    rw [← hd, tensorJet_sub, map_sub, hHg, hHf, sub_zero]
  have ht' := principalSymbol_annihilates_hessian L ξ (fun p => C 2 * H p) ht
  have hsym :
      symbolJet (K := K) ξ (fun p => polynomialCoordinate (C 2 * H p) 0) =
        (2 : ℝ) • symbolJet ξ (fun p => polynomialCoordinate (H p) 0) := by
    funext z
    simp only [symbolJet, coordinate_C_mul, Pi.smul_apply, smul_eq_mul]
    split <;> ring
  rw [principalSymbol, hsym, map_smul, smul_eq_mul] at ht'
  exact (mul_eq_zero.mp ht').resolve_left (by norm_num)

private theorem order_le_one_cases (α : MultiIndex n) (hα : order α ≤ 1) :
    α = 0 ∨ ∃ i, α = Finsupp.single i 1 := by
  by_cases h0 : α = 0
  · exact Or.inl h0
  · right
    obtain ⟨i, hi⟩ : ∃ i, α i ≠ 0 := by
      by_contra! h
      apply h0
      ext i
      exact h i
    have hdecomp : Finsupp.single i (α i) + α.erase i = α := Finsupp.single_add_erase i α
    have horder := congrArg order hdecomp
    rw [order_add, show order (Finsupp.single i (α i)) = α i from Finsupp.degree_single _ _] at horder
    have hsingle : α i = 1 := by omega
    have herase : α.erase i = 0 := order_eq_zero (by omega)
    exact ⟨i, by simpa [hsingle, herase] using hdecomp.symm⟩

/-- Match the scalar differential through first order by an affine polynomial
field, with any prescribed compatible value at the base point. -/
theorem exists_affine_pairing_field {q : ℕ} (f : Fin q → SourcePolynomial n)
    (u : SourcePolynomial n) (A : Fin q → ℝ) (hspan : Function.Surjective (tangentCovector f))
    (hA : ∀ i, tangentCovector f A i = polynomialCoordinate (pderiv i u) 0) :
    ∃ V : Fin q → SourcePolynomial n,
      (∀ a, polynomialCoordinate (V a) 0 = A a) ∧
      ∀ i (α : MultiIndex n), order α ≤ 1 →
        polynomialCoordinate (pderiv i u - pairingCovector f V i) α = 0 := by
  classical
  let target (j i : Fin n) := polynomialCoordinate (pderiv j (pderiv i u)) 0 -
    ∑ a, A a * polynomialCoordinate (pderiv j (pderiv i (f a))) 0
  choose B hB using fun j => hspan (target j)
  let V : Fin q → SourcePolynomial n := fun a => C (A a) + linearForm (fun j => B j a)
  have hVc (a : Fin q) : constantCoeff (V a) = A a := by
    simp [V, linearForm]
  have hV₀ (a : Fin q) : polynomialCoordinate (V a) 0 = A a := by
    rw [polynomialCoordinate_zero, hVc]
  have hV₁ (a : Fin q) (j : Fin n) : pderiv j (V a) = C (B j a) := by
    simp [V, pderiv_linearForm]
  refine ⟨V, hV₀, ?_⟩
  intro i α hα
  rcases order_le_one_cases α hα with h0 | ⟨j, hj⟩
  · subst α
    rw [coordinate_sub, sub_eq_zero, ← hA i]
    simp [tangentCovector, pairingCovector, polynomialCoordinate_zero, hVc]
  · subst α
    rw [show Finsupp.single j 1 = (0 : MultiIndex n) + Finsupp.single j 1 by rw [zero_add],
      ← polynomialCoordinate_pderiv]
    simp only [map_sub, coordinate_sub, sub_eq_zero, pairingCovector, map_sum, pderiv_mul, hV₁]
    have hb := congrFun (hB j) i
    simp only [tangentCovector, target] at hb
    simp only [polynomialCoordinate_zero] at hb
    simp only [polynomialCoordinate_zero, map_sum, map_add, map_mul, constantCoeff_C,
      Finset.sum_add_distrib, hVc]
    linarith

/-- The Hessian constraint depends on the value of the pairing field only.
Choose this value in the tangent span to obtain the covariant Hessian. -/
theorem principalSymbol_metric_hessian_at_base {q : ℕ}
    (P : MvPolynomial (MetricVariable n K) ℝ) (hP : aeval (metricJetFamily q K) P = 0)
    (f g : Fin q → SourcePolynomial n) (b : Fin q)
    (hm : tensorJet (K := K) (polynomialMetricEntries g) =
      tensorJet (polynomialMetricEntries f))
    (hspan : Function.Surjective (tangentCovector f)) (A : Fin q → ℝ)
    (hA : ∀ i, tangentCovector f A i = polynomialCoordinate (pderiv i (g b)) 0)
    (ξ : Fin n → ℝ) :
    principalSymbol (linearization P (tensorJet (polynomialMetricEntries f))) ξ
      (fun p => polynomialCoordinate (correctedHessian f (fun a => C (A a)) (g b) p) 0) = 0 := by
  obtain ⟨V, hV, hdu⟩ := exists_affine_pairing_field f (g b) A hspan hA
  have hVc (a : Fin q) : constantCoeff (V a) = A a := by
    rw [← polynomialCoordinate_zero, hV]
  have hval : (fun p => polynomialCoordinate (correctedHessian f V (g b) p) 0) =
      (fun p => polynomialCoordinate (correctedHessian f (fun a => C (A a)) (g b) p) 0) := by
    funext p
    refine Sym2.inductionOn p (fun i j => ?_)
    simp [correctedHessian, pairedSecondDerivatives, polynomialCoordinate_zero, hVc]
  rw [← hval]
  exact principalSymbol_metric_hessian P hP f g V b hm hdu ξ

/-- Express an ambient tangent vector in the source coordinate frame. -/
def tangentFrame {q : ℕ} (f : Fin q → SourcePolynomial n) (weights : Fin n → ℝ) : Fin q → ℝ :=
  fun a => ∑ i, weights i * polynomialCoordinate (pderiv i (f a)) 0

/-- The Gram pairing on the tangent frame is surjective when the ambient pairing
is surjective. In particular a compatible `A` can be chosen tangent. -/
theorem tangentCovector_tangentFrame_surjective {q : ℕ} (f : Fin q → SourcePolynomial n)
    (hspan : Function.Surjective (tangentCovector f)) :
    Function.Surjective (fun weights => tangentCovector f (tangentFrame f weights)) := by
  classical
  let G : (Fin n → ℝ) →ₗ[ℝ] (Fin n → ℝ) :=
    { toFun := fun weights => tangentCovector f (tangentFrame f weights)
      map_add' := by
        intro x y
        funext i
        simp [tangentCovector, tangentFrame, add_mul, Finset.sum_add_distrib]
      map_smul' := by
        intro c x
        funext i
        simp only [tangentCovector, tangentFrame, Pi.smul_apply, smul_eq_mul]
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro a _
        simp only [mul_assoc, ← Finset.mul_sum, RingHom.id_apply] }
  change Function.Surjective G
  apply LinearMap.injective_iff_surjective.mp
  rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff]
  intro weights hweights
  have hg : tangentCovector f (tangentFrame f weights) = 0 := hweights
  have hp (A : Fin q → ℝ) :
      ∑ i, weights i * tangentCovector f A i = ∑ a, tangentFrame f weights a * A a := by
    simp only [tangentCovector, tangentFrame, Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro a _
    apply Finset.sum_congr rfl
    intro i _
    ring
  have hs : (∑ a, tangentFrame f weights a * tangentFrame f weights a) = 0 := by
    rw [← hp, hg]
    simp
  have hzero (a : Fin q) : tangentFrame f weights a = 0 := by
    have ha : tangentFrame f weights a * tangentFrame f weights a = 0 :=
      (Finset.sum_eq_zero_iff_of_nonneg (fun a _ => mul_self_nonneg _)).mp hs a
        (Finset.mem_univ a)
    exact (mul_eq_zero.mp ha).elim id id
  funext i
  obtain ⟨A, hA⟩ := hspan (Pi.single i 1)
  simpa [hA, hzero, Pi.single_apply, mul_ite] using hp A

/-- Every component of a map with the same metric has an annihilated Hessian
after correcting its second derivatives with a tangent ambient vector. -/
theorem exists_tangent_hessian_symbol {q : ℕ} (P : MvPolynomial (MetricVariable n K) ℝ)
    (hP : aeval (metricJetFamily q K) P = 0)
    (f g : Fin q → SourcePolynomial n) (b : Fin q)
    (hm : tensorJet (K := K) (polynomialMetricEntries g) =
      tensorJet (polynomialMetricEntries f))
    (hspan : Function.Surjective (tangentCovector f)) :
    ∃ weights : Fin n → ℝ,
      (∀ i, tangentCovector f (tangentFrame f weights) i =
        polynomialCoordinate (pderiv i (g b)) 0) ∧
      ∀ ξ, principalSymbol (linearization P (tensorJet (polynomialMetricEntries f))) ξ
        (fun p => polynomialCoordinate
          (correctedHessian f (fun a => C (tangentFrame f weights a)) (g b) p) 0) = 0 := by
  obtain ⟨weights, hweights⟩ := tangentCovector_tangentFrame_surjective f hspan
    (fun i => polynomialCoordinate (pderiv i (g b)) 0)
  refine ⟨weights, congrFun hweights, ?_⟩
  exact principalSymbol_metric_hessian_at_base P hP f g b hm hspan _ (congrFun hweights)

/-- Symbol polynomial for one metric component. Each power records an exact-order
coordinate of the linearization, with no multiplicity for a symmetric pair. -/
def symbolPolynomial (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricJetEntries n K) (p : Sym2 (Fin n)) : SourcePolynomial n :=
  ∑ α : JetIndex n K, if order α.val = K then
    monomial α.val (eval m (pderiv (p, α) P)) else 0

theorem coeff_symbolPolynomial (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricJetEntries n K) (p : Sym2 (Fin n)) (α : JetIndex n K) (hα : order α.val = K) :
    (symbolPolynomial P m p).coeff α.val = eval m (pderiv (p, α) P) := by
  classical
  let c : JetIndex n K → SourcePolynomial n := fun β => if order β.val = K then
    monomial β.val (eval m (pderiv (p, β) P)) else 0
  change (∑ β, c β).coeff α.val = _
  calc
    _ = ∑ β, (c β).coeff α.val := MvPolynomial.coeff_sum Finset.univ c α.val
    _ = _ := by
      rw [Finset.sum_eq_single α]
      · simp [c, hα]
      · intro β _ hβα
        by_cases hβ : order β.val = K
        · simp [c, hβ, coeff_monomial, show β.val ≠ α.val from fun h => hβα (Subtype.ext h)]
        · simp [c, hβ]
      · simp

theorem eval_symbolPolynomial (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricJetEntries n K) (p : Sym2 (Fin n)) (ξ : Fin n → ℝ) :
    eval ξ (symbolPolynomial P m p) =
      principalSymbol (linearization P m) ξ (Pi.single p 1) := by
  classical
  simp only [symbolPolynomial, map_sum, principalSymbol, linearization, LinearMap.coe_mk,
    AddHom.coe_mk, Fintype.sum_prod_type]
  rw [Finset.sum_eq_single p]
  · apply Finset.sum_congr rfl
    intro α _
    by_cases h : order α.val = K
    · simp [h, symbolJet, covectorPower, eval_monomial,
        Finsupp.prod_fintype, mul_comm]
    · simp [h, symbolJet]
  · intro r _ hr
    apply Finset.sum_eq_zero
    intro α _
    simp [symbolJet, Pi.single_eq_of_ne hr]
  · simp

/-- A nonzero pullback of a highest-order partial yields a jet where the
corresponding principal symbol is nonzero as a polynomial in the covector. -/
theorem exists_nonzero_metric_symbol {q : ℕ}
    (P : MvPolynomial (MetricVariable n K) ℝ) (z : MetricVariable n K)
    (hz : order z.2.val = K) (hP : aeval (metricJetFamily q K) (pderiv z P) ≠ 0) :
    ∃ u : OrdinaryJet n q (K+1), ∃ ξ : Fin n → ℝ,
      let m : MetricJetEntries n K :=
        fun r => eval (Function.uncurry u) (metricJetFamily q K r)
      principalSymbol (linearization P m) ξ (Pi.single z.1 1) ≠ 0 := by
  classical
  have h₁ : ∃ v : JetVariable n q (K+1) → ℝ,
      eval v (aeval (metricJetFamily q K) (pderiv z P)) ≠ 0 := by
    by_contra! h
    exact hP (MvPolynomial.funext fun v => by simpa using h v)
  obtain ⟨v, hv⟩ := h₁
  let u : OrdinaryJet n q (K+1) := fun a α => v (a, α)
  let m : MetricJetEntries n K := fun r => eval (Function.uncurry u) (metricJetFamily q K r)
  have hm : eval m (pderiv z P) ≠ 0 := by
    have huv : Function.uncurry u = v := by funext ⟨a, α⟩; rfl
    simpa only [m, huv, ← aeval_eq_eval, ← comp_aeval_apply] using hv
  have hpoly : symbolPolynomial P m z.1 ≠ 0 := by
    intro h
    apply hm
    rw [← coeff_symbolPolynomial P m z.1 z.2 hz, h]
    exact map_zero (MvPolynomial.coeffAddMonoidHom (R := ℝ) z.2.val)
  have h₂ : ∃ ξ : Fin n → ℝ, eval ξ (symbolPolynomial P m z.1) ≠ 0 := by
    by_contra! h
    exact hpoly (MvPolynomial.funext fun ξ => by simpa using h ξ)
  obtain ⟨ξ, hξ⟩ := h₂
  refine ⟨u, ξ, ?_⟩
  change principalSymbol (linearization P m) ξ (Pi.single z.1 1) ≠ 0
  rwa [← eval_symbolPolynomial]

end
end GenericRigidity.Local.MetricSymbol

