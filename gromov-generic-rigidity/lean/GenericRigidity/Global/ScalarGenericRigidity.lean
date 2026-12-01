module

public import GenericRigidity.Global.ScalarJetOpenness
public import GenericRigidity.Global.ScalarJetInvariance
public import GenericRigidity.Jets.ScalarSupportedAvoidance
public import GenericRigidity.Statement

/-! The scalar target case in the prescribed strong Whitney topology,
assembled from genuine quadratic parameter avoidance and locally finite support. -/

@[expose] public noncomputable section
namespace GenericRigidity

open Set Filter Whitney Jets.ScalarCriticalJet ScalarJetOpenness
open scoped Manifold ContDiff Topology

local notation "V" n:max => EuclideanSpace ℝ (Fin n)
variable {n : ℕ} {M : Type*} [TopologicalSpace M] [ChartedSpace (V n) M]
  [IsManifold 𝓘(ℝ,V n) ∞ M] [T2Space M] [SecondCountableTopology M]
local notation "S" => C^∞⟮𝓘(ℝ,V n), M; 𝓘(ℝ,V 1), V 1⟯

/-- On any countable compact chart cover the actual scalar first/second
derivative condition defines a strongly open dense set. -/
theorem isOpen_dense_scalar_chart_cover {ι : Type*} [Countable ι]
    (hn : 2 ≤ n) (C : CompactChartCover ι (V n) M) :
    (strongTopology (V n) M (V 1)).IsOpen
      {f : S | ∀ i, ∀ x ∈ C.block i, chartScalarJet f (C.chart i) x ∉ critical n 2} ∧
    @Dense S (strongTopology (V n) M (V 1))
      {f : S | ∀ i, ∀ x ∈ C.block i, chartScalarJet f (C.chart i) x ∉ critical n 2} := by
  let _ := strongTopology (V n) M (V 1)
  let A : Set (V n × DerivativeTuple (V n) (V 1) 2) :=
    {p | tupleJet n p.2 ∉ critical n 2}
  have hA : IsOpen A := (isClosed_scalarCriticalJet n 2).isOpen_compl.preimage
    ((continuous_tupleJet n).comp continuous_snd)
  have he (f : S) (i : ι) (x : M) (hx : x ∈ C.block i) :
      derivativesInChart (C.chart i) 2 f x ∈ A ↔
        chartScalarJet f (C.chart i) x ∉ critical n 2 := by
    change tupleJet n (derivativesInChart (C.chart i) 2 f x).2 ∉ critical n 2 ↔ _
    rw [tupleJet_derivativesInChart f (C.chart i) (C.compatible i) (C.block_subset_source i hx)]
  have hl (i : ι) (f : S) : f ∈ closure {g : S |
      MapsTo (derivativesInChart (C.chart i) 2 g) (C.block i) A ∧
      EqOn (g : M → V 1) f (C.outer i)ᶜ} := by
    have hsub : {g : S | (∀ x ∈ C.block i,
        chartScalarJet g (C.chart i) x ∉ critical n 2) ∧ EqOn (g : M → V 1) f (C.outer i)ᶜ} ⊆
        {g : S | MapsTo (derivativesInChart (C.chart i) 2 g) (C.block i) A ∧
          EqOn (g : M → V 1) f (C.outer i)ᶜ} := by
      intro g hg
      exact ⟨fun x hx => (he g i x hx).mpr (hg.1 x hx),hg.2⟩
    exact (closure_mono hsub) (Jets.ScalarSupportedAvoidance.mem_closure_supported hn C i f)
  have ho := C.isOpen_dense_derivativesInChart_of_local 2 (fun _ => A) (fun _ => hA) hl
  have hset : {f : S | ∀ i, MapsTo (derivativesInChart (C.chart i) 2 f) (C.block i) A} =
      {f : S | ∀ i, ∀ x ∈ C.block i, chartScalarJet f (C.chart i) x ∉ critical n 2} := by
    ext f
    constructor
    · intro hf i x hx
      exact (he f i x hx).mp (hf i hx)
    · intro hf i x hx
      exact (he f i x hx).mpr (hf i x hx)
  simpa only [hset] using ho

/-- The complete main specification for target dimension one. All source
hypotheses and the unrestricted comparison-map quantifier are inherited unchanged. -/
theorem genericMetricRigidity_scalar [PreconnectedSpace M] : GenericMetricRigidity n 1 M := by
  let _ := strongTopology (V n) M (V 1)
  intro hn _ _
  obtain ⟨ι,hι,⟨C⟩⟩ := exists_countable_compactChartCover (E := V n) (M := M)
  let _ := hι
  obtain ⟨ho,hd⟩ := isOpen_dense_scalar_chart_cover hn C
  refine ⟨_,ho,hd,?_⟩
  intro f hf g hgf
  apply euclideanScalar_motion_of_chartJet_avoidance f g hgf
  apply chartAt_avoids_scalarCritical_of_cover f C.chart C.compatible
  intro x
  have hx : x ∈ ⋃ i, interior (C.block i) := by rw [C.interiors_cover]; trivial
  obtain ⟨i,hi⟩ := mem_iUnion.mp hx
  have hi' := interior_subset hi
  exact ⟨i,C.block_subset_source i hi',hf i x hi'⟩

end GenericRigidity
