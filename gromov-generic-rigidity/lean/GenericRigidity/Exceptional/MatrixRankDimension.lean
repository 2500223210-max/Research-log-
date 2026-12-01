module

public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.Topology.MetricSpace.HausdorffDimension

/-! # Hausdorff codimension of the deficient column-rank set

Choose one redundant column, retain the other columns, and supply the coefficients
which express the redundant column in their span. This parametrizes every deficient
matrix by finitely many polynomial maps on spaces of dimension (rows + 1)(columns − 1).
-/

@[expose] public section

open Set
open scoped ContDiff ENNReal

namespace GenericRigidity.Exceptional

/-- Free coordinates of a normalized annihilator and the remaining matrix columns. -/
abbrev RankParameters (r d : ℕ) := (Fin d → ℝ) × (Fin d → Fin r → ℝ)

/-- The jth column is a linear combination of the remaining d columns. -/
noncomputable def dependentColumnMap {r d : ℕ} (j : Fin (d + 1)) (p : RankParameters r d) :
    Fin r → Fin (d + 1) → ℝ :=
  fun i => j.insertNth (∑ k, p.1 k * p.2 k i) (fun k => p.2 k i)

theorem contDiff_dependentColumnMap {r d : ℕ} (j : Fin (d + 1)) :
    ContDiff ℝ ∞ (dependentColumnMap (r := r) j) := by
  apply contDiff_pi.mpr
  intro i
  apply contDiff_pi.mpr
  intro l
  rcases Fin.eq_self_or_eq_succAbove j l with rfl | ⟨k, rfl⟩
  · simp only [dependentColumnMap, Fin.insertNth_apply_same]
    fun_prop
  · simp only [dependentColumnMap, Fin.insertNth_apply_succAbove]
    fun_prop

/-- Rank deficiency gives one of the explicit finite parametrizations. The matrix metric
below is the ordinary Pi norm on its entry coordinates. -/
theorem exists_dependentColumnMap_of_rank_lt {r d : ℕ} (B : Fin r → Fin (d + 1) → ℝ)
    (hr : (Matrix.of B).rank < d + 1) :
    ∃ j : Fin (d + 1), ∃ p : RankParameters r d, dependentColumnMap j p = B := by
  classical
  let A := Matrix.of B
  have hdep : ¬LinearIndependent ℝ A.col := by
    intro hind
    have h : LinearIndependent ℝ A.transpose.row := hind
    have he := h.rank_matrix
    simp only [Matrix.rank_transpose, Fintype.card_fin] at he
    exact (Nat.ne_of_lt hr) he
  rw [linearIndependent_iff_notMem_span] at hdep
  push Not at hdep
  obtain ⟨j, hj⟩ := hdep
  have hset : A.col '' (univ \ {j}) = range (fun k : Fin d => A.col (j.succAbove k)) := by
    rw [show (univ \ {j} : Set (Fin (d+1))) = range j.succAbove by ext x; simp,
      ← Set.range_comp]
    rfl
  rw [hset, Submodule.mem_span_range_iff_exists_fun ℝ] at hj
  obtain ⟨c, hc⟩ := hj
  refine ⟨j, (c, fun k => A.col (j.succAbove k)), ?_⟩
  funext i l
  rcases Fin.eq_self_or_eq_succAbove j l with rfl | ⟨k, rfl⟩
  · simpa [dependentColumnMap, Finset.sum_apply, A, Matrix.col] using congrFun hc i
  · simp [dependentColumnMap, A, Matrix.col]

theorem finrank_rankParameters (r d : ℕ) : Module.finrank ℝ (RankParameters r d) = (r+1)*d := by
  simp [RankParameters, Module.finrank_prod, Module.finrank_pi_fintype]
  ring

/-- Hausdorff dimension bound on the full rank-deficient locus, including its lower
rank strata. It is a finite union cover, so those strata need no separate charts. -/
theorem dimH_rankDeficient_le (r d : ℕ) :
    dimH {B : Fin r → Fin (d+1) → ℝ | (Matrix.of B).rank < d+1} ≤ ↑((r+1)*d : ℕ) := by
  have hsub : {B : Fin r → Fin (d+1) → ℝ | (Matrix.of B).rank < d+1} ⊆
      ⋃ j : Fin (d+1), range (dependentColumnMap (r := r) j) := by
    intro B hB
    obtain ⟨j, p, hp⟩ := exists_dependentColumnMap_of_rank_lt B hB
    exact mem_iUnion.mpr ⟨j, p, hp⟩
  refine (dimH_mono hsub).trans ?_
  rw [dimH_iUnion]
  apply iSup_le
  intro j
  simpa only [finrank_rankParameters] using
    ((contDiff_dependentColumnMap (r := r) j).differentiable (by simp)).dimH_range_le

/-- Adding free jet coordinates preserves the codimension bound. -/
theorem dimH_free_rankDeficient_le (G : Type*) [NormedAddCommGroup G] [NormedSpace ℝ G]
    [FiniteDimensional ℝ G] (r d : ℕ) :
    dimH {v : G × (Fin r → Fin (d+1) → ℝ) | (Matrix.of v.2).rank < d+1} ≤
      ↑(Module.finrank ℝ G + (r+1)*d : ℕ) := by
  let T := fun (j : Fin (d+1)) (u : G × RankParameters r d) => (u.1, dependentColumnMap j u.2)
  have hsub : {v : G × (Fin r → Fin (d+1) → ℝ) | (Matrix.of v.2).rank < d+1} ⊆
      ⋃ j : Fin (d+1), range (T j) := by
    rintro ⟨g, B⟩ hB
    obtain ⟨j, p, hp⟩ := exists_dependentColumnMap_of_rank_lt B hB
    exact mem_iUnion.mpr ⟨j, (g,p), Prod.ext rfl hp⟩
  refine (dimH_mono hsub).trans ?_
  rw [dimH_iUnion]
  apply iSup_le
  intro j
  have h : ContDiff ℝ ∞ (T j) :=
    contDiff_fst.prodMk ((contDiff_dependentColumnMap j).comp contDiff_snd)
  have hdim : Module.finrank ℝ (G × RankParameters r d) = Module.finrank ℝ G + (r+1)*d :=
    (Module.finrank_prod (R := ℝ) (M := G) (M' := RankParameters r d)).trans (congrArg _ (finrank_rankParameters r d))
  exact (h.differentiable (by simp)).dimH_range_le.trans_eq (congrArg _ hdim)

end GenericRigidity.Exceptional
