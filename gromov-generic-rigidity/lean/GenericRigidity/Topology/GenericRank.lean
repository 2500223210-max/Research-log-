module

public import GenericRigidity.Exceptional.RankCharts
public import GenericRigidity.Jets.RankCover
public import GenericRigidity.Topology.BlockAvoidance

/-! # Strongly generic spanning by first and second chart derivatives -/

@[expose] public section

open Set Filter
open scoped ContDiff Manifold Topology

namespace GenericRigidity.Whitney

private theorem isOpen_spanning_families {T F I : Type*} [TopologicalSpace T]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (v : I → T → F) (hv : ∀ i, Continuous (v i)) :
    IsOpen {t | Submodule.span ℝ (range fun i => v i t) = ⊤} := by
  classical
  apply isOpen_iff_mem_nhds.mpr
  intro t ht
  obtain ⟨κ,pick,_,hs,hi⟩ := exists_linearIndependent' ℝ (fun i => v i t)
  let b : Module.Basis κ ℝ F := Module.Basis.mk hi (by rw [hs, ht])
  let : Fintype κ := FiniteDimensional.fintypeBasisIndex b
  have hc : Continuous (fun y j => v (pick j) y) := continuous_pi fun j => hv (pick j)
  filter_upwards [hc.continuousAt.preimage_mem_nhds hi.eventually] with y hy
  have hsel := hy.span_eq_top_of_card_eq_finrank' (Module.finrank_eq_card_basis b).symm
  apply top_unique
  rw [← hsel]
  apply Submodule.span_mono
  rintro _ ⟨j,rfl⟩
  exact ⟨pick j, rfl⟩

variable {E F M ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [TopologicalSpace M] [ChartedSpace E M]

private def tupleColumn (p : E × DerivativeTuple E F 2) : E ⊕ (E × E) → F
  | .inl v => p.2 1 (fun _ => v)
  | .inr (v,w) => p.2 2 ![v,w]

private theorem continuous_tupleColumn (a : E ⊕ (E × E)) :
    Continuous (fun p : E × DerivativeTuple E F 2 => tupleColumn p a) := by
  cases a with
  | inl v =>
    exact (ContinuousMultilinearMap.apply ℝ (fun _ : Fin 1 => E) F (fun _ => v)).continuous.comp
      ((continuous_apply (1 : Fin 3)).comp continuous_snd)
  | inr p =>
    exact (ContinuousMultilinearMap.apply ℝ (fun _ : Fin 2 => E) F ![p.1,p.2]).continuous.comp
      ((continuous_apply (2 : Fin 3)).comp continuous_snd)

private theorem tupleColumn_inChart (e : OpenPartialHomeomorph M E)
    (f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯) (x : M) (a : E ⊕ (E × E)) :
    tupleColumn (derivativesInChart e 2 f x) a = Gluing.derivativeColumnsInChart e f a x := by
  cases a with
  | inl v => simp [tupleColumn, derivativesInChart, Gluing.derivativeColumnsInChart, Function.comp_def]
  | inr p => simp [tupleColumn, derivativesInChart, Gluing.derivativeColumnsInChart, iteratedFDeriv_two_apply,
      Function.comp_def]

/-- Requiring all first and second directional derivatives together to span on every block is strongly open. -/
theorem CompactChartCover.isOpen_derivativeColumns_spanning [FiniteDimensional ℝ F]
    (C : CompactChartCover ι E M) :
    (strongTopology E M F).IsOpen {f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯ | ∀ i, ∀ x ∈ C.block i,
      Submodule.span ℝ (range fun a => Gluing.derivativeColumnsInChart (C.chart i) f a x) = ⊤} := by
  let U := {p : E × DerivativeTuple E F 2 | Submodule.span ℝ (range (tupleColumn p)) = ⊤}
  have hU : IsOpen U := isOpen_spanning_families _ fun a => continuous_tupleColumn a
  have h := isOpen_derivativesInChart_strong 2 C.chart C.compatible C.block C.compact_block
    C.block_subset_source C.locallyFinite_block (fun _ => U) (fun _ => hU)
  convert h using 1
  ext f
  simp only [mem_ofPred_eq, MapsTo, U, ← tupleColumn_inChart]

/-- For any admissible target dimension the rank-deficient jets have explicit
polynomial matrix charts with all higher and unused coordinates free. -/
theorem rankDeficientJets_cover {n q r : ℕ} (hr : 2 ≤ r) (hq : q ≤ n * (n + 1) / 2) :
    ∃ ψ : ∀ j : Fin q, RankChartParameters (Jets.FirstSecondIndex n r) j ×
        Jets.OtherCoordinates n q r → Jets.OrdinaryJet n q r,
      (∀ j, Differentiable ℝ (ψ j)) ∧
      (Jets.rankDeficientJets n q r ⊆ ⋃ j, range (ψ j)) ∧
      ∀ j : Fin q, n + Module.finrank ℝ
        (RankChartParameters (Jets.FirstSecondIndex n r) j × Jets.OtherCoordinates n q r) <
        Module.finrank ℝ (Jets.OrdinaryJet n q r) := by
  let R := Jets.FirstSecondIndex n r
  let Z := {A : Jets.RankCoordinates n q r | Matrix.rank A < q}
  let φ (j : Fin q) (v : RankChartParameters R j) (i : R) (a : Fin q) := rankChart j v i a
  have hφ (j : Fin q) : Differentiable ℝ (φ j) := (contDiff_rankChart j).differentiable (by simp)
  have hc : Z ⊆ ⋃ j, φ j '' univ := by
    intro A hA
    obtain ⟨j,v,hv⟩ := (rank_lt_iff_exists_rankChart A).mp (by simpa [Z] using hA)
    exact mem_iUnion.mpr ⟨j, v, mem_univ _, hv⟩
  have hd (j : Fin q) : n + Module.finrank ℝ (RankChartParameters R j) <
      Module.finrank ℝ (Jets.RankCoordinates n q r) := by
    have hpos := j.isLt
    have hcard := Jets.card_firstSecondIndex (n := n) hr
    have hmul : Fintype.card R * q = Fintype.card R * (q - 1) + Fintype.card R := by
      conv_lhs => rw [show q = q - 1 + 1 by omega]
      ring
    rw [finrank_rankChartParameters]
    simp [Jets.RankCoordinates, Module.finrank_pi_fintype]
    change n + (Fintype.card R * (q - 1) + (q - 1)) < Fintype.card R * q
    change Fintype.card R = _ at hcard
    omega
  obtain ⟨ψ,hψ,hcover,hdim⟩ := Jets.lift_rankCoordinates_cover Z (fun _ => univ) φ
    (fun j => (hφ j).differentiableOn) hc hd
  exact ⟨ψ, by simpa only [univ_prod_univ, differentiableOn_univ] using hψ,
    by
      intro u hu
      simpa only [univ_prod_univ, image_univ] using hcover (show _ from hu), hdim⟩

/-- In particular, the actual chart derivative columns on every block span the target
for a strongly open dense set of all smooth maps. -/
theorem CompactChartCover.isOpen_dense_derivativeColumns_spanning
    [Countable ι] [FiniteDimensional ℝ E] [T2Space M] [SecondCountableTopology M]
    [IsManifold 𝓘(ℝ,E) ∞ M] {n q : ℕ}
    (C : CompactChartCover ι E M) (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : F ≃L[ℝ] (Fin q → ℝ))
    (hq : q ≤ n * (n + 1) / 2) :
    let O := {f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯ | ∀ i, ∀ x ∈ C.block i,
      Submodule.span ℝ (range fun a => Gluing.derivativeColumnsInChart (C.chart i) f a x) = ⊤}
    (strongTopology E M F).IsOpen O ∧ @Dense _ (strongTopology E M F) O := by
  let := strongTopology E M F
  let : FiniteDimensional ℝ F := FiniteDimensional.of_injective Y.toLinearMap Y.injective
  obtain ⟨ψ,hψ,hc,hd⟩ := rankDeficientJets_cover (r := 2) le_rfl hq
  have ha := C.isOpen_dense_avoiding_parametrized_fibers X Y (fun _ => Jets.rankDeficientJets n q 2)
    (fun _ => Jets.isClosed_rankDeficientJets _ _ _) (fun _ _ => univ) (fun _ => ψ)
    (fun _ j => (hψ j).differentiableOn) (fun _ => by simpa only [image_univ] using hc) (fun _ => hd)
  refine ⟨C.isOpen_derivativeColumns_spanning, ha.2.mono ?_⟩
  intro f hf i x hx
  exact Jets.derivativeColumnsInChart_span_of_jet_rank X Y _ (C.compatible i) f
    (C.block_subset_source i hx) 2 (Jets.firstSecondRows_rank_eq_of_not_mem (hf i x hx))

end GenericRigidity.Whitney
