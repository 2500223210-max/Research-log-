module

public import GenericRigidity.Exceptional.RankDimensionCharts
public import Mathlib.Data.Sym.Card

public section

namespace GenericRigidity

open Set Module
open scoped ContDiff

/-- First derivatives and unordered second derivatives form the rows. -/
abbrev DerivativeRows (n : ℕ) := Fin n ⊕ Sym2 (Fin n)

/-- The change in derivative rows produced by a quadratic perturbation with
constant Hessian. The first block changes by the Hessian applied to the base
point, and the second block is constant. -/
@[expose] def translateQuadraticRows {n q : ℕ} (x : Fin n → ℝ)
    (A : (DerivativeRows n → Fin q → ℝ)) :
    (DerivativeRows n → Fin q → ℝ) :=
  fun r a => match r with
    | .inl i => A (.inl i) a + ∑ j, x j * A (.inr (Sym2.mk i j)) a
    | .inr ij => A (.inr ij) a

theorem translateQuadraticRows_neg_left {n q : ℕ} (x : Fin n → ℝ)
    (A : (DerivativeRows n → Fin q → ℝ)) :
    translateQuadraticRows (-x) (translateQuadraticRows x A) = A := by
  ext r a
  cases r with
  | inl i =>
    simp [translateQuadraticRows, neg_mul, Finset.sum_neg_distrib]
  | inr ij =>
    rfl

theorem contDiff_translateQuadraticRows {n q : ℕ} :
    ContDiff ℝ ∞ (fun (z : (Fin n → ℝ) × (DerivativeRows n → Fin q → ℝ)) r a =>
      translateQuadraticRows z.1 z.2 r a) := by
  apply contDiff_pi.mpr
  intro r
  apply contDiff_pi.mpr
  intro a
  have hsnd : ContDiff ℝ ∞ (fun z : (Fin n → ℝ) × (DerivativeRows n → Fin q → ℝ) =>
      z.2) := contDiff_snd
  have hfst : ContDiff ℝ ∞ (fun z : (Fin n → ℝ) × (DerivativeRows n → Fin q → ℝ) =>
      z.1) := contDiff_fst
  cases r with
  | inl i =>
    simp only [translateQuadraticRows]
    apply ContDiff.add (contDiff_pi.mp (contDiff_pi.mp hsnd (.inl i)) a)
    apply ContDiff.sum
    intro j _
    exact (contDiff_pi.mp hfst j).mul
      (contDiff_pi.mp (contDiff_pi.mp hsnd (.inr (Sym2.mk i j))) a)
  | inr ij =>
    exact contDiff_pi.mp (contDiff_pi.mp hsnd (.inr ij)) a

/-- Dense quadratic coefficient choices make every derivative row matrix span
over a fixed coordinate subset, provided the rank-deficient locus has
codimension greater than the source dimension. -/
theorem dense_row_spanning_quadratic_perturbations {n q : ℕ} (hq : 0 < q)
    (u : Set (Fin n → ℝ)) (jet : (Fin n → ℝ) → (DerivativeRows n → Fin q → ℝ))
    (hjet : DifferentiableOn ℝ jet u)
    (hcodim : n < Fintype.card (DerivativeRows n) + 1 - q) :
    Dense {A : DerivativeRows n → Fin q → ℝ | ∀ x ∈ u,
      Submodule.span ℝ (range (Matrix.row (jet x + translateQuadraticRows x A))) = ⊤} := by
  classical
  let B : Set (DerivativeRows n → Fin q → ℝ) :=
    {A | Submodule.span ℝ (range (Matrix.row A)) ≠ ⊤}
  let charts (pivot : Fin q) (t : RankChartParameters (DerivativeRows n) pivot)
      (r : DerivativeRows n) (a : Fin q) := rankChart pivot t r a
  have hc : B = ⋃ pivot, range (charts pivot) :=
    rankDeficient_eq_iUnion_range_rankChart
  have hr : DifferentiableOn ℝ (fun z : (Fin n → ℝ) × (DerivativeRows n → Fin q → ℝ) =>
      translateQuadraticRows (-z.1) (z.2 - jet z.1)) (u ×ˢ B) := by
    have htr : Differentiable ℝ
        (fun z : (Fin n → ℝ) × (DerivativeRows n → Fin q → ℝ) =>
          translateQuadraticRows z.1 z.2) :=
      (contDiff_translateQuadraticRows (n := n) (q := q)).differentiable (by simp)
    have hdomain : MapsTo
        (Prod.fst : (Fin n → ℝ) × (DerivativeRows n → Fin q → ℝ) → (Fin n → ℝ))
        (u ×ˢ B) u := fun _ hz => hz.1
    have hjet' := hjet.comp differentiable_fst.differentiableOn hdomain
    exact htr.comp_differentiableOn
      (differentiable_fst.neg.differentiableOn.prodMk
        (differentiable_snd.differentiableOn.sub hjet'))
  have hd := dense_avoiding_of_parameter_recovery
    (fun x A => jet x + translateQuadraticRows x A)
    (fun z : (Fin n → ℝ) × (DerivativeRows n → Fin q → ℝ) =>
      translateQuadraticRows (-z.1) (z.2 - jet z.1))
    u B (fun x _ A => by
      change translateQuadraticRows (-x) (jet x + translateQuadraticRows x A - jet x) = A
      rw [add_sub_cancel_left, translateQuadraticRows_neg_left])
    hr charts (fun _ => univ)
    (fun pivot => ((contDiff_rankChart (rows := DerivativeRows n) pivot).differentiable
      (by simp)).differentiableOn)
    (fun pivot t _ => by rw [hc]; exact mem_iUnion.mpr ⟨pivot, ⟨t, rfl⟩⟩)
    (by rw [hc]; simp only [image_univ]; exact Subset.rfl)
    (d := n + (Fintype.card (DerivativeRows n) * (q - 1) + (q - 1)))
    (fun pivot => by
      rw [finrank_rankChartParameters]
      simp [Module.finrank_pi_fintype])
    (by
      have hfin : Module.finrank ℝ (DerivativeRows n → Fin q → ℝ) =
          Fintype.card (DerivativeRows n) * q := by
        simp [Module.finrank_pi_fintype]
      rw [hfin]
      rw [← rankChart_dimension_sub (Fintype.card (DerivativeRows n)) q hq] at hcodim
      omega)
  simpa only [B, mem_setOf_eq, not_ne_iff] using hd

end GenericRigidity
