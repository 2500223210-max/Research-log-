import GenericRigidity.Algebra.PrimaryScalarGerm

open GenericRigidity.Jets.Ordinary GenericRigidity.Algebra
open scoped ContDiff

-- n=2, D=4, with the differential equations prolonged through D−2=2.
example {U : Set (GraphDomain 0)} (hU : IsOpen U) (hc : (fun _ => 1) ∈ U)
    (u : GraphDomain 0 → ℝ) (hu : ContDiffOn ℝ ∞ u U) :
    VanishesThrough 2 (fun _ => 1) (PrimaryScalarGerm.originalResidual (s := 4) (by decide) u) ↔
      VanishesThrough 2 (fun _ => 1) (ModelElimination.eliminatedSmooth u) :=
  PrimaryScalarGerm.vanishesThrough_originalResidual_iff (s := 4) (by decide) 2 hU hc u hu
