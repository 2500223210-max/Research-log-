module

public import GenericRigidity.Topology.ChartCover
public import GenericRigidity.Topology.Defs

/-! # Chart tests obtained by discarding the empty blocks of a compact chart cover -/

@[expose] public section

open Set GenericRigidity.Whitney

namespace GenericRigidity.Gluing

variable {ι E M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] (C : CompactChartCover ι E M)

/-- An interior point supplies its own witness of block nonemptiness. -/
theorem exists_nonempty_block_interior (x : M) :
    ∃ i : {i // (C.block i).Nonempty}, x ∈ interior (C.block i.val) := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp (C.interiors_cover.symm ▸ (mem_univ x))
  exact ⟨⟨i, x, interior_subset hi⟩, hi⟩

/-- Restrict every field of the original cover to its nonempty compact blocks. -/
def nonemptyChartCover : CompactChartCover {i // (C.block i).Nonempty} E M where
  chart i := C.chart i.val
  compatible i := C.compatible i.val
  block i := C.block i.val
  compact_block i := C.compact_block i.val
  outer i := C.outer i.val
  open_outer i := C.open_outer i.val
  block_subset_outer i := C.block_subset_outer i.val
  compact_closure_outer i := C.compact_closure_outer i.val
  closure_outer_subset_source i := C.closure_outer_subset_source i.val
  locallyFinite_outer := C.locallyFinite_outer.comp_injective Subtype.val_injective
  interiors_cover := eq_univ_of_forall fun x => mem_iUnion.mpr (exists_nonempty_block_interior C x)

@[simp] theorem nonemptyChartCover_chart (i : {i // (C.block i).Nonempty}) :
    (nonemptyChartCover C).chart i = C.chart i.val := rfl

@[simp] theorem nonemptyChartCover_block (i : {i // (C.block i).Nonempty}) :
    (nonemptyChartCover C).block i = C.block i.val := rfl

@[simp] theorem nonemptyChartCover_outer (i : {i // (C.block i).Nonempty}) :
    (nonemptyChartCover C).outer i = C.outer i.val := rfl

theorem countable_nonemptyChartCover_index [Countable ι] :
    Countable {i // (C.block i).Nonempty} := inferInstance

/-- Radius-one chart test with precisely the indexed block as its carrier. -/
def nonemptyChartTest (i : {i // (C.block i).Nonempty}) : ChartTest E M where
  chart := C.chart i.val
  compatible := C.compatible i.val
  carrier := C.block i.val
  isCompact := C.compact_block i.val
  nonempty := i.property
  subset_source := C.block_subset_source i.val
  radius := 1
  radius_pos := zero_lt_one

@[simp] theorem nonemptyChartTest_chart (i : {i // (C.block i).Nonempty}) :
    (nonemptyChartTest C i).chart = C.chart i.val := rfl

@[simp] theorem nonemptyChartTest_carrier (i : {i // (C.block i).Nonempty}) :
    (nonemptyChartTest C i).carrier = C.block i.val := rfl

@[simp] theorem nonemptyChartTest_radius (i : {i // (C.block i).Nonempty}) :
    (nonemptyChartTest C i).radius = 1 := rfl

theorem nonemptyChartTest_interiors_cover (x : M) :
    ∃ i, x ∈ interior (nonemptyChartTest C i).carrier :=
  exists_nonempty_block_interior C x

theorem nonemptyChartTest_locallyFinite : LocallyFinite (fun i => (nonemptyChartTest C i).carrier) :=
  (nonemptyChartCover C).locallyFinite_block

end GenericRigidity.Gluing
