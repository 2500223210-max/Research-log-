module

public import GenericRigidity.Exceptional.RankDimension

public section

namespace GenericRigidity.Exceptional

open Set MeasureTheory MeasureTheory.Measure Module
open scoped MeasureTheory ENNReal

universe u v

/-- A set covered by countably many differentiable coordinate images of
dimension at most a specified bound. Each image lies in the set. -/
structure CountableDifferentiableCover (F : Type u) [NormedAddCommGroup F]
    [NormedSpace ℝ F] (d : ℕ) (s : Set F) where
  index : Type v
  countable : Countable index
  dim : index → ℕ
  dim_le : ∀ i, dim i ≤ d
  domain : (i : index) → Set (Fin (dim i) → ℝ)
  chart : (i : index) → (Fin (dim i) → ℝ) → F
  differentiableOn_chart : ∀ i, DifferentiableOn ℝ (chart i) (domain i)
  mapsTo : ∀ i, MapsTo (chart i) (domain i) s
  covers : s ⊆ ⋃ i, chart i '' domain i

namespace CountableDifferentiableCover

variable {F : Type u} [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {d : ℕ} {s t : Set F}

/-- The empty set admits such a cover in every dimension. -/
def empty (F : Type u) [NormedAddCommGroup F] [NormedSpace ℝ F] (d : ℕ) :
    CountableDifferentiableCover.{u,v} F d ∅ where
  index := PEmpty
  countable := inferInstance
  dim := PEmpty.elim
  dim_le := fun i => i.elim
  domain := fun i => i.elim
  chart := fun i => i.elim
  differentiableOn_chart := fun i => i.elim
  mapsTo := fun i => i.elim
  covers := empty_subset _

/-- Restrict the parameter domains to take a cover of an arbitrary subset. -/
def restrict (c : CountableDifferentiableCover.{u,v} F d t) (hst : s ⊆ t) :
    CountableDifferentiableCover.{u,v} F d s where
  index := c.index
  countable := c.countable
  dim := c.dim
  dim_le := c.dim_le
  domain i := c.domain i ∩ c.chart i ⁻¹' s
  chart := c.chart
  differentiableOn_chart i := (c.differentiableOn_chart i).mono inter_subset_left
  mapsTo := fun _ _ hx => hx.2
  covers := by
    intro x hx
    obtain ⟨i, y, hy, hyx⟩ := mem_iUnion.mp (c.covers (hst hx))
    exact mem_iUnion.mpr ⟨i, ⟨y, ⟨hy, by simpa [hyx] using hx⟩, hyx⟩⟩

/-- Join the parameter families for two sets without increasing the
dimension bound. -/
def union (a : CountableDifferentiableCover.{u,v} F d s)
    (b : CountableDifferentiableCover.{u,v} F d t) :
    CountableDifferentiableCover.{u,v} F d (s ∪ t) := by
  letI := a.countable
  letI := b.countable
  refine
    { index := a.index ⊕ b.index
      countable := inferInstance
      dim := Sum.elim a.dim b.dim
      dim_le := fun i => match i with
        | .inl j => a.dim_le j
        | .inr j => b.dim_le j
      domain := fun i => match i with
        | .inl j => a.domain j
        | .inr j => b.domain j
      chart := fun i => match i with
        | .inl j => a.chart j
        | .inr j => b.chart j
      differentiableOn_chart := ?_
      mapsTo := ?_
      covers := ?_ }
  · rintro (i | i)
    · exact a.differentiableOn_chart i
    · exact b.differentiableOn_chart i
  · rintro (i | i) x hx
    · exact Or.inl (a.mapsTo i hx)
    · exact Or.inr (b.mapsTo i hx)
  · intro x hx
    rcases hx with hx | hx
    · obtain ⟨i, y, hy, hxy⟩ := mem_iUnion.mp (a.covers hx)
      exact mem_iUnion.mpr ⟨Sum.inl i, ⟨y, hy, hxy⟩⟩
    · obtain ⟨i, y, hy, hxy⟩ := mem_iUnion.mp (b.covers hx)
      exact mem_iUnion.mpr ⟨Sum.inr i, ⟨y, hy, hxy⟩⟩

/-- A finite union retains the same bound as its members. -/
theorem exists_biUnion_finset {I : Type*} (t : Finset I) (B : I → Set F)
    (h : ∀ i ∈ t, Nonempty (CountableDifferentiableCover.{u,v} F d (B i))) :
    Nonempty (CountableDifferentiableCover.{u,v} F d (⋃ i ∈ t, B i)) := by
  classical
  induction t using Finset.induction_on with
  | empty => simpa using (show Nonempty _ from ⟨empty F d⟩)
  | @insert i t hi ih =>
    obtain ⟨ci⟩ := h i (Finset.mem_insert_self i t)
    obtain ⟨ct⟩ := ih (fun j hj => h j (Finset.mem_insert_of_mem hj))
    rw [Finset.set_biUnion_insert]
    exact ⟨ci.union ct⟩

/-- A continuous linear map sends a differentiable chart family to a chart
family of the same dimension. -/
def image {G : Type*} [NormedAddCommGroup G] [NormedSpace ℝ G]
    (L : F →L[ℝ] G) (c : CountableDifferentiableCover.{u,v} F d s) :
    CountableDifferentiableCover G d (L '' s) where
  index := c.index
  countable := c.countable
  dim := c.dim
  dim_le := c.dim_le
  domain := c.domain
  chart i := L ∘ c.chart i
  differentiableOn_chart i := L.differentiable.comp_differentiableOn (c.differentiableOn_chart i)
  mapsTo := fun i x hx => ⟨c.chart i x, c.mapsTo i hx, rfl⟩
  covers := by
    rintro x ⟨y, hy, rfl⟩
    obtain ⟨i, z, hz, hzy⟩ := mem_iUnion.mp (c.covers hy)
    exact mem_iUnion.mpr ⟨i, z, hz, congrArg L hzy⟩

theorem dimH_le (c : CountableDifferentiableCover.{u,v} F d s) :
    dimH s ≤ d := by
  letI := c.countable
  apply GenericRigidity.dimH_le_of_countable_differentiableOn_cover
    c.chart c.domain c.differentiableOn_chart _ c.covers
  intro i
  simpa [Module.finrank_pi_fintype] using c.dim_le i

end CountableDifferentiableCover

end GenericRigidity.Exceptional
