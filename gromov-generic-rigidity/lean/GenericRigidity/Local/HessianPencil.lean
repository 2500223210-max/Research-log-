module

public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.MvPolynomial.Funext
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! # Intersecting the weighted Hessian pencils on a principal open set -/

public section

open Finset MvPolynomial

namespace GenericRigidity.LocalRigidity

variable {ι : Type*} [Fintype ι]

/-- The weighted sum uses ordered pairs. For symmetric forms with zero diagonal,
each unordered mixed term is counted twice. -/
@[expose] def weightedHessianSpace (w h : ι → ι → ℝ) : Prop :=
  (∀ i, h i i = 0) ∧ ∑ i, ∑ j, w i j * h i j = 0

/-- A decomposition into the model normal-Hessian space and a symmetric product. -/
@[expose] def hessianPencilMember (w b : ι → ι → ℝ) (ξ : ι → ℝ) : Prop :=
  ∃ (h : ι → ι → ℝ) (η : ι → ℝ), weightedHessianSpace w h ∧
    ∀ i j, b i j = h i j + (ξ i * η j + ξ j * η i) / 2

omit [Fintype ι] in
private theorem eval_zero_of_principal_open {p q : MvPolynomial ι ℝ} (hp : p ≠ 0)
    (h : ∀ ξ, eval ξ p ≠ 0 → eval ξ q = 0) : q = 0 := by
  let : Infinite ℝ := Infinite.of_injective (Nat.cast : ℕ → ℝ) Nat.cast_injective
  have hpq : p * q = 0 := by
    apply MvPolynomial.funext
    intro ξ
    by_cases he : eval ξ p = 0
    · simp [he]
    · simp [h ξ he]
  exact (mul_eq_zero.mp hpq).resolve_left hp

private theorem weighted_sum_eq (w b h : ι → ι → ℝ) (ξ η : ι → ℝ)
    (hs : ∀ i j, w i j = w j i) (hz : ∑ i, ∑ j, w i j * h i j = 0)
    (hb : ∀ i j, b i j = h i j + (ξ i * η j + ξ j * η i) / 2) :
    ∑ i, ∑ j, w i j * b i j = ∑ i, η i * ∑ j, w i j * ξ j := by
  have hswap : (∑ i, ∑ j, w i j * ξ i * η j) = ∑ i, ∑ j, w i j * ξ j * η i := by
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    rw [hs j i]
  have hid : 2 * (∑ i, ∑ j, w i j * b i j) =
      2 * (∑ i, ∑ j, w i j * h i j) + (∑ i, ∑ j, w i j * ξ i * η j) +
      (∑ i, ∑ j, w i j * ξ j * η i) := by
    simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    rw [hb i j]
    ring
  have hcollect : (∑ i, η i * ∑ j, w i j * ξ j) = ∑ i, ∑ j, w i j * ξ j * η i := by
    simp only [mul_comm (η _), Finset.sum_mul]
  linarith [hswap, hcollect]

private noncomputable def clearedPencil [DecidableEq ι] (w b : ι → ι → ℝ) : MvPolynomial ι ℝ :=
  C (∑ i, ∑ j, w i j * b i j) * (∏ i : ι, X i) -
    ∑ i, C (b i i) * (∑ j, C (w i j) * X j) * ∏ j ∈ univ.erase i, X j

private theorem eval_clearedPencil [DecidableEq ι] (w b : ι → ι → ℝ) (ξ : ι → ℝ) :
    eval ξ (clearedPencil w b) =
      (∑ i, ∑ j, w i j * b i j) * (∏ i, ξ i) -
        ∑ i, b i i * (∑ j, w i j * ξ j) * ∏ j ∈ univ.erase i, ξ j := by
  simp [clearedPencil]

private theorem clearedPencil_eq_zero [DecidableEq ι] (w b : ι → ι → ℝ)
    (hs : ∀ i j, w i j = w j i) (p : MvPolynomial ι ℝ) (hp : p ≠ 0)
    (hm : ∀ ξ, eval ξ p ≠ 0 → hessianPencilMember w b ξ) :
    clearedPencil w b = 0 := by
  apply eval_zero_of_principal_open hp
  intro ξ hξ
  obtain ⟨h, η, ⟨hd, hz⟩, hb⟩ := hm ξ hξ
  rw [eval_clearedPencil, sub_eq_zero, weighted_sum_eq w b h ξ η hs hz hb, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i _
  have hii : b i i = ξ i * η i := by rw [hb, hd]; ring
  rw [hii, ← Finset.mul_prod_erase univ ξ (mem_univ i)]
  ring

/-- The weighted model space is recovered by intersecting its pencils on any nonempty
principal Zariski open set. Every index must be incident to a nonzero mixed weight. -/
theorem weightedHessianSpace_of_pencil_on_principalOpen (w b : ι → ι → ℝ)
    (hs : ∀ i j, w i j = w j i) (hinc : ∀ i, ∃ j, j ≠ i ∧ w i j ≠ 0)
    (p : MvPolynomial ι ℝ) (hp : p ≠ 0)
    (hm : ∀ ξ, eval ξ p ≠ 0 → hessianPencilMember w b ξ) :
    weightedHessianSpace w b := by
  classical
  have hclear := clearedPencil_eq_zero w b hs p hp hm
  have heval (ξ : ι → ℝ) : (∑ i, ∑ j, w i j * b i j) * (∏ i, ξ i) =
      ∑ i, b i i * (∑ j, w i j * ξ j) * ∏ j ∈ univ.erase i, ξ j := by
    apply sub_eq_zero.mp
    rw [← eval_clearedPencil, hclear, map_zero]
  have hrow (i : ι) (hi : b i i ≠ 0) (ξ : ι → ℝ) (hξ : ξ i = 0)
      (hn : ∀ j, j ≠ i → ξ j ≠ 0) : ∑ j, w i j * ξ j = 0 := by
    have he := heval ξ
    rw [Finset.prod_eq_zero (mem_univ i) hξ, mul_zero, Finset.sum_eq_single i] at he
    · have hprod : ∏ j ∈ univ.erase i, ξ j ≠ 0 :=
        Finset.prod_ne_zero_iff.mpr fun j hj => hn j (mem_erase.mp hj).1
      exact (mul_eq_zero.mp ((mul_eq_zero.mp he.symm).resolve_right hprod)).resolve_left hi
    · intro k _ hki
      have hkeep : i ∈ (univ : Finset ι).erase k := mem_erase.mpr ⟨Ne.symm hki, mem_univ _⟩
      rw [Finset.prod_eq_zero hkeep hξ, mul_zero]
    · simp
  have hd (i : ι) : b i i = 0 := by
    by_contra hi
    obtain ⟨j, hji, hw⟩ := hinc i
    let ξ (t : ℝ) (k : ι) := if k = i then 0 else if k = j then t else 1
    have ht (t : ℝ) (ht : t ≠ 0) : ∑ k, w i k * ξ t k = 0 := by
      apply hrow i hi _ (by simp [ξ])
      intro k hk
      by_cases hkj : k = j <;> simp [ξ, hk, hkj, ht, hji]
    have hdiff : (∑ k, w i k * ξ 2 k) - (∑ k, w i k * ξ 1 k) = w i j := by
      rw [← Finset.sum_sub_distrib, Finset.sum_eq_single j]
      · simp [ξ, hji]
        ring
      · intro k _ hkj
        simp [ξ, hkj]
      · simp
    rw [ht 2 (by norm_num), ht 1 one_ne_zero, sub_zero] at hdiff
    exact hw hdiff.symm
  exact ⟨hd, by simpa [hd] using heval (fun _ => 1)⟩

/-- Intersecting over the chosen open set recovers precisely the weighted Hessian space. -/
theorem weightedHessianSpace_iff_pencil_on_principalOpen (w b : ι → ι → ℝ)
    (hs : ∀ i j, w i j = w j i) (hinc : ∀ i, ∃ j, j ≠ i ∧ w i j ≠ 0)
    (p : MvPolynomial ι ℝ) (hp : p ≠ 0) :
    weightedHessianSpace w b ↔ ∀ ξ, eval ξ p ≠ 0 → hessianPencilMember w b ξ := by
  refine ⟨fun hb ξ _ ↦ ⟨b, 0, hb, fun i j ↦ by simp⟩, ?_⟩
  exact weightedHessianSpace_of_pencil_on_principalOpen w b hs hinc p hp

/-- With two indices and the sole off-diagonal pair weighted one, the only symmetric
form in the intersection is zero. -/
theorem hessianPencil_two_eq_zero (b : Fin 2 → Fin 2 → ℝ) (hb : ∀ i j, b i j = b j i)
    (p : MvPolynomial (Fin 2) ℝ) (hp : p ≠ 0)
    (hm : ∀ ξ, eval ξ p ≠ 0 →
      hessianPencilMember (fun i j => if i = j then 0 else 1) b ξ) : b = 0 := by
  let w (i j : Fin 2) : ℝ := if i = j then 0 else 1
  have hs (i j : Fin 2) : w i j = w j i := by simp [w, eq_comm]
  have hinc (i : Fin 2) : ∃ j, j ≠ i ∧ w i j ≠ 0 := by
    fin_cases i
    · exact ⟨1, by decide, by norm_num [w]⟩
    · exact ⟨0, by decide, by norm_num [w]⟩
  obtain ⟨hd, hw⟩ := weightedHessianSpace_of_pencil_on_principalOpen w b hs hinc p hp hm
  have hmix : b 0 1 = 0 := by
    simp [w, Fin.sum_univ_two] at hw
    linarith [hb 0 1]
  funext i j
  fin_cases i <;> fin_cases j
  · exact hd 0
  · exact hmix
  · exact (hb 1 0).trans hmix
  · exact hd 1

end GenericRigidity.LocalRigidity
