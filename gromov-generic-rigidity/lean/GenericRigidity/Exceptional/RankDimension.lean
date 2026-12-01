module

public import Mathlib.Topology.MetricSpace.HausdorffDimension
public import GenericRigidity.Exceptional.RankCharts

public section

/-!
# Dimension bounds from differentiable parametrizations

A countable union of differentiable images has Hausdorff dimension bounded by
the supremum of the parameter dimensions. In the finite-parameter avoidance
argument one can cover bad pairs of source points and parameters by such
images, then project to the parameter space.
-/

namespace GenericRigidity

open MeasureTheory MeasureTheory.Measure Set Module
open scoped MeasureTheory ENNReal

variable {ι : Type*} [Countable ι]
variable {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)]
  [∀ i, NormedSpace ℝ (E i)] [∀ i, FiniteDimensional ℝ (E i)]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A uniform dimension bound for countably many differentiable parameter
spaces also bounds every subset of their joint image. -/
theorem dimH_le_of_countable_differentiable_cover
    {s : Set F} {d : ℕ} (f : ∀ i, E i → F)
    (hf : ∀ i, Differentiable ℝ (f i))
    (hd : ∀ i, finrank ℝ (E i) ≤ d)
    (hcover : s ⊆ ⋃ i, range (f i)) :
    dimH s ≤ d := by
  refine (dimH_mono hcover).trans ?_
  rw [dimH_iUnion]
  exact iSup_le fun i => (Differentiable.dimH_range_le (hf i)).trans (by exact_mod_cast hd i)

/-- A closed subset with such a cover of smaller dimension than the ambient
space has open dense complement. -/
theorem isOpen_dense_compl_of_countable_differentiable_cover [FiniteDimensional ℝ F]
    {s : Set F} {d : ℕ} (f : ∀ i, E i → F)
    (hf : ∀ i, Differentiable ℝ (f i))
    (hd : ∀ i, finrank ℝ (E i) ≤ d)
    (hcover : s ⊆ ⋃ i, range (f i))
    (hs : IsClosed s) (hlt : d < finrank ℝ F) :
    IsOpen sᶜ ∧ Dense sᶜ := by
  refine ⟨hs.isOpen_compl, dense_compl_of_dimH_lt_finrank ?_⟩
  exact (dimH_le_of_countable_differentiable_cover f hf hd hcover).trans_lt
    (by exact_mod_cast hlt)

/-- If the bad incidences are covered by countably many differentiable images,
the same dimension bound holds for the parameters admitting a bad incidence. -/
theorem dimH_image_snd_le_of_countable_differentiable_cover
    {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    {s : Set (X × F)} {d : ℕ} (f : ∀ i, E i → X × F)
    (hf : ∀ i, Differentiable ℝ (f i))
    (hd : ∀ i, finrank ℝ (E i) ≤ d)
    (hcover : s ⊆ ⋃ i, range (f i)) :
    dimH (Prod.snd '' s) ≤ d := by
  refine dimH_le_of_countable_differentiable_cover
    (fun i => Prod.snd ∘ f i) (fun i => differentiable_snd.comp (hf i)) hd ?_
  rintro _ ⟨z, hz, rfl⟩
  obtain ⟨i, p, rfl⟩ := mem_iUnion.mp (hcover hz)
  exact mem_iUnion.mpr ⟨i, ⟨p, rfl⟩⟩



/-- The countable cover also works with parameters restricted to arbitrary
subsets. This allows the use of smooth charts with open domains. -/
theorem dimH_le_of_countable_differentiableOn_cover
    {s : Set F} {d : ℕ} (f : ∀ i, E i → F) (u : ∀ i, Set (E i))
    (hf : ∀ i, DifferentiableOn ℝ (f i) (u i))
    (hd : ∀ i, finrank ℝ (E i) ≤ d)
    (hcover : s ⊆ ⋃ i, f i '' u i) :
    dimH s ≤ d := by
  refine (dimH_mono hcover).trans ?_
  rw [dimH_iUnion]
  refine iSup_le fun i => (DifferentiableOn.dimH_image_le (hf i)).trans ?_
  exact (dimH_mono (subset_univ (u i))).trans
    ((Real.dimH_univ_eq_finrank (E i)).trans_le (by exact_mod_cast hd i))

/-- Fix a family of jets parameterized by a finite-dimensional perturbation
space. If one can recover the parameter differentiably from the base point and
its jet, and the bad jets have sufficiently small differentiable
parametrizations, parameters avoiding all bad incidences are dense. -/
theorem dense_avoiding_of_parameter_recovery [FiniteDimensional ℝ F]
    {X J : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [FiniteDimensional ℝ X]
    [NormedAddCommGroup J] [NormedSpace ℝ J]
    (jet : X → F → J) (recover : X × J → F) (u : Set X) (B : Set J)
    (hrec : ∀ x ∈ u, ∀ a, recover (x, jet x a) = a)
    (hreg : DifferentiableOn ℝ recover (u ×ˢ B))
    (f : ∀ i, E i → J) (v : ∀ i, Set (E i))
    (hf : ∀ i, DifferentiableOn ℝ (f i) (v i))
    (hmem : ∀ i, MapsTo (f i) (v i) B)
    (hcover : B ⊆ ⋃ i, f i '' v i)
    {d : ℕ} (hdim : ∀ i, finrank ℝ X + finrank ℝ (E i) ≤ d)
    (hlt : d < finrank ℝ F) :
    Dense {a : F | ∀ x ∈ u, jet x a ∉ B} := by
  let bad : Set F := {a | ∃ x ∈ u, jet x a ∈ B}
  have hbound : dimH bad ≤ d := by
    let graph : ∀ i, X × E i → X × J := fun i z => (z.1, f i z.2)
    refine dimH_le_of_countable_differentiableOn_cover
      (fun i => recover ∘ graph i) (fun i => u ×ˢ v i) ?_ ?_ ?_
    · intro i
      apply hreg.comp
      · exact differentiable_fst.differentiableOn.prodMk
          ((hf i).comp differentiable_snd.differentiableOn fun _ hz => hz.2)
      · intro z hz
        exact ⟨hz.1, hmem i hz.2⟩
    · intro i
      simpa only [Module.finrank_prod] using hdim i
    · intro a ha
      obtain ⟨x, hx, hbad⟩ := ha
      obtain ⟨i, t, ht, hjet⟩ := mem_iUnion.mp (hcover hbad)
      exact mem_iUnion.mpr ⟨i, (x, t), ⟨hx, ht⟩, by
        change recover (x, f i t) = a
        rw [hjet, hrec x hx a]⟩
  have hlt' : (d : ℝ≥0∞) < finrank ℝ F := by exact_mod_cast hlt
  convert dense_compl_of_dimH_lt_finrank (hbound.trans_lt hlt') using 1
  ext a
  simp [bad]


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
    (fun i z : E i × K => (f i z.1, z.2))
    (fun i => ((hf i).comp differentiable_fst).prodMk differentiable_snd)
    (fun i => by rw [Module.finrank_prod]; exact Nat.add_le_add_right (hd i) _) ?_
  rintro ⟨y, z⟩ hyz
  obtain ⟨i, a, ha⟩ := mem_iUnion.mp (hcover hyz.1)
  exact mem_iUnion.mpr ⟨i, ⟨(a, z), by simp [ha]⟩⟩


section RectangularMatrices

open scoped Matrix.Norms.Elementwise

variable {rows cols : Type*} [Fintype rows] [Fintype cols] [DecidableEq cols]

/-- Matrices that fail the row-span condition lie in the finite union of
charts obtained by fixing a nonzero entry of an annihilating covector. -/
theorem dimH_rankDeficient_rows_le :
    dimH {A : Matrix rows cols ℝ | Submodule.span ℝ (range A.row) ≠ ⊤} ≤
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
