module

public import GenericRigidity.Jets.Ordinary.SmoothMetric
public import GenericRigidity.Pullback
public import Mathlib.Analysis.InnerProductSpace.PiL2

/-! The ordinary finite metric jet computes the coordinate rows of the bundled
pullback tensor for a flat source and the actual Euclidean target. -/

@[expose] public noncomputable section

namespace GenericRigidity.Jets.Ordinary

open scoped Manifold ContDiff BigOperators

variable {n q s : ℕ}

local notation "E" => (Fin n → ℝ)
local notation "H" => EuclideanSpace ℝ (Fin q)
local notation "I" => 𝓘(ℝ, E)
local notation "J" => 𝓘(ℝ, H)

/-- Coordinate functions of a Euclidean-valued smooth map form a smooth map into
the finite product, by the continuous linear coordinate projections. -/
theorem contDiff_euclideanCoordinates (f : C^∞⟮I, E; J, H⟯) :
    ContDiff ℝ ∞ (fun (x : E) (a : Fin q) => f x a) := by
  apply contDiff_pi.mpr
  intro a
  exact (PiLp.proj (𝕜 := ℝ) 2 (fun _ : Fin q => ℝ) a).contDiff.comp f.contMDiff.contDiff

/-- The flat pullback tensor on two standard source directions is the coordinate
metric sum, using the Euclidean (L²) target inner product. -/
theorem pullbackMetric_flat_coordinate (f : C^∞⟮I, E; J, H⟯) (y : E) (i j : Fin n) :
    GenericRigidity.pullbackMetric f y (Pi.single i 1) (Pi.single j 1) =
      smoothMetricCoefficient (fun z a => f z a) i j y := by
  change inner ℝ (mvfderiv I f y (Pi.single i 1)) (mvfderiv I f y (Pi.single j 1)) = _
  erw [mvfderiv_eq_fderiv, PiLp.inner_apply,
    smoothMetricCoefficient_eq_fderiv (contDiff_euclideanCoordinates f)]
  apply Finset.sum_congr rfl
  intro a _
  let A := PiLp.proj (𝕜 := ℝ) 2 (fun _ : Fin q => ℝ) a
  have hf := f.contMDiff.contDiff.differentiable (by simp) y
  have he : fderiv ℝ (fun z => f z a) y = A.comp (fderiv ℝ f y) :=
    (A.hasFDerivAt.comp y hf.hasFDerivAt).fderiv
  rw [he]
  rw [Real.inner_apply]
  rfl

/-- The finite polynomial evaluated on the (s+1)-jet gives the actual order-α
derivative of a coordinate row of GenericRigidity.pullbackMetric. -/
theorem formalMetricJet_pullbackMetric_flat (f : C^∞⟮I, E; J, H⟯) (y : E)
    (α : MultiIndex n s) (i j : Fin n) :
    formalMetricJet (smoothJetAt (s+1) (fun z a => f z a) y) i j α =
      partialWord (directions α)
        (fun z => GenericRigidity.pullbackMetric f z (Pi.single i 1) (Pi.single j 1)) y := by
  rw [formalMetricJet_smoothJetAt (contDiff_euclideanCoordinates f)]
  exact congrArg (fun g => partialWord (directions α) g y)
    (funext fun z => (pullbackMetric_flat_coordinate f z i j).symm)

end GenericRigidity.Jets.Ordinary
