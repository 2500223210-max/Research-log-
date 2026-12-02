module

public import Mathlib.Data.Real.Basic
public import Mathlib.LinearAlgebra.Dimension.RankNullity
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-! A residual kernel of the expected dimension yields affine jet matching. -/

public section

open Set
open scoped BigOperators

namespace GenericRigidity.Local

variable {α ι W : Type*} [Fintype ι] [AddCommGroup W] [Module ℝ W]

/-- The constant and component jets are independent if derivative evaluations span
the target and separate the constant from the derivative terms. -/
theorem affineJetFamily_linearIndependent
    (one : α → ℝ) (f : ι → α → ℝ) {derivatives : Set α}
    (hone : ∀ a ∈ derivatives, one a = 0) (hvalue : ∃ a, one a ≠ 0)
    (hspan : Submodule.span ℝ ((fun a i => f i a) '' derivatives) = ⊤) :
    LinearIndependent ℝ (Sum.elim (fun _ : Unit => one) f) := by
  apply Fintype.linearIndependent_iff.mpr
  intro w hw
  have h (a : α) : w (.inl ()) * one a + ∑ i, w (.inr i) * f i a = 0 := by
    have ha := congrFun hw a
    simpa [Fintype.sum_sum_type, Finset.sum_apply] using ha
  have hzero (v : ι → ℝ) : ∑ i, w (.inr i) * v i = 0 := by
    have hv : v ∈ Submodule.span ℝ ((fun a i => f i a) '' derivatives) := by
      rw [hspan]
      exact Submodule.mem_top
    induction hv using Submodule.span_induction with
    | mem z hz =>
      obtain ⟨a, ha, rfl⟩ := hz
      simpa [hone a ha] using h a
    | zero => simp
    | add u v _ _ hu hv => simp [mul_add, Finset.sum_add_distrib, hu, hv]
    | smul c u _ hu =>
      simp only [Pi.smul_apply, smul_eq_mul]
      calc
        _ = ∑ i, c * (w (.inr i) * u i) := by
          apply Finset.sum_congr rfl
          intro i _
          exact mul_left_comm _ _ _
        _ = 0 := by rw [← Finset.mul_sum, hu, mul_zero]
  have hwf (i : ι) : w (.inr i) = 0 := by
    classical
    simpa [Pi.single_apply] using hzero (Pi.single i 1)
  intro i
  cases i with
  | inr i => exact hwf i
  | inl u =>
    cases u
    obtain ⟨a, ha⟩ := hvalue
    exact (mul_eq_zero.mp (by simpa [hwf] using h a)).resolve_right ha

/-- If the residual vanishes on an independent constant and component jet family
and the residual kernel has dimension at most the size of that family, a map whose
components satisfy the residual has one affine representation on all jet indices. -/
theorem exists_affineJetMatching_of_finrank_ker_le
    [FiniteDimensional ℝ (α → ℝ)]
    (L : (α → ℝ) →ₗ[ℝ] W) (one : α → ℝ) (f g : ι → α → ℝ)
    (hli : LinearIndependent ℝ (Sum.elim (fun _ : Unit => one) f))
    (hone : L one = 0) (hf : ∀ i, L (f i) = 0) (hg : ∀ i, L (g i) = 0)
    (hrank : Module.finrank ℝ L.ker ≤ 1 + Fintype.card ι) :
    ∃ (A : ι → ι → ℝ) (b : ι → ℝ), ∀ i a,
      g i a = b i * one a + ∑ j, A i j * f j a := by
  let family : Unit ⊕ ι → α → ℝ := Sum.elim (fun _ => one) f
  have hle : Submodule.span ℝ (Set.range family) ≤ L.ker := by
    apply Submodule.span_le.mpr
    rintro _ ⟨i, rfl⟩
    cases i with
    | inl u => exact hone
    | inr i => exact hf i
  have heq : Submodule.span ℝ (Set.range family) = L.ker := by
    apply Submodule.eq_of_le_of_finrank_le hle
    rw [finrank_span_eq_card hli, Fintype.card_sum, Fintype.card_unit]
    exact hrank
  have hsol (i : ι) : ∃ w : Unit ⊕ ι → ℝ,
      ∑ a, w a • family a = g i := by
    have hm : g i ∈ Submodule.span ℝ (Set.range family) := by
      rw [heq]
      exact hg i
    exact (Submodule.mem_span_range_iff_exists_fun ℝ).mp hm
  classical
  choose w hw using hsol
  refine ⟨fun i j => w i (.inr j), fun i => w i (.inl ()), ?_⟩
  intro i a
  have ha := congrFun (hw i) a
  simpa [family, Fintype.sum_sum_type, Finset.sum_apply] using ha.symm

end GenericRigidity.Local
