module

public import GenericRigidity.Jets.Metric
public import GenericRigidity.Jets.PrimaryAdapter
public import GenericRigidity.Jets.Ordinary.SmoothMetric
public import Mathlib.Algebra.MvPolynomial.Funext

/-! The two finite Euclidean metric maps have identical coordinate polynomials
after reindexing the source jets. -/

@[expose] public noncomputable section

namespace GenericRigidity.Jets.Ordinary

open MvPolynomial
open scoped ContDiff

variable {n q s : ℕ}

/-- Both finite metric maps compute the metric of the same Taylor realization. -/
theorem formalMetricJet_primaryJetEquiv (u : GenericRigidity.Jets.OrdinaryJet n q (s+1))
    (i j : Fin n) (α : GenericRigidity.Jets.JetIndex n s) :
    formalMetricJet (primaryJetEquiv n q (s+1) u) i j (primaryIndexEquiv n s α) =
      GenericRigidity.Jets.metricJet u i j α := by
  let F := GenericRigidity.Jets.taylorPolynomial u
  let f := fun (x : Fin n → ℝ) (a : Fin q) => eval x (F a)
  have hf : ContDiff ℝ ∞ f := contDiff_pi.mpr fun a => contDiff_eval (F a)
  have hu : primaryJetEquiv n q (s+1) u = smoothJetAt (s+1) f 0 := by
    simpa only [f, F, GenericRigidity.Jets.jetAt_taylorPolynomial] using
      primaryJetEquiv_jetAt (s+1) hf 0
  have hm : smoothMetricCoefficient f i j =
      fun x => eval x (GenericRigidity.Jets.polynomialMetric F i j) := by
    funext x
    simp [smoothMetricCoefficient, f, GenericRigidity.Jets.polynomialMetric, coordinatePartial_eval]
  have hw : ((α.val.toMultiset.toList : Multiset (Fin n))).toFinsupp = α.val :=
    Multiset.toFinsupp_eq_iff.mpr (Multiset.coe_toList _)
  rw [hu, formalMetricJet_smoothJetAt hf, hm, GenericRigidity.Jets.metricJet_taylorPolynomial]
  rw [← coordinatePartials_eq_partialWord _ (contDiff_eval _), GenericRigidity.Jets.coordinatePartials_eval]
  simpa only [directions, exponent_primaryIndexEquiv, hw, F] using
    GenericRigidity.Jets.partials_at_zero (GenericRigidity.Jets.polynomialMetric F i j)
      α.val.toMultiset.toList

/-- Reindexing the input variables identifies the polynomials themselves. -/
theorem rename_metricJetPolynomial_primary (q : ℕ) (i j : Fin n)
    (α : GenericRigidity.Jets.JetIndex n s) :
    rename (fun v : Fin q × MultiIndex n (s+1) => (v.1, (primaryIndexEquiv n (s+1)).symm v.2))
      (metricJetPolynomial (primaryIndexEquiv n s α) i j) =
      GenericRigidity.Jets.metricJetPoly q s i j α := by
  apply MvPolynomial.funext
  intro v
  rw [eval_rename]
  let u : GenericRigidity.Jets.OrdinaryJet n q (s+1) := Function.curry v
  change formalMetricJet (primaryJetEquiv n q (s+1) u) i j (primaryIndexEquiv n s α) =
    eval (Function.uncurry u) (GenericRigidity.Jets.metricJetPoly q s i j α)
  rw [formalMetricJet_primaryJetEquiv, GenericRigidity.Jets.eval_metricJetPoly]

end GenericRigidity.Jets.Ordinary
