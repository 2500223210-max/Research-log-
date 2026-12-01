module

public import GenericRigidity.Exceptional.FiniteMinorCover
public import GenericRigidity.Exceptional.JetEliminationChart
public import GenericRigidity.Exceptional.ChartAvoidanceSet

/-! # Dimension of the actual closed critical jet fibers

The raw locus is covered by finitely many nonzero high-column minor patches.
On each patch, the prolonged equations solve the selected high coordinates by
Cramer's rule, while the scalar equation has a nonzero selected derivative.
The already proved algebraic-chart criterion therefore controls ordinary closure.
-/

@[expose] public section

open Set MvPolynomial Matrix
open scoped ENNReal

namespace GenericRigidity.Exceptional

open GenericRigidity.Jets

variable {n q s : ℕ}

local notation "V" => fun n q s => Fin q × JetIndex n s

/-- Every sufficiently large coordinate projection of the raw critical fiber
has a common nonzero polynomial relation, constructed using finitely many minors. -/
theorem coordinateRelations_rawCriticalFiber_pderiv {R : MvPolynomial (V n q s) ℝ} {a : Fin q}
    (α : JetIndex n s) (hmax : ∀ w ∈ R.vars, w.1 = a → w.2.val.degree ≤ α.val.degree) :
    HasCoordinateRelations (q * (n + (s + 1)).choose n - (n + 1))
      (rawCriticalFiber R (pderiv (a, α) R)) := by
  classical
  let k := Fintype.card (V n q (s + 1)) - (n + 1)
  let Labels := {e : V n q (s + 1) ≃ Fin k ⊕ Option (Fin n) //
    e (liftJetVariable (a, α)) = .inr none ∧
      ∀ j, (e.symm (.inr (some j))).1 = a ∧
        (e.symm (.inr (some j))).2.val.degree = α.val.degree + 1}
  have hcover : rawCriticalFiber R (pderiv (a, α) R) ⊆
      ⋃ e : Labels, eliminationPatch e.val R a α := by
    intro z hz
    obtain ⟨c, hc⟩ := exists_highestShiftMinor α hmax z hz.2.1
    let c' : Fin n ↪ V n q (s + 1) := c.trans (Function.Embedding.subtype _)
    have hell : liftJetVariable (a, α) ∉ range c' := by
      rintro ⟨j, hj⟩
      have hdeg := congrArg (fun w : V n q (s + 1) => w.2.val.degree) hj
      have hhigh := (c j).property.2
      change (c j).val.2.val.degree = α.val.degree at hdeg
      omega
    obtain ⟨e, he, hep⟩ := exists_equiv_fin_sum_option c' (liftJetVariable (a, α)) hell
    have hinv (j : Fin n) : e.symm (.inr (some j)) = (c j).val :=
      e.symm_apply_eq.mpr (hep j).symm
    have hhigh (j : Fin n) : (e.symm (.inr (some j))).1 = a ∧
        (e.symm (.inr (some j))).2.val.degree = α.val.degree + 1 := by
      rw [hinv]
      exact (c j).property
    have hmatrix : (eliminationMatrix e R).map (eliminationEval e z) =
        (highestShiftMatrix R a α z).submatrix id c := by
      ext i j
      rw [Matrix.map_apply, eliminationEval_matrix_entry e hmax hhigh]
      simp only [highestShiftMatrix, Matrix.submatrix_apply, id_eq, hinv]
    have hdet : eliminationEval e z (eliminationMatrix e R).det ≠ 0 := by
      rw [RingHom.map_det]
      change ((eliminationMatrix e R).map (eliminationEval e z)).det ≠ 0
      rw [hmatrix]
      exact hc
    exact mem_iUnion.mpr ⟨⟨e, he, hhigh⟩, hz, hdet⟩
  have hrel := (HasCoordinateRelations.iUnion fun e : Labels =>
    (eliminationRationalChart α e.val hmax e.property.1 e.property.2).coordinateRelations).mono hcover
  simpa only [k, Fintype.card_prod, Fintype.card_fin, card_jetIndex] using hrel

/-- The concrete polynomial relations extend across the ordinary fiber closure. -/
theorem coordinateRelations_criticalBadFiber_pderiv {R : MvPolynomial (V n q s) ℝ} {a : Fin q}
    (α : JetIndex n s) (hmax : ∀ w ∈ R.vars, w.1 = a → w.2.val.degree ≤ α.val.degree) :
    HasCoordinateRelations (q * (n + (s + 1)).choose n - (n + 1))
      (criticalBadFiber R (pderiv (a, α) R)) := by
  simpa only [closure_rawCriticalFiber] using
    (coordinateRelations_rawCriticalFiber_pderiv α hmax).closure

/-- The closed fiber has codimension at least n+1 in the precise numerical
Hausdorff sense. Only maximality within the selected target component is needed. -/
theorem dimH_criticalBadFiber_pderiv_le {R : MvPolynomial (V n q s) ℝ} {a : Fin q}
    (α : JetIndex n s) (hmax : ∀ w ∈ R.vars, w.1 = a → w.2.val.degree ≤ α.val.degree) :
    dimH (criticalBadFiber R (pderiv (a, α) R)) ≤
      (q * (n + (s + 1)).choose n - (n + 1) : ℕ) := by
  simpa only [closure_rawCriticalFiber] using
    dimH_closure_le_of_coordinate_relations _ (coordinateRelations_rawCriticalFiber_pderiv α hmax)

/-- The concrete relations for each step retain enough information to add free
source coordinates in the finite-parameter incidence argument. -/
theorem coordinateRelations_criticalBadFiber_of_descent_step {R S : MvPolynomial (V n q s) ℝ}
    (hstep : ∃ i ∈ R.vars, (∀ w ∈ R.vars, w.1 = i.1 → order w.2.val ≤ order i.2.val) ∧
      S = pderiv i R ∧ S ≠ 0 ∧ S.totalDegree < R.totalDegree) :
    HasCoordinateRelations (q * (n + (s + 1)).choose n - (n + 1))
      (criticalBadFiber R S) := by
  obtain ⟨⟨a, α⟩, _, hmax, rfl, _, _⟩ := hstep
  exact coordinateRelations_criticalBadFiber_pderiv α hmax

/-- Every step of the actual maximal-order polynomial descent satisfies the
closed-fiber bound, now including the ordinary closure required in the manuscript. -/
theorem dimH_criticalBadFiber_of_descent_step {R S : MvPolynomial (V n q s) ℝ}
    (hstep : ∃ i ∈ R.vars, (∀ w ∈ R.vars, w.1 = i.1 → order w.2.val ≤ order i.2.val) ∧
      S = pderiv i R ∧ S ≠ 0 ∧ S.totalDegree < R.totalDegree) :
    dimH (criticalBadFiber R S) ≤ (q * (n + (s + 1)).choose n - (n + 1) : ℕ) := by
  obtain ⟨⟨a, α⟩, _, hmax, rfl, _, _⟩ := hstep
  exact dimH_criticalBadFiber_pderiv_le α hmax

/-- Finite critical chains retain concrete coordinate relations for their
closed union, including a chain of length zero. -/
theorem coordinateRelations_criticalChainBadFiber
    (r : ℕ → MvPolynomial (V n q s) ℝ) (m : ℕ)
    (hstep : ∀ j < m, ∃ i ∈ (r j).vars,
      (∀ w ∈ (r j).vars, w.1 = i.1 → order w.2.val ≤ order i.2.val) ∧
      r (j + 1) = pderiv i (r j) ∧ r (j + 1) ≠ 0 ∧
      (r (j + 1)).totalDegree < (r j).totalDegree) :
    HasCoordinateRelations (q * (n + (s + 1)).choose n - (n + 1))
      (criticalChainBadFiber r m) :=
  HasCoordinateRelations.iUnion fun j : Fin m =>
    coordinateRelations_criticalBadFiber_of_descent_step (hstep j j.isLt)

/-- The finite union of the actual closed critical fibers obeys the same bound. -/
theorem dimH_criticalChainBadFiber_le
    (r : ℕ → MvPolynomial (V n q s) ℝ) (m : ℕ)
    (hstep : ∀ j < m, ∃ i ∈ (r j).vars,
      (∀ w ∈ (r j).vars, w.1 = i.1 → order w.2.val ≤ order i.2.val) ∧
      r (j + 1) = pderiv i (r j) ∧ r (j + 1) ≠ 0 ∧
      (r (j + 1)).totalDegree < (r j).totalDegree) :
    dimH (criticalChainBadFiber r m) ≤
      (q * (n + (s + 1)).choose n - (n + 1) : ℕ) := by
  rw [criticalChainBadFiber, dimH_iUnion]
  exact iSup_le fun j => dimH_criticalBadFiber_of_descent_step (hstep j j.isLt)

end GenericRigidity.Exceptional
