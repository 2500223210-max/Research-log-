module

public import Mathlib.Geometry.Manifold.PartitionOfUnity
public import Mathlib.Topology.MetricSpace.HausdorffDimension
public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.Geometry.Manifold.ContMDiffMFDeriv
public import Mathlib.Topology.Compactness.Paracompact

public section

open Set Filter
open scoped Manifold Topology ContDiff

namespace GenericRigidity

/-- A direct specialization of mathlib's smooth Urysohn lemma.
This is the unbundled cutoff interface also used in SphereEversion. -/
theorem exists_smooth_cutoff {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] {s t : Set E} (hs : IsClosed s) (hst : s ⊆ interior t) :
    ∃ f : E → ℝ, ContDiff ℝ ∞ f ∧ (∀ᶠ x in 𝓝ˢ s, f x = 1) ∧
      (∀ x ∉ t, f x = 0) ∧ ∀ x, f x ∈ Icc (0 : ℝ) 1 := by
  obtain ⟨f, h1, h0, hr⟩ :=
    exists_contMDiffMap_one_nhds_of_subset_interior 𝓘(ℝ, E) hs hst
  exact ⟨f, f.contMDiff.contDiff, h1, h0, hr⟩

/-- The lower-dimensional image result needed for finite-parameter avoidance.
No general Sard theorem is assumed. -/
theorem dense_compl_low_dim_range {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    {f : E → F} (hf : Differentiable ℝ f)
    (hdim : Module.finrank ℝ E < Module.finrank ℝ F) :
    Dense (Set.range f)ᶜ :=
  hf.dense_compl_range_of_finrank_lt_finrank hdim

-- Check interfaces rather than relying on search results or old names.
#check iteratedFDeriv_two_apply
#check Filter.EventuallyEq.iteratedFDerivWithin_eq
#check ContinuousLinearMap.iteratedFDeriv_comp_left
#check HasCompactSupport.exists_bound_iteratedFDeriv
#check ContMDiffAt.mfderiv_const
#check SmoothBumpCovering.exists_isSubordinate
#check refinement_of_locallyCompact_sigmaCompact_of_nhds_basis
#check LocallyFinite.countable_univ
#check DifferentiableOn.dense_compl_image_of_dimH_lt_finrank

end GenericRigidity
