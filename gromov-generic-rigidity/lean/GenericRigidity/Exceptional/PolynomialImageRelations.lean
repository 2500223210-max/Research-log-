module

public import GenericRigidity.Exceptional.AlgebraicProjectionRelations
public import GenericRigidity.Exceptional.AlgebraicClosureDimension
public import GenericRigidity.Exceptional.RankJet

/-! # Polynomial coordinate relations for rank-deficient ordinary jets -/

@[expose] public section

open Set MvPolynomial GenericRigidity.Jets
open scoped Classical

namespace GenericRigidity.Exceptional

/-- Relations on every d+1 coordinates persist when choosing larger tuples. -/
theorem HasCoordinateRelations.weaken {ι : Type*} {d D : ℕ} {S : Set (ι → ℝ)}
    (hS : HasCoordinateRelations d S) (h : d ≤ D) : HasCoordinateRelations D S := by
  intro e
  let pos : Fin (d+1) ↪ Fin (D+1) := Fin.castLEEmb (by omega)
  obtain ⟨P,hP,hz⟩ := hS (pos.trans e)
  refine ⟨rename pos P, ?_, ?_⟩
  · intro he
    apply hP
    apply rename_injective pos pos.injective
    simpa only [map_zero] using he
  · intro x hx
    rw [eval_rename]
    exact hz x hx

/-- Polynomial images of a finite coordinate space have at most as many algebraically
independent coordinates as there are parameters. -/
theorem coordinateRelations_polynomialRange {κ ι : Type*} [Fintype κ]
    (p : ι → MvPolynomial κ ℝ) :
    HasCoordinateRelations (Fintype.card κ)
      (range fun x : κ → ℝ => fun j => eval x (p j)) := by
  classical
  let t := Fintype.equivFin κ
  intro e
  obtain ⟨P,hP,h⟩ := exists_relation_of_algebraic_rational_chart
    (fun x : κ → ℝ => x ∘ t.symm) (fun _ => 0)
    (fun x j => eval x (p (e j))) Polynomial.X
    (fun j => Polynomial.C (rename t (p (e j)))) (fun _ => 1)
    (by simp [chartPolynomialValue]) (by simp [chartPolynomialValue])
    (by simp [chartPolynomialValue]) (by
      intro x j
      simp [chartPolynomialValue, eval_rename, Function.comp_def, t])
  refine ⟨P,hP,?_⟩
  rintro _ ⟨x,rfl⟩
  exact h x

/-- A finite polynomial cover supplies relations on every subset of its union. -/
theorem coordinateRelations_of_finite_polynomial_cover {κ ι L : Type*} [Fintype κ] [Finite L]
    (p : L → ι → MvPolynomial κ ℝ) {S : Set (ι → ℝ)}
    (h : S ⊆ ⋃ l, range fun x : κ → ℝ => fun j => eval x (p l j)) :
    HasCoordinateRelations (Fintype.card κ) S :=
  (HasCoordinateRelations.iUnion fun l => coordinateRelations_polynomialRange (p l)).mono h

variable {n s r : ℕ}

/-- The three kinds of free coefficients in a normalized column-dependence chart. -/
abbrev RankJetParameterIndex (d : ℕ) (pick : Fin r ↪ JetIndex n s) :=
  (Fin (d+1) × {j : JetIndex n s // j ∉ range pick}) ⊕ Fin d ⊕ (Fin d × Fin r)

/-- All output jet slots are coordinate variables except for the omitted column on
the selected rows, where the prescribed dependency gives a quadratic polynomial. -/
noncomputable def rankJetChartPolynomial {d : ℕ} (pick : Fin r ↪ JetIndex n s)
    (l : Fin (d+1)) (j : Fin (d+1) × JetIndex n s) :
    MvPolynomial (RankJetParameterIndex d pick) ℝ :=
  if h : j.2 ∈ range pick then
    let i := Classical.choose h
    l.insertNth (α := fun _ => MvPolynomial (RankJetParameterIndex d pick) ℝ)
      (∑ k : Fin d, X (Sum.inr (Sum.inl k)) * X (Sum.inr (Sum.inr (k,i))))
      (fun k => X (Sum.inr (Sum.inr (k,i)))) j.1
  else X (Sum.inl (j.1, ⟨j.2,h⟩))

/-- The actual flat ordinary-jet rank locus admits algebraic coordinate relations at
the explicit deficient-matrix dimension, with all unselected jet coordinates free. -/
theorem coordinateRelations_selectedJetRank (d : ℕ) (pick : Fin r ↪ JetIndex n s) :
    HasCoordinateRelations ((d+1)*((n+s).choose n-r)+(r+1)*d)
      {z : Fin (d+1) × JetIndex n s → ℝ |
        (Matrix.of (fun i a => z (a,pick i))).rank < d+1} := by
  classical
  have hc : Fintype.card {j : JetIndex n s // j ∉ range pick} = (n+s).choose n-r := by
    rw [Fintype.card_subtype_compl, Fintype.card_range pick, card_jetIndex, Fintype.card_fin]
  have he : Fintype.card (RankJetParameterIndex d pick) =
      (d+1)*((n+s).choose n-r)+(r+1)*d := by
    simp only [RankJetParameterIndex, Fintype.card_sum, Fintype.card_prod, Fintype.card_fin, hc]
    ring
  rw [← he]
  apply coordinateRelations_of_finite_polynomial_cover (rankJetChartPolynomial pick)
  intro z hz
  obtain ⟨l,p,hp⟩ := exists_dependentColumnMap_of_rank_lt (fun i a => z (a,pick i)) hz
  let b : RankJetParameterIndex d pick → ℝ :=
    Sum.elim (fun j => z (j.1,j.2.val)) (Sum.elim p.1 (fun ki => p.2 ki.1 ki.2))
  refine mem_iUnion.mpr ⟨l,b,?_⟩
  funext j
  rcases j with ⟨a,j⟩
  by_cases hj : j ∈ range pick
  · have hv := congrFun (congrFun hp (Classical.choose hj)) a
    rw [Classical.choose_spec hj] at hv
    rcases Fin.eq_self_or_eq_succAbove l a with rfl | ⟨k,rfl⟩
    · simpa [rankJetChartPolynomial, hj, dependentColumnMap, b] using hv
    · simpa [rankJetChartPolynomial, hj, dependentColumnMap, b] using hv
  · simp [rankJetChartPolynomial, hj, b]

/-- In the manuscript target dimension, relations for the deficient first/second rank
locus use exactly ambient dimension minus n+2 free parameters. -/
theorem coordinateRelations_firstSecondJetRank (n d : ℕ) {s : ℕ} (hs : 2 ≤ s)
    (htarget : d+2 = n*(n+1)/2) :
    HasCoordinateRelations (Fintype.card (Fin (d+1) × JetIndex n s) - (n+2))
      {z : Fin (d+1) × JetIndex n s → ℝ |
        (Matrix.of (fun i a => z (a,firstSecondSelector n hs i))).rank < d+1} := by
  let r := n+n*(n+1)/2
  have hr : r ≤ (n+s).choose n := by
    simpa [r, card_jetIndex] using
      Fintype.card_le_of_injective (firstSecondSelector n hs) (firstSecondSelector n hs).injective
  have hN := congrArg ((d+1) * ·) (Nat.sub_add_cancel hr)
  have hr' : r = n+d+2 := by dsimp [r]; omega
  have he : (d+1)*((n+s).choose n-r)+(r+1)*d+(n+2) = (d+1)*(n+s).choose n := by
    nlinarith
  rw [Fintype.card_prod, Fintype.card_fin, card_jetIndex, ← he, Nat.add_sub_cancel]
  exact coordinateRelations_selectedJetRank d (firstSecondSelector n hs)

end GenericRigidity.Exceptional
