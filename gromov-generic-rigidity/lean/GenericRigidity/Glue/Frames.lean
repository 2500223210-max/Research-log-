module

public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.Analysis.Calculus.MeanValue
public import Mathlib.LinearAlgebra.Span.Basic

/-!
# Extending local motions across a dense good set

These lemmas isolate the uniqueness of the coefficient on a spanning derivative
frame and the analytic continuation of a supplied C¹ coefficient field in a
Euclidean chart. The local affine formulas are hypotheses of the continuation
lemma.
-/

public section

open Set Filter
open scoped Topology

namespace GenericRigidity.Glue

/-- Two linear maps that agree on a spanning derivative frame coincide. -/
theorem linearMap_eq_of_agreeOn_spanning_frame
    {ι E F : Type*} [AddCommMonoid E] [Module ℝ E]
    [AddCommMonoid F] [Module ℝ F] {frame : ι → E}
    (hspan : Submodule.span ℝ (Set.range frame) = ⊤)
    {A B : E →ₗ[ℝ] F} (hagree : ∀ i, A (frame i) = B (frame i)) : A = B := by
  ext v
  have hv : v ∈ Submodule.span ℝ (Set.range frame) := by
    rw [hspan]
    exact Submodule.mem_top
  induction hv using Submodule.span_induction with
  | mem w hw =>
    obtain ⟨i, rfl⟩ := hw
    exact hagree i
  | zero => simp
  | add x y _ _ hx hy => simp only [map_add, hx, hy]
  | smul a x _ hx => simp only [map_smul, hx]

/-- Continuous coefficient fields with a Hausdorff target agree if they agree on a dense set. -/
theorem eq_of_eqOn_dense
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
    {s : Set X} (hs : Dense s) {A B : X → Y}
    (hA : Continuous A) (hB : Continuous B) (h : Set.EqOn A B s) : A = B := by
  have hsub : s ⊆ {x | A x = B x} := h
  have hclosure := closure_minimal hsub (isClosed_eq hA hB)
  rw [hs.closure_eq] at hclosure
  exact funext fun x => hclosure (Set.mem_univ x)

section Chart

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A C¹ field with vanishing derivative on a dense set is constant on a Euclidean chart
modeled by the whole normed space. -/
theorem constant_of_fderiv_eq_zero_on_dense
    {A : E → F} {good : Set E} (hdense : Dense good)
    (hA : ContDiff ℝ 1 A) (hzero : ∀ x ∈ good, fderiv ℝ A x = 0)
    (x y : E) : A x = A y := by
  have hderiv : fderiv ℝ A = fun _ => 0 :=
    eq_of_eqOn_dense hdense (hA.continuous_fderiv one_ne_zero) continuous_const hzero
  exact is_const_of_fderiv_eq_zero hA.differentiable_one
    (fun z => congrFun hderiv z) x y

/-- A C¹ field on a connected open chart is constant if its derivative vanishes on a
relatively dense subset. -/
theorem constantOn_of_fderiv_eq_zero_on_dense
    {A : E → F} {chart good : Set E} (hopen : IsOpen chart)
    (hconnected : IsPreconnected chart) (hgood : good ⊆ chart)
    (hdense : chart ⊆ closure good) (hA : ContDiffOn ℝ 1 A chart)
    (hzero : Set.EqOn (fderiv ℝ A) 0 good)
    {x y : E} (hx : x ∈ chart) (hy : y ∈ chart) : A x = A y := by
  have hderiv := hzero.of_subset_closure
    (hA.continuousOn_fderiv_of_isOpen hopen le_rfl) continuousOn_const hgood hdense
  exact hopen.is_const_of_fderiv_eq_zero hconnected (hA.differentiableOn one_ne_zero)
    hderiv hx hy

/-- A C¹ coefficient field that represents locally constant affine coefficients on a dense
set gives a single affine representation. A property of the local linear coefficients, such
as orthogonality, passes to the resulting constant coefficient. -/
theorem exists_affineOn_of_dense_local_affine
    {f g : E → F} {coefficient : E → (F →L[ℝ] F)} {chart good : Set E}
    (hopen : IsOpen chart) (hconnected : IsPreconnected chart)
    (hgood : good ⊆ chart) (hdense : chart ⊆ closure good)
    (hf : ContDiffOn ℝ 1 f chart) (hg : ContDiffOn ℝ 1 g chart)
    (hcoefficient : ContDiffOn ℝ 1 coefficient chart)
    (P : (F →L[ℝ] F) → Prop) {x₀ : E} (hx₀ : x₀ ∈ good)
    (hlocal : ∀ x ∈ good, P (coefficient x) ∧ ∃ b : F,
      (coefficient =ᶠ[𝓝 x] fun _ => coefficient x) ∧
      (g =ᶠ[𝓝 x] fun y => coefficient x (f y) + b)) :
    ∃ A : F →L[ℝ] F, ∃ b : F, P A ∧ Set.EqOn g (fun x => A (f x) + b) chart := by
  have hqzero : Set.EqOn (fderiv ℝ coefficient) 0 good := by
    intro x hx
    obtain ⟨_, _, hq, _⟩ := hlocal x hx
    simpa using hq.fderiv_eq (𝕜 := ℝ)
  let A := coefficient x₀
  have hconstant (x : E) (hx : x ∈ chart) : coefficient x = A :=
    constantOn_of_fderiv_eq_zero_on_dense hopen hconnected hgood hdense
      hcoefficient hqzero hx (hgood hx₀)
  let residual : E → F := fun x => g x - A (f x)
  have hr : ContDiffOn ℝ 1 residual chart :=
    hg.sub (A.contDiff.contDiffOn.comp hf (fun _ _ => Set.mem_univ _))
  have hrzero : Set.EqOn (fderiv ℝ residual) 0 good := by
    intro x hx
    obtain ⟨_, b, _, hlocalAffine⟩ := hlocal x hx
    have hresidual : residual =ᶠ[𝓝 x] fun _ => b := by
      filter_upwards [hlocalAffine] with y hy
      change g y - A (f y) = b
      change g y = coefficient x (f y) + b at hy
      rw [hy, hconstant x (hgood hx), add_sub_cancel_left]
    simpa using hresidual.fderiv_eq (𝕜 := ℝ)
  refine ⟨A, residual x₀, (hlocal x₀ hx₀).1, fun x hx => ?_⟩
  have hrconstant := constantOn_of_fderiv_eq_zero_on_dense hopen hconnected hgood hdense
    hr hrzero hx (hgood hx₀)
  change g x - A (f x) = residual x₀ at hrconstant
  change g x = A (f x) + residual x₀
  rw [← hrconstant, add_comm (A (f x)), sub_add_cancel]

end Chart
end GenericRigidity.Glue
