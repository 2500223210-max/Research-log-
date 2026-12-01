module

public import GenericRigidity.Jets.MetricCompatibility
public import GenericRigidity.Jets.PullbackCoordinates

/-! Primary metric jets recover the derivatives of the bundled flat pullback. -/

@[expose] public noncomputable section

namespace GenericRigidity.Jets.Ordinary

open scoped Manifold ContDiff

variable {n q r s : ℕ}

local notation "E" => (Fin n → ℝ)
local notation "H" d => EuclideanSpace ℝ (Fin d)
local notation "I" => 𝓘(ℝ, E)
local notation "J" d => 𝓘(ℝ, H d)

theorem primaryMetricJet_pullbackMetric_flat (f : C^∞⟮I, E; J q, H q⟯) (c : E)
    (i j : Fin n) (α : GenericRigidity.Jets.JetIndex n s) :
    GenericRigidity.Jets.metricJet (GenericRigidity.Jets.jetAt (s+1) (fun x a => f x a) c) i j α =
      coordinatePartials (fun x => GenericRigidity.pullbackMetric f x (Pi.single i 1) (Pi.single j 1))
        α.val.toMultiset.toList c := by
  have hrow : (fun x => GenericRigidity.pullbackMetric f x (Pi.single i 1) (Pi.single j 1)) =
      smoothMetricCoefficient (fun x a => f x a) i j :=
    funext fun x => pullbackMetric_flat_coordinate f x i j
  have hsm := contDiff_smoothMetricCoefficient (contDiff_euclideanCoordinates f) i j
  rw [← formalMetricJet_primaryJetEquiv, primaryJetEquiv_jetAt _ (contDiff_euclideanCoordinates f),
    formalMetricJet_pullbackMetric_flat, hrow, coordinatePartials_eq_partialWord _ hsm]
  simp only [directions, exponent_primaryIndexEquiv]

theorem eval_primaryMetricJetPoly_pullbackMetric_flat (f : C^∞⟮I, E; J q, H q⟯) (c : E)
    (i j : Fin n) (α : GenericRigidity.Jets.JetIndex n s) :
    MvPolynomial.eval (Function.uncurry (GenericRigidity.Jets.jetAt (s+1) (fun x a => f x a) c))
      (GenericRigidity.Jets.metricJetPoly q s i j α) =
        coordinatePartials (fun x => GenericRigidity.pullbackMetric f x (Pi.single i 1) (Pi.single j 1))
          α.val.toMultiset.toList c := by
  rw [GenericRigidity.Jets.eval_metricJetPoly, primaryMetricJet_pullbackMetric_flat]

/-- Equal pullback fields give equal metric jets, even across target dimensions. -/
theorem primaryMetricJet_eq_of_pullbackMetric_eq_flat
    (f : C^∞⟮I, E; J q, H q⟯) (g : C^∞⟮I, E; J r, H r⟯)
    (h : GenericRigidity.pullbackMetric f = GenericRigidity.pullbackMetric g) (c : E)
    (i j : Fin n) (α : GenericRigidity.Jets.JetIndex n s) :
    GenericRigidity.Jets.metricJet (GenericRigidity.Jets.jetAt (s+1) (fun x a => f x a) c) i j α =
      GenericRigidity.Jets.metricJet (GenericRigidity.Jets.jetAt (s+1) (fun x a => g x a) c) i j α := by
  rw [primaryMetricJet_pullbackMetric_flat, primaryMetricJet_pullbackMetric_flat, h]

end GenericRigidity.Jets.Ordinary
