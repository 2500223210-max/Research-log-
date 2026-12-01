module

public import GenericRigidity.Algebra.PrimaryScalarGerm
public import GenericRigidity.Algebra.ModelCoefficientEquiv

/-! Original primary eliminated equations and unique finite-jet coefficients at the graph. -/
@[expose] public noncomputable section
namespace GenericRigidity.Algebra.PrimaryEliminatedKernel

open Jets.Ordinary PrimaryScalarGerm PrimaryModelKernel ModelCoefficientEquiv
open scoped ContDiff

variable {k s : ℕ}

theorem vanishes_iff_mem_kernel_on (hs : 2 ≤ s) {U : Set (GraphDomain k)} (hU : IsOpen U)
    (hc : (fun _ => 1) ∈ U) (u : GraphDomain k → ℝ) (hu : ContDiffOn ℝ ∞ u U) :
    VanishesThrough (k+2) (fun _ => 1) (originalResidual hs u) ↔
      scalarJet (k+4) (fun _ => 1) u ∈ LinearMap.ker (residual k (fun _ => 1)) :=
  (vanishesThrough_originalResidual_iff hs (k+2) hU hc u hu).trans
    (eliminated_vanishes_iff_on hU hc u hu)

theorem vanishes_iff_unique_coefficients_on (hs : 2 ≤ s) {U : Set (GraphDomain k)} (hU : IsOpen U)
    (hc : (fun _ => 1) ∈ U) (u : GraphDomain k → ℝ) (hu : ContDiffOn ℝ ∞ u U) :
    VanishesThrough (k+2) (fun _ => 1) (originalResidual hs u) ↔
      ∃! a : Coefficients k, synthesis k a = scalarJet (k+4) (fun _ => 1) u := by
  rw [vanishes_iff_mem_kernel_on hs hU hc u hu]
  constructor
  · intro h
    exact existsUnique_coefficients k ⟨_, h⟩
  · rintro ⟨a, ha, _⟩
    change scalarJet (k+4) (fun _ => 1) u ∈ Kernel k
    rw [← range_synthesis]
    exact ⟨a, ha⟩

end GenericRigidity.Algebra.PrimaryEliminatedKernel
