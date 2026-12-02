module

public import GenericRigidity.Exceptional.RankDimension
public import GenericRigidity.Exceptional.RankCharts

public section

namespace GenericRigidity

open MeasureTheory MeasureTheory.Measure Set Module
open scoped MeasureTheory ENNReal

variable {ι : Type*} [Countable ι]
variable {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)]
  [∀ i, NormedSpace ℝ (E i)] [∀ i, FiniteDimensional ℝ (E i)]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Taking the product with a finite-dimensional free-coordinate space adds
its dimension to the bound supplied by a differentiable cover. -/
theorem dimH_prod_univ_le_of_countable_differentiable_cover
    {K : Type*} [NormedAddCommGroup K] [NormedSpace ℝ K] [FiniteDimensional ℝ K]
    {s : Set F} {d : ℕ} (f : ∀ i, E i → F)
    (hf : ∀ i, Differentiable ℝ (f i))
    (hd : ∀ i, finrank ℝ (E i) ≤ d)
    (hcover : s ⊆ ⋃ i, range (f i)) :
    dimH (s ×ˢ (univ : Set K)) ≤ d + (finrank ℝ K : ℝ≥0∞) := by
  rw [← Nat.cast_add]
  refine dimH_le_of_countable_differentiable_cover
    (fun i (z : E i × K) => (f i z.1, z.2))
    (fun i => ((hf i).comp differentiable_fst).prodMk differentiable_snd)
    (fun i => by rw [Module.finrank_prod]; exact Nat.add_le_add_right (hd i) _) ?_
  rintro ⟨y, z⟩ hyz
  obtain ⟨i, a, ha⟩ := mem_iUnion.mp (hcover hyz.1)
  exact mem_iUnion.mpr ⟨i, ⟨(a, z), by simp [ha]⟩⟩


section RectangularMatrices

variable {rows cols : Type*} [Fintype rows] [Fintype cols] [DecidableEq cols]

/-- Matrices that fail the row-span condition lie in the finite union of
charts obtained by fixing a nonzero entry of an annihilating covector. -/
theorem dimH_rankDeficient_rows_le :
    dimH {A : rows → cols → ℝ | Submodule.span ℝ (range (Matrix.row A)) ≠ ⊤} ≤
      ((Fintype.card rows * (Fintype.card cols - 1) +
        (Fintype.card cols - 1) : ℕ) : ℝ≥0∞) := by
  refine dimH_le_of_countable_differentiable_cover
    (fun pivot (p : RankChartParameters rows pivot) i j => rankChart pivot p i j)
    (fun pivot => (contDiff_rankChart (rows := rows) pivot).differentiable (by simp))
    (fun pivot => (finrank_rankChartParameters (rows := rows) pivot).le) ?_
  exact (rankDeficient_eq_iUnion_range_rankChart (rows := rows) (cols := cols)).le

/-- The ambient matrix dimension minus the dimension of the parameter charts
is the codimension bound used for the full row-span condition. -/
theorem rankChart_dimension_sub (m q : ℕ) (hq : 0 < q) :
    m * q - (m * (q - 1) + (q - 1)) = m + 1 - q := by
  cases q with
  | zero => omega
  | succ q =>
    simp only [Nat.succ_eq_add_one, Nat.add_sub_cancel, Nat.mul_add, Nat.mul_one]
    omega

end RectangularMatrices

end GenericRigidity
