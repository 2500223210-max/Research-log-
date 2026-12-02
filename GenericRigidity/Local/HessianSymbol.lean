module

public import Mathlib.Algebra.MvPolynomial.Funext
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Ring

public section

open scoped BigOperators
open MvPolynomial

namespace GenericRigidity

variable {ι K : Type*} [Fintype ι] [DecidableEq ι] [Field K] [Infinite K]

omit [Fintype ι] [DecidableEq ι] in
/-- A polynomial vanishing on a nonempty principal Zariski open set is zero. -/
theorem eq_zero_of_eval_eq_zero_on_basicOpen {P Q : MvPolynomial ι K} (hQ : Q ≠ 0)
    (h : ∀ x : ι → K, eval x Q ≠ 0 → eval x P = 0) : P = 0 := by
  have hmul : Q * P = 0 := by
    apply MvPolynomial.funext
    intro x
    by_cases hx : eval x Q = 0
    · simp [hx]
    · simp [h x hx]
  exact (mul_eq_zero.mp hmul).resolve_left hQ

private noncomputable def clearedLaurent (w : ι → ι → K) (d : ι → K) (c : K) :
    MvPolynomial ι K :=
  C c * (∏ i : ι, X i) -
    ∑ i : ι, C (d i) * (∑ j ∈ Finset.univ.erase i, C (w i j) * X j) *
      ∏ j ∈ Finset.univ.erase i, X j

omit [Infinite K] in
private theorem eval_clearedLaurent_eq_zero (w : ι → ι → K) (d : ι → K) (c : K)
    (x : ι → K) (hx : ∀ i, x i ≠ 0)
    (h : c = ∑ i : ι, d i * (∑ j ∈ Finset.univ.erase i, w i j * x j) / x i) :
    eval x (clearedLaurent w d c) = 0 := by
  simp only [clearedLaurent, map_sub, map_mul, map_prod, map_sum, eval_C, eval_X]
  apply sub_eq_zero.mpr
  rw [h, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  rw [← Finset.mul_prod_erase Finset.univ x (Finset.mem_univ i)]
  field_simp [hx i]

omit [Infinite K] in
private theorem row_eq_zero_of_clearedLaurent_eq_zero (w : ι → ι → K) (d : ι → K)
    (c : K) (h : clearedLaurent w d c = 0) (i : ι) (x : ι → K)
    (hi : x i = 0) (hx : ∀ j, j ≠ i → x j ≠ 0) :
    d i * (∑ j ∈ Finset.univ.erase i, w i j * x j) = 0 := by
  have hval := congrArg (eval x) h
  simp only [clearedLaurent, map_sub, map_mul, map_prod, map_sum, eval_C, eval_X,
    map_zero] at hval
  have hprod : ∏ j : ι, x j = 0 :=
    Finset.prod_eq_zero (Finset.mem_univ i) hi
  rw [hprod, mul_zero, zero_sub, neg_eq_zero] at hval
  rw [Finset.sum_eq_single i] at hval
  · exact (mul_eq_zero.mp hval).resolve_right
      (Finset.prod_ne_zero_iff.mpr fun j hj => hx j (Finset.ne_of_mem_erase hj))
  · intro j _ hji
    rw [Finset.prod_eq_zero (Finset.mem_erase.mpr ⟨Ne.symm hji, Finset.mem_univ i⟩) hi,
      mul_zero]
  · simp

/-- Distinct ratios in the weighted Hessian constraint have independent coefficients.
It is enough to know the constraint on the nonzero-coordinate part of one nonempty
principal Zariski open set. -/
theorem laurent_ratio_coefficients_eq_zero (w : ι → ι → K) (d : ι → K) (c : K)
    {P : MvPolynomial ι K} (hP : P ≠ 0)
    (h : ∀ x : ι → K, eval x P ≠ 0 → (∀ i, x i ≠ 0) →
      c = ∑ i : ι, d i * (∑ j ∈ Finset.univ.erase i, w i j * x j) / x i) :
    ∀ i j : ι, j ≠ i → d i * w i j = 0 := by
  classical
  have hprod : (∏ i : ι, X (R := K) i) ≠ 0 :=
    Finset.prod_ne_zero_iff.mpr fun i _ => X_ne_zero i
  have hzero : clearedLaurent w d c = 0 := by
    apply eq_zero_of_eval_eq_zero_on_basicOpen (mul_ne_zero hP hprod)
    intro x hx
    simp only [map_mul, map_prod, eval_X, mul_ne_zero_iff, Finset.prod_ne_zero_iff] at hx
    have hx₀ : ∀ i, x i ≠ 0 := fun i => hx.2 i (Finset.mem_univ i)
    exact eval_clearedLaurent_eq_zero w d c x hx₀ (h x hx.1 hx₀)
  intro i j hji
  obtain ⟨a, ha⟩ := Infinite.exists_notMem_finset ({0, 1} : Finset K)
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at ha
  let x : ι → K := fun k => if k = i then 0 else 1
  let y : ι → K := Function.update x j a
  have hx₀ : x i = 0 := if_pos rfl
  have hx₁ : ∀ k, k ≠ i → x k = 1 := fun k hk => if_neg hk
  have hy₀ : y i = 0 := by simp [y, Ne.symm hji, hx₀]
  have hyj : y j = a := Function.update_self j a x
  have hy₁ : ∀ k, k ≠ i → y k ≠ 0 := by
    intro k hki
    by_cases hkj : k = j
    · simpa [hkj, hyj] using ha.1
    · simp [y, Function.update_of_ne hkj, hx₁ k hki]
  have hsumx := row_eq_zero_of_clearedLaurent_eq_zero w d c hzero i x hx₀
    (fun k hk => by simp [hx₁ k hk])
  have hsumy := row_eq_zero_of_clearedLaurent_eq_zero w d c hzero i y hy₀ hy₁
  have hdelta : (∑ k ∈ Finset.univ.erase i, w i k * y k) -
      (∑ k ∈ Finset.univ.erase i, w i k * x k) = w i j * (a - 1) := by
    rw [← Finset.sum_sub_distrib, Finset.sum_eq_single j]
    · rw [hyj, hx₁ j hji, mul_sub, mul_one]
    · intro k _ hkj
      simp [y, Function.update_of_ne hkj]
    · simp [hji]
  have he : (d i * w i j) * (a - 1) = 0 := by
    rw [mul_assoc, ← hdelta, mul_sub, hsumy, hsumx, sub_zero]
  exact (mul_eq_zero.mp he).resolve_right (sub_ne_zero.mpr ha.2)


/-- The ordered-pair convention doubles the weighted off-diagonal sum on symmetric forms. -/
@[expose] def weightedHessianEntries (w b : ι → ι → K) : K :=
  ∑ i : ι, ∑ j : ι, w i j * b i j

/-- Twice the symmetric product of two covectors. The range is unchanged by this
normalization when two is nonzero. -/
@[expose] def hessianCovectorProduct (x η : ι → K) (i j : ι) : K :=
  x i * η j + η i * x j

omit [Fintype ι] [DecidableEq ι] [Infinite K] in
theorem hessianCovectorProduct_diag (x η : ι → K) (i : ι) :
    hessianCovectorProduct x η i i = (2 * η i) * x i := by
  unfold hessianCovectorProduct
  ring

omit [DecidableEq ι] [Infinite K] in
theorem weightedHessianEntries_covectorProduct (w : ι → ι → K)
    (hw : ∀ i j, w i j = w j i) (x η : ι → K) :
    weightedHessianEntries w (hessianCovectorProduct x η) =
      ∑ i : ι, (2 * η i) * ∑ j : ι, w i j * x j := by
  have hflip : (∑ i : ι, ∑ j : ι, w i j * (x i * η j)) =
      ∑ i : ι, ∑ j : ι, w i j * (η i * x j) := by
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by
      rw [hw j i, mul_comm (x j) (η i)]
  have hrow : ∀ i, (∑ j : ι, w i j * (η i * x j)) = η i * ∑ j : ι, w i j * x j := by
    intro i
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => by ring
  simp only [weightedHessianEntries, hessianCovectorProduct, mul_add, Finset.sum_add_distrib]
  rw [hflip, ← two_mul]
  simp only [hrow, Finset.mul_sum, mul_assoc]

omit [Infinite K] in
private theorem weighted_hessian_identity_of_decomposition (w : ι → ι → K)
    (hw : ∀ i j, w i j = w j i) (hwdiag : ∀ i, w i i = 0)
    (b : ι → ι → K) (x : ι → K) (hx : ∀ i, x i ≠ 0)
    (h : ∃ a : ι → ι → K, ∃ η : ι → K,
      (∀ i, a i i = 0) ∧ weightedHessianEntries w a = 0 ∧
      b = a + hessianCovectorProduct x η) :
    weightedHessianEntries w b =
      ∑ i : ι, b i i * (∑ j ∈ Finset.univ.erase i, w i j * x j) / x i := by
  obtain ⟨a, η, hadiag, haweight, hb⟩ := h
  have hdiag (i : ι) : b i i = (2 * η i) * x i := by
    conv_lhs => rw [hb]
    change a i i + hessianCovectorProduct x η i i = _
    rw [hadiag, zero_add, hessianCovectorProduct_diag]
  have hsplit : weightedHessianEntries w b =
      weightedHessianEntries w a + weightedHessianEntries w (hessianCovectorProduct x η) := by
    rw [hb]
    simp only [weightedHessianEntries, Pi.add_apply, mul_add, Finset.sum_add_distrib]
  rw [hsplit, haweight, zero_add, weightedHessianEntries_covectorProduct w hw]
  apply Finset.sum_congr rfl
  intro i _
  rw [← Finset.sum_erase_add _ _ (Finset.mem_univ i), hwdiag, zero_mul, add_zero, hdiag]
  field_simp [hx i]

omit [Infinite K] in
/-- At a covector with no zero coordinate the fixed model pencil is cut out by one
linear equation. The diagonal entries determine the covector coefficient uniquely. -/
theorem weighted_hessian_decomposition_iff [NeZero (2 : K)] (w : ι → ι → K)
    (hw : ∀ i j, w i j = w j i) (hwdiag : ∀ i, w i i = 0)
    (b : ι → ι → K) (x : ι → K) (hx : ∀ i, x i ≠ 0) :
    (∃ a : ι → ι → K, ∃ η : ι → K,
      (∀ i, a i i = 0) ∧ weightedHessianEntries w a = 0 ∧
      b = a + hessianCovectorProduct x η) ↔
    weightedHessianEntries w b =
      ∑ i : ι, b i i * (∑ j ∈ Finset.univ.erase i, w i j * x j) / x i := by
  constructor
  · exact weighted_hessian_identity_of_decomposition w hw hwdiag b x hx
  · intro h
    let η : ι → K := fun i => b i i / x i / 2
    let B := hessianCovectorProduct x η
    have htwo (i : ι) : 2 * η i = b i i / x i := by
      dsimp [η]
      field_simp [hx i, NeZero.ne (2 : K)]
    refine ⟨b - B, η, ?_, ?_, (sub_add_cancel b B).symm⟩
    · intro i
      change b i i - hessianCovectorProduct x η i i = 0
      rw [hessianCovectorProduct_diag, htwo, div_mul_cancel₀ _ (hx i), sub_self]
    · have hB : weightedHessianEntries w B = weightedHessianEntries w b := by
        rw [weightedHessianEntries_covectorProduct w hw, h]
        apply Finset.sum_congr rfl
        intro i _
        rw [← Finset.sum_erase_add _ _ (Finset.mem_univ i), hwdiag, zero_mul, add_zero, htwo]
        ring
      have hsplit : weightedHessianEntries w (b - B) =
          weightedHessianEntries w b - weightedHessianEntries w B := by
        simp only [weightedHessianEntries, Pi.sub_apply, mul_sub, Finset.sum_sub_distrib]
      rw [hsplit, hB, sub_self]
/-- The fixed weighted constraints are exactly the common constraints of the
covector spaces on any nonempty principal Zariski open set. -/
theorem weighted_hessian_recovery (w : ι → ι → K)
    (hw : ∀ i j, w i j = w j i) (hwdiag : ∀ i, w i i = 0)
    (hwneighbor : ∀ i, ∃ j, j ≠ i ∧ w i j ≠ 0)
    (b : ι → ι → K) {P : MvPolynomial ι K} (hP : P ≠ 0) :
    (∀ x : ι → K, eval x P ≠ 0 → (∀ i, x i ≠ 0) →
      ∃ h : ι → ι → K, ∃ η : ι → K,
        (∀ i, h i i = 0) ∧ weightedHessianEntries w h = 0 ∧
        b = h + hessianCovectorProduct x η) ↔
      (∀ i, b i i = 0) ∧ weightedHessianEntries w b = 0 := by
  constructor
  · intro h
    have hid (x : ι → K) (hPx : eval x P ≠ 0) (hx : ∀ i, x i ≠ 0) :=
      weighted_hessian_identity_of_decomposition w hw hwdiag b x hx (h x hPx hx)
    have hz := laurent_ratio_coefficients_eq_zero w (fun i => b i i)
      (weightedHessianEntries w b) hP hid
    have hdiag (i : ι) : b i i = 0 := by
      obtain ⟨j, hji, hwij⟩ := hwneighbor i
      exact (mul_eq_zero.mp (hz i j hji)).resolve_right hwij
    refine ⟨hdiag, ?_⟩
    have hprod : (∏ i : ι, X (R := K) i) ≠ 0 :=
      Finset.prod_ne_zero_iff.mpr fun i _ => X_ne_zero i
    have hgood : ∃ x : ι → K, eval x (P * ∏ i : ι, X i) ≠ 0 := by
      by_contra! hz
      exact mul_ne_zero hP hprod
        (MvPolynomial.funext fun x => by simpa only [map_zero] using hz x)
    obtain ⟨x, hx⟩ := hgood
    simp only [map_mul, map_prod, eval_X, mul_ne_zero_iff, Finset.prod_ne_zero_iff] at hx
    simpa only [hdiag, zero_mul, zero_div, Finset.sum_const_zero] using
      hid x hx.1 (fun i => hx.2 i (Finset.mem_univ i))
  · rintro ⟨hdiag, hw⟩ x _ _
    refine ⟨b, 0, hdiag, hw, ?_⟩
    funext i j
    simp [hessianCovectorProduct]


/-- The graph coordinates are the (x_i) on the left and (A,B) on the right.
The Boolean coordinate is false for (A) and true for (B). -/
abbrev HessianGraphCoord (k : ℕ) := Fin k ⊕ Bool

/-- The symmetric weights of the polynomial graph at the all-ones point. -/
@[expose] def hessianGraphWeight {k : ℕ} : HessianGraphCoord k → HessianGraphCoord k → K
  | .inl i, .inl j => if i = j then 0 else 2
  | .inl _, .inr false | .inr false, .inl _ => -1
  | .inl _, .inr true | .inr true, .inl _ => 0
  | .inr a, .inr b => if a = b then 0 else 1

omit [Fintype ι] [DecidableEq ι] [Infinite K] in
theorem hessianGraphWeight_symm {k : ℕ} (i j : HessianGraphCoord k) :
    (hessianGraphWeight i j : K) = hessianGraphWeight j i := by
  cases i with
  | inl i =>
    cases j with
    | inl j => simp [hessianGraphWeight, eq_comm]
    | inr j => cases j <;> rfl
  | inr i =>
    cases j with
    | inl j => cases i <;> rfl
    | inr j => cases i <;> cases j <;> rfl

omit [Fintype ι] [DecidableEq ι] [Infinite K] in
theorem hessianGraphWeight_diag {k : ℕ} (i : HessianGraphCoord k) :
    (hessianGraphWeight i i : K) = 0 := by
  cases i with
  | inl i => simp [hessianGraphWeight]
  | inr i => cases i <;> rfl

omit [Fintype ι] [DecidableEq ι] [Infinite K] in
theorem hessianGraphWeight_neighbor {k : ℕ} (i : HessianGraphCoord k) :
    ∃ j, j ≠ i ∧ (hessianGraphWeight i j : K) ≠ 0 := by
  cases i with
  | inl i => exact ⟨.inr false, by simp, neg_ne_zero.mpr one_ne_zero⟩
  | inr i =>
    cases i
    · exact ⟨.inr true, by simp, one_ne_zero⟩
    · exact ⟨.inr false, by simp, one_ne_zero⟩

omit [Fintype ι] [DecidableEq ι] in
/-- The weighted Hessian intersection for the polynomial graph, including dimension two. -/
theorem hessian_graph_recovery {k : ℕ} (b : HessianGraphCoord k → HessianGraphCoord k → K)
    {P : MvPolynomial (HessianGraphCoord k) K} (hP : P ≠ 0) :
    (∀ x : HessianGraphCoord k → K, eval x P ≠ 0 → (∀ i, x i ≠ 0) →
      ∃ a : HessianGraphCoord k → HessianGraphCoord k → K, ∃ η : HessianGraphCoord k → K,
        (∀ i, a i i = 0) ∧ weightedHessianEntries hessianGraphWeight a = 0 ∧
        b = a + hessianCovectorProduct x η) ↔
      (∀ i, b i i = 0) ∧ weightedHessianEntries hessianGraphWeight b = 0 :=
  weighted_hessian_recovery _ hessianGraphWeight_symm hessianGraphWeight_diag
    hessianGraphWeight_neighbor b hP


omit [Fintype ι] [DecidableEq ι] [Infinite K] in
/-- The diagonal forces a covector product in the model Hessian space to be zero. -/
theorem hessianCovectorProduct_eq_zero_of_diag [NeZero (2 : K)]
    (x η : ι → K) (hx : ∀ i, x i ≠ 0)
    (h : ∀ i, hessianCovectorProduct x η i i = 0) : η = 0 := by
  funext i
  have hi := h i
  rw [hessianCovectorProduct_diag, mul_eq_zero, mul_eq_zero] at hi
  exact (hi.resolve_right (hx i)).resolve_left (NeZero.ne (2 : K))

/-- Assemble the model Hessian from the coefficients of (Ax_ix_j), (Bx_i),
and (ABx_i). The first family is indexed by a symmetric zero-diagonal array,
with one coefficient for each unordered pair. -/
@[expose] def hessianGraphForm {k : ℕ} (p : Fin k → Fin k → K) (q r : Fin k → K) :
    HessianGraphCoord k → HessianGraphCoord k → K
  | .inl i, .inl j => p i j
  | .inl i, .inr false | .inr false, .inl i => (∑ j, p i j) + r i
  | .inl i, .inr true | .inr true, .inl i => q i + r i
  | .inr a, .inr b => if a = b then 0 else ∑ i, r i

omit [Fintype ι] [DecidableEq ι] [Infinite K] in
private theorem weightedHessianEntries_graph_formula {k : ℕ}
    (b : HessianGraphCoord k → HessianGraphCoord k → K)
    (hs : ∀ i j, b i j = b j i) (hd : ∀ i, b i i = 0) :
    weightedHessianEntries hessianGraphWeight b =
      2 * ((∑ i : Fin k, ∑ j : Fin k, b (.inl i) (.inl j)) -
        (∑ i : Fin k, b (.inr false) (.inl i)) + b (.inr false) (.inr true)) := by
  have hXX (i j : Fin k) :
      (if i = j then 0 else (2 : K)) * b (.inl i) (.inl j) =
        2 * b (.inl i) (.inl j) := by
    by_cases h : i = j
    · subst j
      simp [hd]
    · simp [h]
  simp only [weightedHessianEntries, Fintype.sum_sum_type, Fintype.sum_bool,
    hessianGraphWeight, hXX, if_true, zero_mul, one_mul, neg_mul, add_zero, zero_add,
    Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_neg_distrib, Finset.sum_const_zero]
  simp [hs (.inr true) (.inr false), fun i : Fin k => hs (.inl i) (.inr false)]
  ring

omit [Fintype ι] [DecidableEq ι] [Infinite K] in
/-- The graph's normal Hessian coefficients are determined in order by the
(x_i x_j), (A x_i), and (B x_i) entries. Their remaining mixed entry is
precisely the weighted constraint. -/
theorem hessianGraphForm_exists_iff [NeZero (2 : K)] {k : ℕ}
    (b : HessianGraphCoord k → HessianGraphCoord k → K)
    (hs : ∀ i j, b i j = b j i) (hd : ∀ i, b i i = 0) :
    (∃ (p : Fin k → Fin k → K) (q r : Fin k → K),
      (∀ i j, p i j = p j i) ∧ (∀ i, p i i = 0) ∧ hessianGraphForm p q r = b) ↔
      weightedHessianEntries hessianGraphWeight b = 0 := by
  rw [weightedHessianEntries_graph_formula b hs hd, mul_eq_zero,
    or_iff_right (NeZero.ne (2 : K))]
  constructor
  · rintro ⟨p, q, r, -, -, rfl⟩
    simp [hessianGraphForm, Finset.sum_add_distrib, sub_eq_add_neg]
  · intro h
    let p : Fin k → Fin k → K := fun i j => b (.inl i) (.inl j)
    let r : Fin k → K := fun i => b (.inr false) (.inl i) - ∑ j, p i j
    let q : Fin k → K := fun i => b (.inr true) (.inl i) - r i
    have hAB : (∑ i, r i) = b (.inr false) (.inr true) := by
      dsimp [r, p]
      rw [Finset.sum_sub_distrib]
      apply sub_eq_zero.mp
      convert congrArg Neg.neg h using 1 <;> ring
    refine ⟨p, q, r, fun i j => hs _ _, fun i => hd _, ?_⟩
    funext i j
    cases i with
    | inl i =>
      cases j with
      | inl j => rfl
      | inr j =>
        cases j
        · simp [hessianGraphForm, r, hs (.inr false) (.inl i)]
        · simp [hessianGraphForm, q, hs (.inr true) (.inl i)]
    | inr i =>
      cases j with
      | inl j =>
        cases i
        · simp [hessianGraphForm, r]
        · simp [hessianGraphForm, q]
      | inr j =>
        cases i <;> cases j <;>
          simp [hessianGraphForm, hAB, hd, hs (.inr false) (.inr true)]


omit [Fintype ι] [DecidableEq ι] [Infinite K] in
/-- The three families of vertical graph coefficients are independently recovered
from the (x_ix_j), (Ax_i), and (Bx_i) entries. -/
theorem hessianGraphForm_injective {k : ℕ}
    {p₁ p₂ : Fin k → Fin k → K} {q₁ q₂ r₁ r₂ : Fin k → K}
    (h : hessianGraphForm p₁ q₁ r₁ = hessianGraphForm p₂ q₂ r₂) :
    p₁ = p₂ ∧ q₁ = q₂ ∧ r₁ = r₂ := by
  have hp : p₁ = p₂ := by
    funext i j
    exact congrFun (congrFun h (.inl i)) (.inl j)
  subst p₂
  have hr : r₁ = r₂ := by
    funext i
    have hi := congrFun (congrFun h (.inr false)) (.inl i)
    exact add_left_cancel hi
  subst r₂
  refine ⟨rfl, ?_, rfl⟩
  funext i
  have hi := congrFun (congrFun h (.inr true)) (.inl i)
  exact add_right_cancel hi

omit [Fintype ι] [DecidableEq ι] [Infinite K] in
/-- A symmetric form supported in the (AB) entry makes the pencil equation
nonzero. Its diagonal is zero and its weighted sum is two. -/
theorem hessian_graph_pencil_nonzero [NeZero (2 : K)] (k : ℕ) :
    ∃ b : HessianGraphCoord k → HessianGraphCoord k → K,
      (∀ i j, b i j = b j i) ∧ (∀ i, b i i = 0) ∧
      weightedHessianEntries hessianGraphWeight b ≠ 0 := by
  let b : HessianGraphCoord k → HessianGraphCoord k → K :=
    fun i j => match i, j with
    | .inr a, .inr b => if a = b then 0 else 1
    | _, _ => 0
  have hs : ∀ i j, b i j = b j i := by
    intro i j
    cases i <;> cases j <;> simp [b, eq_comm]
  have hd : ∀ i, b i i = 0 := by
    intro i
    cases i <;> simp [b]
  refine ⟨b, hs, hd, ?_⟩
  rw [weightedHessianEntries_graph_formula b hs hd]
  simpa [b] using (NeZero.ne (2 : K))

end GenericRigidity


