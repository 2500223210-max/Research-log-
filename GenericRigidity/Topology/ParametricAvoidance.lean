module

public import Mathlib.Topology.MetricSpace.HausdorffDimension

/-!
# Parameter avoidance through lower-dimensional images

This module supplies the parameter-selection step of the finite-dimensional
perturbation argument. The differentiable parameterizations and their dimension
bounds are explicit inputs. It does not provide a stratification of exceptional
jets or infer a codimension bound from an unproved genericity statement.
-/

public section

open Set Metric
open scoped Topology ENNReal

namespace GenericRigidity

/-- A countable collection of differentiable images of uniformly bounded
Hausdorff dimension has dense complement in a larger parameter space. -/
theorem dense_compl_iUnion_image_of_dimH_le
    {ι : Type*} [Countable ι] {A : Type*}
    [NormedAddCommGroup A] [NormedSpace ℝ A]
    {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)] [∀ i, NormedSpace ℝ (E i)]
    (s : ∀ i, Set (E i)) (φ : ∀ i, E i → A) (d : ℕ)
    (hφ : ∀ i, DifferentiableOn ℝ (φ i) (s i))
    (hs : ∀ i, dimH (s i) ≤ (d : ℝ≥0∞))
    (hd : d < Module.finrank ℝ A) :
    Dense (⋃ i, φ i '' s i)ᶜ := by
  apply dense_compl_of_dimH_lt_finrank
  calc
    dimH (⋃ i, φ i '' s i) = ⨆ i, dimH (φ i '' s i) := dimH_iUnion _
    _ ≤ (d : ℝ≥0∞) := iSup_le fun i => (hφ i).dimH_image_le.trans (hs i)
    _ < (Module.finrank ℝ A : ℝ≥0∞) := by exact_mod_cast hd

/-- Finite-dimensional source charts give a convenient sufficient bound for
the preceding parameter-selection theorem. The chart domains can be arbitrary
subsets; differentiability is required on those domains. -/
theorem dense_compl_iUnion_image_of_finrank_le
    {ι : Type*} [Countable ι] {A : Type*}
    [NormedAddCommGroup A] [NormedSpace ℝ A]
    {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)] [∀ i, NormedSpace ℝ (E i)]
    [∀ i, FiniteDimensional ℝ (E i)]
    (s : ∀ i, Set (E i)) (φ : ∀ i, E i → A) (d : ℕ)
    (hφ : ∀ i, DifferentiableOn ℝ (φ i) (s i))
    (hE : ∀ i, Module.finrank ℝ (E i) ≤ d)
    (hd : d < Module.finrank ℝ A) :
    Dense (⋃ i, φ i '' s i)ᶜ := by
  apply dense_compl_iUnion_image_of_dimH_le s φ d hφ ?_ hd
  intro i
  calc
    dimH (s i) ≤ dimH (univ : Set (E i)) := dimH_mono (subset_univ _)
    _ = (Module.finrank ℝ (E i) : ℝ≥0∞) := Real.dimH_univ_eq_finrank (E i)
    _ ≤ (d : ℝ≥0∞) := by exact_mod_cast hE i

/-- If every bad parameter is covered by the above differentiable images,
parameters whose entire indicated source set avoids the bad locus are dense.
The incidence-cover hypothesis is the geometric input still to be established
for each exceptional-jet stratum. -/
theorem dense_parameters_avoiding_of_image_cover
    {ι : Type*} [Countable ι] {A : Type*}
    [NormedAddCommGroup A] [NormedSpace ℝ A]
    {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)] [∀ i, NormedSpace ℝ (E i)]
    (s : ∀ i, Set (E i)) (φ : ∀ i, E i → A) (d : ℕ)
    (hφ : ∀ i, DifferentiableOn ℝ (φ i) (s i))
    (hs : ∀ i, dimH (s i) ≤ (d : ℝ≥0∞))
    (hd : d < Module.finrank ℝ A)
    {X J : Type*} (K : Set X) (j : A → X → J) (bad : Set J)
    (hcover : {a | ∃ x ∈ K, j a x ∈ bad} ⊆ ⋃ i, φ i '' s i) :
    Dense {a | ∀ x ∈ K, j a x ∉ bad} := by
  apply (dense_compl_iUnion_image_of_dimH_le s φ d hφ hs hd).mono
  intro a ha x hx hbad
  exact ha (hcover ⟨x, hx, hbad⟩)

/-- A continuous parameter family admits good parameters inside every open
neighborhood of one of its members whenever the good parameter set is dense. -/
theorem exists_good_parameter_in_open
    {A T : Type*} [TopologicalSpace A] [TopologicalSpace T]
    {good : Set A} (hgood : Dense good) (Ψ : A → T) (hΨ : Continuous Ψ)
    {U : Set T} (hU : IsOpen U) {a₀ : A} (ha₀ : Ψ a₀ ∈ U) :
    ∃ a ∈ good, Ψ a ∈ U := by
  exact hgood.exists_mem_open (hU.preimage hΨ) ⟨a₀, ha₀⟩

end GenericRigidity
