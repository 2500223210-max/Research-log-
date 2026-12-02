module

public import GenericRigidity.Exceptional.JetRankProjection
public import GenericRigidity.Exceptional.RankDimensionCharts
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# The rank-deficient locus in a full ordinary jet fiber

Each rank chart extends to the jet fiber by freely specifying the remaining
jet coordinates.
-/

@[expose] public section

namespace GenericRigidity

open Jets Set Module MeasureTheory
open scoped ContDiff ENNReal

variable {n q s : ℕ}

/-- Coordinates of a jet other than the first and second derivative rows. -/
abbrev FreeJetCoordinates (q : ℕ) (hs : 2 ≤ s) :=
  {j : JetIndex n s // j ∉ Set.range (derivativeRowJetIndex hs)} → Fin q → ℝ

/-- Parameters for a full jet with its derivative rows in a fixed rank chart. -/
abbrev JetRankChartParameters (hs : 2 ≤ s) (pivot : Fin q) :=
  RankChartParameters (DerivativeRows n) pivot × FreeJetCoordinates (n := n) q hs

/-- The bad jet fiber consists of jets whose derivative rows fail to span. -/
def rankDeficientJets (q : ℕ) (hs : 2 ≤ s) : Set (OrdinaryJet n q s) :=
  {u | Submodule.span ℝ (Set.range (Matrix.row (jetDerivativeRows hs u))) ≠ ⊤}

/-- A rank chart together with arbitrary values for the free jet coordinates. -/
noncomputable def jetRankChart (hs : 2 ≤ s) (pivot : Fin q)
    (p : JetRankChartParameters (n := n) hs pivot) : OrdinaryJet n q s :=
  (jetDerivativeRowsSplit hs).symm (fun r a => rankChart pivot p.1 r a, p.2)

@[simp]
theorem jetDerivativeRows_jetRankChart (hs : 2 ≤ s) (pivot : Fin q)
    (p : JetRankChartParameters (n := n) hs pivot) :
    jetDerivativeRows hs (jetRankChart hs pivot p) = fun r a => rankChart pivot p.1 r a := by
  rw [← jetDerivativeRowsSplit_fst, jetRankChart, LinearEquiv.apply_symm_apply]

/-- The rank-deficient full jets are exactly the union of the lifted charts. -/
theorem rankDeficientJets_eq_iUnion_range_jetRankChart (hs : 2 ≤ s) :
    rankDeficientJets (n := n) q hs = ⋃ pivot : Fin q, Set.range (jetRankChart hs pivot) := by
  let S : Set (Matrix (DerivativeRows n) (Fin q) ℝ) :=
    {A | Submodule.span ℝ (Set.range A.row) ≠ ⊤}
  have hcover : S = ⋃ pivot : Fin q, Set.range (rankChart (rows := DerivativeRows n) pivot) :=
    rankDeficient_eq_iUnion_range_rankChart
  ext u
  constructor
  · intro hu
    have hrow : jetDerivativeRows hs u ∈ S := hu
    rw [hcover] at hrow
    obtain ⟨pivot, hchart⟩ := Set.mem_iUnion.mp hrow
    obtain ⟨p, hp⟩ := Set.mem_range.mp hchart
    refine Set.mem_iUnion.mpr ⟨pivot, Set.mem_range.mpr
      ⟨(p, (jetDerivativeRowsSplit hs u).2), ?_⟩⟩
    apply (jetDerivativeRowsSplit hs).injective
    rw [jetRankChart, LinearEquiv.apply_symm_apply]
    exact Prod.ext (hp.trans (jetDerivativeRowsSplit_fst hs u).symm) rfl
  · intro hu
    obtain ⟨pivot, hchart⟩ := Set.mem_iUnion.mp hu
    obtain ⟨p, rfl⟩ := Set.mem_range.mp hchart
    change jetDerivativeRows hs (jetRankChart hs pivot p) ∈ S
    rw [hcover]
    exact Set.mem_iUnion.mpr ⟨pivot, Set.mem_range.mpr
      ⟨p.1, (jetDerivativeRows_jetRankChart hs pivot p).symm⟩⟩

variable [Fintype (JetIndex n s)]

noncomputable instance instFintypeFreeJetIndex (hs : 2 ≤ s) :
    Fintype {j : JetIndex n s // j ∉ Set.range (derivativeRowJetIndex hs)} :=
  Fintype.ofFinite _

/-- Each lifted chart is smooth on all its Euclidean parameters. -/
theorem contDiff_jetRankChart (hs : 2 ≤ s) (pivot : Fin q) :
    ContDiff ℝ ∞ (jetRankChart (n := n) hs pivot) := by
  let e := (jetDerivativeRowsSplit (n := n) (q := q) hs).symm.toContinuousLinearEquiv
  exact e.toContinuousLinearMap.contDiff.comp
    (((contDiff_rankChart (rows := DerivativeRows n) pivot).comp contDiff_fst).prodMk contDiff_snd)

theorem finrank_jetRankChartParameters (hs : 2 ≤ s) (pivot : Fin q) :
    finrank ℝ (JetRankChartParameters (n := n) hs pivot) =
      Fintype.card (DerivativeRows n) * (q - 1) + (q - 1) +
        finrank ℝ (FreeJetCoordinates (n := n) q hs) := by
  rw [Module.finrank_prod, finrank_rankChartParameters, Fintype.card_fin]

theorem finrank_ordinaryJet_eq_rows_add_free (hs : 2 ≤ s) :
    finrank ℝ (OrdinaryJet n q s) =
      Fintype.card (DerivativeRows n) * q + finrank ℝ (FreeJetCoordinates (n := n) q hs) := by
  rw [(jetDerivativeRowsSplit (q := q) hs).finrank_eq, Module.finrank_prod]
  simp [Module.finrank_pi_fintype]

/-- The lifted chart dimension has the same codimension as the matrix chart. -/
theorem finrank_jetRankChartParameters_eq_codimension (hs : 2 ≤ s) (pivot : Fin q)
    (hsize : q ≤ Fintype.card (DerivativeRows n) + 1) :
    finrank ℝ (JetRankChartParameters (n := n) hs pivot) =
      finrank ℝ (OrdinaryJet n q s) - (Fintype.card (DerivativeRows n) + 1 - q) := by
  rw [finrank_jetRankChartParameters, finrank_ordinaryJet_eq_rows_add_free (n := n) hs]
  have hq : 0 < q := Fin.pos pivot
  have hgap := rankChart_dimension_sub (Fintype.card (DerivativeRows n)) q hq
  have hle : Fintype.card (DerivativeRows n) * (q - 1) + (q - 1) ≤
      Fintype.card (DerivativeRows n) * q := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hq.ne'
    simp only [Nat.succ_eq_add_one, Nat.add_sub_cancel, Nat.mul_add, Nat.mul_one]
    omega
  omega

/-- The dimension bound for rank-deficient finite jets. -/
theorem dimH_rankDeficientJets_le (hs : 2 ≤ s)
    (hsize : q ≤ Fintype.card (DerivativeRows n) + 1) :
    dimH (rankDeficientJets (n := n) q hs) ≤
      ((finrank ℝ (OrdinaryJet n q s) - (Fintype.card (DerivativeRows n) + 1 - q) : ℕ) : ℝ≥0∞) := by
  rw [rankDeficientJets_eq_iUnion_range_jetRankChart, dimH_iUnion]
  refine iSup_le fun pivot => ?_
  have h : ContDiff ℝ 1 (jetRankChart (n := n) hs pivot) :=
    (contDiff_jetRankChart (n := n) hs pivot).of_le (by
      change ((1 : ENat) : WithTop ENat) ≤ ((⊤ : ENat) : WithTop ENat)
      exact WithTop.coe_le_coe.mpr le_top)
  simpa only [finrank_jetRankChartParameters_eq_codimension hs pivot hsize] using
    h.dimH_range_le

/-- The chart codimension for the paper's target dimension is `n + 2`. -/
theorem derivativeRows_target_codimension (hn : 2 ≤ n) :
    Fintype.card (DerivativeRows n) + 1 - (n * (n + 1) / 2 - 1) = n + 2 := by
  have hcard : Fintype.card (DerivativeRows n) = n + n * (n + 1) / 2 := by
    rw [Fintype.card_sum, Fintype.card_fin, Sym2.card, Fintype.card_fin, Nat.choose_two_right]
    simp [Nat.mul_comm]
  have hpos : 0 < n * (n + 1) / 2 := by
    have : 2 ≤ n * (n + 1) := by
      exact hn.trans (Nat.le_mul_of_pos_right _ (Nat.succ_pos _))
    omega
  omega

/-- The rank-deficient jet locus has Hausdorff codimension at least `n + 2`
in the paper's target dimension. -/
theorem dimH_rankDeficientJets_target_le (hs : 2 ≤ s) (hn : 2 ≤ n) :
    dimH (rankDeficientJets (n := n) (n * (n + 1) / 2 - 1) hs) ≤
      ((finrank ℝ (OrdinaryJet n (n * (n + 1) / 2 - 1) s) - (n + 2) : ℕ) : ℝ≥0∞) := by
  have hgap := derivativeRows_target_codimension hn
  rw [← hgap]
  exact dimH_rankDeficientJets_le hs (by omega)

end GenericRigidity
