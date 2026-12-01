module

public import GenericRigidity.Jets.Ordinary
public import GenericRigidity.Jets.MetricPolynomial

/-!
# Finite polynomial coordinates for the formal metric jet

This identifies the bounded coordinate variables with the ordinary finite jet
array.  The metric expression is still formal: identifying it with derivatives
of the pullback of an arbitrary smooth map requires a separate calculus lemma.
-/

@[expose] public noncomputable section

namespace GenericRigidity.Jets.Ordinary

open MvPolynomial
open GenericRigidity.Jets.MetricPolynomial

variable {n q s : ℕ}

/-- Ordinary finite jet coordinates in the two representations used by the modules. -/
def boundedCoordinateEquiv (n q s : ℕ) :
    coordinatesThrough (n := n) (q := q) s ≃ (Fin q × MultiIndex n s) where
  toFun v := (v.val.1, ⟨fun i => v.val.2 i, v.property⟩)
  invFun v := ⟨(v.1, exponent v.2), by
    simpa [coordinatesThrough, exponent] using v.2.property⟩
  left_inv v := by
    apply Subtype.ext
    apply Prod.ext
    · rfl
    · ext i
      rfl
  right_inv v := by
    apply Prod.ext
    · rfl
    · apply Subtype.ext
      funext i
      rfl

instance boundedCoordinateFintype (n q s : ℕ) :
    Fintype (coordinatesThrough (n := n) (q := q) s) :=
  Fintype.ofEquiv (Fin q × MultiIndex n s) (boundedCoordinateEquiv n q s).symm

theorem card_boundedCoordinates (n q s : ℕ) :
    Fintype.card (coordinatesThrough (n := n) (q := q) s) = q * (n + s).choose n := by
  rw [Fintype.card_congr (boundedCoordinateEquiv n q s)]
  simp [card_multiIndex]

theorem length_directions (α : MultiIndex n s) :
    (directions α).length = ∑ i, α.val i := by
  simp [directions, Finsupp.card_toMultiset, Finsupp.sum_fintype, exponent]

theorem metricDerivative_mem_of_multiIndex (α : MultiIndex n s) (i j : Fin n) :
    metricDerivative (q := q) (directions α) i j ∈ orderAlgebra (s + 1) := by
  apply orderAlgebra_mono (Nat.add_le_add_right ?_ 1)
    (metricDerivative_mem_orderAlgebra (directions α) i j)
  simpa [length_directions] using α.property

/-- The formal metric coefficient of multi-order `α`, as an actual polynomial in
the ordinary input jet coordinates through order `s+1`. -/
def metricJetPolynomial (α : MultiIndex n s) (i j : Fin n) :
    MvPolynomial (Fin q × MultiIndex n (s + 1)) ℝ :=
  MvPolynomial.rename (boundedCoordinateEquiv n q (s + 1))
    (MvPolynomial.supportedEquivMvPolynomial (coordinatesThrough (n := n) (q := q) (s + 1))
      ⟨metricDerivative (directions α) i j, metricDerivative_mem_of_multiIndex α i j⟩)

theorem metricJetPolynomial_symm (α : MultiIndex n s) (i j : Fin n) :
    metricJetPolynomial (q := q) α i j = metricJetPolynomial α j i := by
  have h : metricDerivative (q := q) (directions α) i j =
      metricDerivative (directions α) j i := by
    simp only [metricDerivative, metricCoefficient_symm i j]
  simp only [metricJetPolynomial]
  congr 2
  exact Subtype.ext h

/-- Evaluation gives the formal metric jet, with both symmetric indices displayed. -/
def formalMetricJet (J : OrdinaryJet n q (s + 1)) :
    Fin n → Fin n → MultiIndex n s → ℝ :=
  fun i j α => MvPolynomial.eval (fun v => J v.1 v.2) (metricJetPolynomial α i j)

theorem formalMetricJet_symm (J : OrdinaryJet n q (s + 1)) (i j : Fin n)
    (α : MultiIndex n s) : formalMetricJet J i j α = formalMetricJet J j i α := by
  simp only [formalMetricJet, metricJetPolynomial_symm α i j]

/-- Inclusion of the finite ordinary coordinates in the full formal coordinate ring. -/
def ordinaryCoordinateInclusion (v : Fin q × MultiIndex n s) : Coordinate n q :=
  (v.1, exponent v.2)

theorem rename_metricJetPolynomial (α : MultiIndex n s) (i j : Fin n) :
    MvPolynomial.rename ordinaryCoordinateInclusion (metricJetPolynomial (q := q) α i j) =
      metricDerivative (directions α) i j := by
  simp only [metricJetPolynomial, MvPolynomial.rename_rename]
  have hc : ordinaryCoordinateInclusion ∘ boundedCoordinateEquiv n q (s + 1) =
      (Subtype.val : coordinatesThrough (n := n) (q := q) (s + 1) → Coordinate n q) := by
    funext v
    apply Prod.ext
    · rfl
    · ext k
      rfl
  rw [hc]
  exact congrArg Subtype.val ((MvPolynomial.supportedEquivMvPolynomial
    (coordinatesThrough (n := n) (q := q) (s + 1))).symm_apply_apply
      ⟨metricDerivative (directions α) i j, metricDerivative_mem_of_multiIndex α i j⟩)

theorem eval_metricJetPolynomial (K : Coordinate n q → ℝ) (α : MultiIndex n s)
    (i j : Fin n) :
    MvPolynomial.eval (K ∘ ordinaryCoordinateInclusion) (metricJetPolynomial (q := q) α i j) =
      MvPolynomial.eval K (metricDerivative (directions α) i j) := by
  rw [← rename_metricJetPolynomial α i j]
  simp only [MvPolynomial.eval_rename]

end GenericRigidity.Jets.Ordinary
