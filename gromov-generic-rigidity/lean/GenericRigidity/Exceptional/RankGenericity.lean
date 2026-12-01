module

public import GenericRigidity.Exceptional.JetRankCodimension
public import GenericRigidity.Exceptional.Rank
public import GenericRigidity.Jets.SmoothJet
public import GenericRigidity.Topology.TaylorTranslation
public import GenericRigidity.Topology.TaylorPerturbation
public import GenericRigidity.Topology.OrdinaryJets
public import GenericRigidity.Topology.LocallyFiniteApproximation

/-!
# Avoiding rank-deficient jets by Taylor perturbations

An incidence in a rank chart recovers its Taylor parameter by subtracting the
base jet and translating back to the origin. These incidence charts have
dimension strictly smaller than the full Taylor parameter space.
-/

@[expose] public section

namespace GenericRigidity.Whitney

open Set Jets Module Filter
open scoped Manifold ContDiff ENNReal Topology

variable {n q s : ℕ}

set_option maxHeartbeats 800000 in
/-- On a coordinate subset, perturbation parameters whose translated jets
have full derivative row span at every base point form a dense set. -/
theorem dense_taylorParameters_avoid_rankDeficientJets
    (hs : 2 ≤ s) (hq : 0 < q) (hcodim : n < Fintype.card (DerivativeRows n) + 1 - q)
    (K : Set (Fin n → ℝ)) (base : (Fin n → ℝ) → OrdinaryJet n q s)
    (hbase : DifferentiableOn ℝ base K) :
    Dense {u : OrdinaryJet n q s | ∀ x ∈ K, base x + translateJet x u ∉
      rankDeficientJets (n := n) q hs} := by
  let D : ℕ := finrank ℝ (OrdinaryJet n q s)
  let codim : ℕ := Fintype.card (DerivativeRows n) + 1 - q
  let B := rankDeficientJets (n := n) q hs
  let V := K ×ˢ B
  let shift (z : (Fin n → ℝ) × OrdinaryJet n q s) := translateJet z.1 z.2
  let input (z : (Fin n → ℝ) × OrdinaryJet n q s) := (-z.1, z.2 - base z.1)
  let recover := shift ∘ input
  have hsize : q ≤ Fintype.card (DerivativeRows n) + 1 := by omega
  have hshift : Differentiable ℝ shift := (contDiff_translateJet n q s).differentiable (by simp)
  have hbase' : DifferentiableOn ℝ (base ∘ Prod.fst) V :=
    hbase.comp differentiable_fst.differentiableOn (fun _ hz => hz.1)
  have hinput : DifferentiableOn ℝ input V :=
    differentiable_fst.neg.differentiableOn.prodMk
      (differentiable_snd.differentiableOn.sub hbase')
  have hreg : DifferentiableOn ℝ recover V := hshift.comp_differentiableOn hinput
  have hparam (pivot : Fin q) :
      finrank ℝ (Fin n → ℝ) + finrank ℝ (JetRankChartParameters (n := n) hs pivot) ≤
        n + (D - codim) := by
    rw [finrank_jetRankChartParameters_eq_codimension hs pivot hsize,
      Module.finrank_pi, Fintype.card_fin]
  have hlarge : n + (D - codim) < D := by
    have hrows : Fintype.card (DerivativeRows n) ≤ D := by
      dsimp only [D]
      rw [finrank_ordinaryJet_eq_rows_add_free (n := n) hs]
      exact (Nat.le_mul_of_pos_right _ hq).trans (Nat.le_add_right _ _)
    dsimp only [codim]
    omega
  have hcover : B = ⋃ pivot : Fin q, Set.range (jetRankChart hs pivot) :=
    rankDeficientJets_eq_iUnion_range_jetRankChart hs
  refine dense_avoiding_of_parameter_recovery (fun x a => base x + translateJet x a)
    recover K B (fun x _ a => ?_) hreg (jetRankChart hs) (fun _ => univ)
    (fun pivot => ((contDiff_jetRankChart (n := n) hs pivot).differentiable (by simp)).differentiableOn)
    (fun pivot p _ => ?_) (by rw [hcover]; simp only [image_univ]; exact Subset.rfl)
    hparam hlarge
  · change translateJet (-x) (base x + translateJet x a - base x) = a
    rw [add_sub_cancel_left, translateJet_neg_translateJet]
  · rw [hcover]
    exact mem_iUnion.mpr ⟨pivot, mem_range_self p⟩

/-- The paper's maximal target dimension has codimension greater than the
source dimension, so the preceding avoidance applies on every coordinate
subset. -/
theorem dense_taylorParameters_avoid_rankDeficientJets_target
    (hs : 2 ≤ s) (hn : 2 ≤ n) (K : Set (Fin n → ℝ))
    (base : (Fin n → ℝ) → OrdinaryJet n (n * (n + 1) / 2 - 1) s)
    (hbase : DifferentiableOn ℝ base K) :
    Dense {u : OrdinaryJet n (n * (n + 1) / 2 - 1) s | ∀ x ∈ K,
      base x + translateJet x u ∉ rankDeficientJets (n := n) (n * (n + 1) / 2 - 1) hs} := by
  have hprod : 2 * 3 ≤ n * (n + 1) := Nat.mul_le_mul hn (by omega)
  apply dense_taylorParameters_avoid_rankDeficientJets hs (by omega) ?_ K base hbase
  rw [derivativeRows_target_codimension hn]
  omega

/-- The exceptional subset of an ordinary jet fiber is closed. -/
theorem isClosed_rankDeficientJets (hs : 2 ≤ s) :
    IsClosed (rankDeficientJets (n := n) q hs) :=
  isClosed_not_spanning_rows (jetDerivativeRows hs).toContinuousLinearMap.continuous

section Cover

variable {ι E M F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [FiniteDimensional ℝ E] [TopologicalSpace M] [ChartedSpace E M] [T2Space M]
  [SecondCountableTopology M] [IsManifold 𝓘(ℝ, E) ∞ M]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [Countable ι]

local notation "SmoothMap" => C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯

private theorem rankReadout_word_length (α : JetIndex n s) :
    α.val.toMultiset.toList.length = order α.val := by
  have hfun : (fun (_ : Fin n) => @id ℕ) = (fun _ k => k) := by
    funext i k
    exact id_eq k
  rw [← Multiset.coe_card, Multiset.coe_toList, Finsupp.card_toMultiset, order, hfun]

private noncomputable def rankReadout_directions (X : E ≃L[ℝ] (Fin n → ℝ))
    (α : JetIndex n s) (j : Fin (order α.val)) : E :=
  X.symm (wordDirections α.val.toMultiset.toList (Fin.cast (rankReadout_word_length α).symm j))

private noncomputable def rankReadout_projections
    (Y : (Fin q → ℝ) ≃L[ℝ] F) (a : Fin q) : F →L[ℝ] ℝ :=
  (ContinuousLinearMap.proj a).comp Y.symm.toContinuousLinearMap

/-- Read a chart derivative tuple as a jet in the chosen linear source and
target coordinates. -/
@[no_expose]
noncomputable def rankOrdinaryJetReadout (X : E ≃L[ℝ] (Fin n → ℝ))
    (Y : (Fin q → ℝ) ≃L[ℝ] F) (D : DerivativeTuple E F s) : OrdinaryJet n q s :=
  ordinaryJetReadout (rankReadout_directions X) (rankReadout_projections Y) D

private theorem iteratedFDeriv_rankReadout_cast (l : List (Fin n)) (k : ℕ)
    (hl : l.length = k) (p : (Fin n → ℝ) → Fin q → ℝ) (z : Fin n → ℝ) :
    iteratedFDeriv ℝ k p z (fun j => wordDirections l (Fin.cast hl.symm j)) =
      iteratedFDeriv ℝ l.length p z (wordDirections l) := by
  subst k
  rfl

private theorem rankReadout_component_iteratedFDeriv (p : (Fin n → ℝ) → Fin q → ℝ)
    (y : Fin n → ℝ) (hp : ContDiffAt ℝ ∞ p y) (a : Fin q)
    (k : ℕ) (w : Fin k → Fin n → ℝ) :
    iteratedFDeriv ℝ k p y w a = iteratedFDeriv ℝ k (fun z => p z a) y w := by
  let L : (Fin q → ℝ) →L[ℝ] ℝ := ContinuousLinearMap.proj a
  have h := L.iteratedFDeriv_comp_left (x := y) hp
    (i := k) (by
      change ((k : ENat) : WithTop ENat) ≤ ((⊤ : ENat) : WithTop ENat)
      exact WithTop.coe_le_coe.mpr le_top)
  exact (congrArg (fun D => D w) h).symm

private theorem rankReadout_coordinatePartials_onOpen
    {f : (Fin n → ℝ) → ℝ} {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) (l : List (Fin n)) {x : Fin n → ℝ} (hx : x ∈ U) :
    coordinatePartials f l x = iteratedFDeriv ℝ l.length f x (wordDirections l) := by
  induction l generalizing f with
  | nil =>
    change f x = iteratedFDeriv ℝ 0 f x (fun j => Fin.elim0 j)
    rfl
  | cons i l ih =>
    have hd : ContDiffOn ℝ ∞ (fderiv ℝ f) U := by
      intro y hy
      exact ((hf.contDiffAt (hU.mem_nhds hy)).fderiv_right (m := ∞)
        (by simp)).contDiffWithinAt
    have hci : ContDiffOn ℝ ∞ (fun y => fderiv ℝ f y (Pi.single i 1)) U :=
      hd.clm_apply contDiffOn_const
    change coordinatePartials (fun y => fderiv ℝ f y (Pi.single i 1)) l x =
      iteratedFDeriv ℝ (l.length + 1) f x (Fin.snoc (wordDirections l) (Pi.single i 1))
    rw [ih hci, iteratedFDeriv_succ_apply_right, Fin.init_snoc, Fin.snoc_last]
    have h := iteratedFDerivWithin_clm_apply_const_apply (hU.uniqueDiffOn : UniqueDiffOn ℝ U)
      hd (i := l.length) (by
        change ((l.length : ENat) : WithTop ENat) ≤ ((⊤ : ENat) : WithTop ENat)
        exact WithTop.coe_le_coe.mpr le_top) hx (u := Pi.single i 1) (m := wordDirections l)
    rw [iteratedFDerivWithin_of_isOpen _ hU hx, iteratedFDerivWithin_of_isOpen _ hU hx] at h
    exact h

omit [FiniteDimensional ℝ E] in
private theorem rankOrdinaryJetReadout_transformed
    (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : (Fin q → ℝ) ≃L[ℝ] F)
    (p : (Fin n → ℝ) → Fin q → ℝ) {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    (hp : ContDiffOn ℝ ∞ p U) (y : E) (hy : X y ∈ U) :
    rankOrdinaryJetReadout X Y
      (fun k => iteratedFDeriv ℝ k.val (fun z => Y (p (X z))) y) =
        jetAt s p (X y) := by
  funext a α
  let k := order α.val
  let l := α.val.toMultiset.toList
  have hright : iteratedFDeriv ℝ k (p ∘ X) y =
      (iteratedFDeriv ℝ k p (X y)).compContinuousLinearMap
        (fun _ => X.toContinuousLinearMap) := by
    simpa only [preimage_univ, iteratedFDerivWithin_univ] using
      X.iteratedFDerivWithin_comp_right p (s := univ) uniqueDiffOn_univ (mem_univ (X y)) k
  change Y.symm (iteratedFDeriv ℝ k
    (Y ∘ (p ∘ X)) y (rankReadout_directions X α)) a = _
  rw [Y.iteratedFDeriv_comp_left, hright]
  change Y.symm (Y (iteratedFDeriv ℝ k p (X y)
    (fun j => X (rankReadout_directions X α j)))) a = _
  rw [Y.symm_apply_apply]
  have hd : (fun j => X (rankReadout_directions X α j)) =
      fun j => wordDirections l (Fin.cast (rankReadout_word_length α).symm j) := by
    funext j
    simp [rankReadout_directions, l]
  rw [hd, iteratedFDeriv_rankReadout_cast l k (rankReadout_word_length α)]
  change iteratedFDeriv ℝ l.length p (X y) (wordDirections l) a =
    coordinatePartials (fun z => p z a) l (X y)
  rw [rankReadout_coordinatePartials_onOpen hU ((contDiffOn_pi.mp hp) a) l hy]
  exact rankReadout_component_iteratedFDeriv p (X y) (hp.contDiffAt (hU.mem_nhds hy))
    a l.length (wordDirections l)

/-- The derivative tuple of a chart expression reads out to its ordinary jet
in the chosen linear coordinates at every point of smoothness in an open set. -/
theorem rankOrdinaryJetReadout_eq_jetAt
    (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : (Fin q → ℝ) ≃L[ℝ] F)
    {g : E → F} {U : Set E} (hU : IsOpen U) (hg : ContDiffOn ℝ ∞ g U) {y : E} (hy : y ∈ U) :
    rankOrdinaryJetReadout X Y (fun k => iteratedFDeriv ℝ k.val g y) =
      jetAt s (fun z => Y.symm (g (X.symm z))) (X y) := by
  let p : (Fin n → ℝ) → Fin q → ℝ := fun z => Y.symm (g (X.symm z))
  have hU' : IsOpen (X.symm ⁻¹' U) := hU.preimage X.symm.continuous
  have hp : ContDiffOn ℝ ∞ p (X.symm ⁻¹' U) :=
    Y.symm.toContinuousLinearMap.contDiff.comp_contDiffOn
      (hg.comp X.symm.toContinuousLinearMap.contDiff.contDiffOn fun _ hz => hz)
  have hy' : X y ∈ X.symm ⁻¹' U := by simpa only [mem_preimage, X.symm_apply_apply] using hy
  have he : (fun z => Y (p (X z))) = g := by
    funext z
    simp [p]
  simpa only [he] using rankOrdinaryJetReadout_transformed X Y p hU' hp y hy'

/-- In a compatible source chart, the ordinary readout is the jet of the
coordinate expression of the manifold map. -/
theorem rankOrdinaryJetReadout_derivativesInChart_eq_jetAt
    (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : (Fin q → ℝ) ≃L[ℝ] F)
    (f : SmoothMap) (e : OpenPartialHomeomorph M E)
    (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M) {x : M} (hx : x ∈ e.source) :
    rankOrdinaryJetReadout X Y (derivativesInChart e s f x).2 =
      jetAt s (fun z => Y.symm (f (e.symm (X.symm z)))) (X (e x)) :=
  rankOrdinaryJetReadout_eq_jetAt X Y e.open_target (contDiffOn_inChart f e he) (e.map_source hx)

private theorem rankOrdinaryJetReadout_taylorValue
    (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : (Fin q → ℝ) ≃L[ℝ] F)
    (u : OrdinaryJet n q s) (y : E) :
    rankOrdinaryJetReadout X Y
      (fun k => iteratedFDeriv ℝ k.val (fun z => Y (taylorValue u (X z))) y) =
        translateJet (X y) u := by
  have h : ContDiff ℝ ∞ (taylorValue u) :=
    contDiff_pi.mpr fun a => Jets.contDiff_eval (Jets.taylorPolynomial u a)
  rw [← jetAt_taylorValue_eq_translateJet]
  exact rankOrdinaryJetReadout_transformed X Y _ isOpen_univ h.contDiffOn y (mem_univ _)

/-- Closed jet conditions on the ordinary coordinate readout can be avoided
on all blocks if the local Taylor families admit dense avoiding parameters. -/
private theorem CompactChartCover.isOpen_dense_avoidsClosedOrdinaryJets_of_readout
    (C : CompactChartCover ι E M)
    (X : E →L[ℝ] (Fin n → ℝ)) (Y : (Fin q → ℝ) →L[ℝ] F)
    (v : ∀ α : JetIndex n s, Fin (order α.val) → E) (L : Fin q → F →L[ℝ] ℝ)
    (B : Set (OrdinaryJet n q s)) (hB : IsClosed B)
    (hDense : ∀ K : Set (Fin n → ℝ), IsCompact K →
      ∀ base : (Fin n → ℝ) → OrdinaryJet n q s, DifferentiableOn ℝ base K →
        Dense {u | ∀ x ∈ K, base x + translateJet x u ∉ B})
    (hread : ∀ i (f : SmoothMap) (P : TaylorPerturbation C i X Y s f),
      ∃ base : (Fin n → ℝ) → OrdinaryJet n q s,
        DifferentiableOn ℝ base ((fun x => X (C.chart i x)) '' C.block i) ∧
        ∀ u x, x ∈ C.block i →
          ordinaryJetReadout v L (derivativesInChart (C.chart i) s (P.family u) x).2 =
            base (X (C.chart i x)) + translateJet (X (C.chart i x)) u) :
    let O := {f : SmoothMap | ∀ i x, x ∈ C.block i →
      ordinaryJetReadout v L (derivativesInChart (C.chart i) s f x).2 ∉ B}
    (strongTopology E M F).IsOpen O ∧ @Dense _ (strongTopology E M F) O := by
  let A : Set (E × DerivativeTuple E F s) :=
    (fun p => ordinaryJetReadout v L p.2) ⁻¹' Bᶜ
  have hA : IsOpen A :=
    hB.isOpen_compl.preimage
      ((continuous_ordinaryJetReadout v L).comp continuous_snd)
  apply C.isOpen_dense_derivativesInChart_of_local s (fun _ => A) (fun _ => hA)
  intro i f
  let : TopologicalSpace SmoothMap := strongTopology E M F
  apply mem_closure_iff_nhds.mpr
  intro U hU
  obtain ⟨P⟩ := C.nonempty_taylorPerturbation i X Y s f
  obtain ⟨base, hb, hreadout⟩ := hread i f P
  have hK : IsCompact ((fun x => X (C.chart i x)) '' C.block i) :=
    (C.compact_block i).image_of_continuousOn
      (X.continuous.comp_continuousOn ((C.chart i).continuousOn.mono (C.block_subset_source i)))
  have hdense := hDense _ hK base hb
  have hP : Continuous P.family := P.continuous_family
  have hpre : P.family ⁻¹' U ∈ 𝓝 (0 : OrdinaryJet n q s) :=
    hP.continuousAt.preimage_mem_nhds (by simpa only [P.zero_eq] using hU)
  obtain ⟨u, huU, huGood⟩ := (mem_closure_iff_nhds.mp (hdense 0)) _ hpre
  refine ⟨P.family u, huU, ?_, fun x hx => P.eq_outside u x hx⟩
  intro x hx
  change ordinaryJetReadout v L (derivativesInChart (C.chart i) s (P.family u) x).2 ∉ _
  rw [hreadout u x hx]
  exact huGood _ ⟨x, hx, rfl⟩

/-- It suffices to identify the readout of the polynomial directions with
translated Taylor jets. The base readout is differentiable on the image of
the block, and the cutoff family has the sum of the two readouts there. -/
private theorem CompactChartCover.isOpen_dense_avoidsClosedOrdinaryJets_of_polynomial
    (C : CompactChartCover ι E M)
    (X : E ≃L[ℝ] (Fin n → ℝ)) (Y : (Fin q → ℝ) →L[ℝ] F)
    (v : ∀ α : JetIndex n s, Fin (order α.val) → E) (L : Fin q → F →L[ℝ] ℝ)
    (B : Set (OrdinaryJet n q s)) (hB : IsClosed B)
    (hDense : ∀ K : Set (Fin n → ℝ), IsCompact K →
      ∀ base : (Fin n → ℝ) → OrdinaryJet n q s, DifferentiableOn ℝ base K →
        Dense {u | ∀ x ∈ K, base x + translateJet x u ∉ B})
    (hTaylor : ∀ (u : OrdinaryJet n q s) (y : E),
      ordinaryJetReadout v L
        (fun k => iteratedFDeriv ℝ k.val (fun z => Y (taylorValue u (X z))) y) =
          translateJet (X y) u) :
    let O := {f : SmoothMap | ∀ i x, x ∈ C.block i →
      ordinaryJetReadout v L (derivativesInChart (C.chart i) s f x).2 ∉ B}
    (strongTopology E M F).IsOpen O ∧ @Dense _ (strongTopology E M F) O := by
  apply C.isOpen_dense_avoidsClosedOrdinaryJets_of_readout X.toContinuousLinearMap Y v L B hB hDense
  intro i f P
  let fchart : E → F := fun y => f ((C.chart i).symm y)
  let base (z : Fin n → ℝ) : OrdinaryJet n q s :=
    ordinaryJetReadout v L (fun k => iteratedFDeriv ℝ k.val fchart (X.symm z))
  have hfAt {x : M} (hx : x ∈ C.block i) :
      ContDiffAt ℝ ∞ fchart (C.chart i x) :=
    (contDiffOn_inChart f (C.chart i) (C.compatible i)).contDiffAt
      ((C.chart i).open_target.mem_nhds ((C.chart i).map_source (C.block_subset_source i hx)))
  refine ⟨base, ?_, ?_⟩
  · apply differentiableOn_pi.mpr
    intro a
    apply differentiableOn_pi.mpr
    intro α z hz
    obtain ⟨x, hx, rfl⟩ := hz
    have hD : ContDiffAt ℝ 1 (iteratedFDeriv ℝ (order α.val) fchart) (C.chart i x) :=
      (hfAt hx).iteratedFDeriv_right (by
        change ((1 + (order α.val : ENat) : ENat) : WithTop ENat) ≤ ((⊤ : ENat) : WithTop ENat)
        exact WithTop.coe_le_coe.mpr le_top)
    have hD' : DifferentiableAt ℝ (iteratedFDeriv ℝ (order α.val) fchart)
        (X.symm (X (C.chart i x))) := by
      rw [X.symm_apply_apply]
      exact hD.differentiableAt (by simp)
    have hd := hD'.comp (X (C.chart i x))
      X.symm.toContinuousLinearMap.differentiableAt
    have hd' : DifferentiableAt ℝ
        (fun z => iteratedFDeriv ℝ (order α.val) fchart (X.symm z)) (X (C.chart i x)) := by
      simpa only [X.symm_apply_apply, ContinuousLinearEquiv.coe_coe, Function.comp_apply] using hd
    exact ((L a).differentiableAt.comp _ ((ContinuousMultilinearMap.apply ℝ
      (fun _ : Fin (order α.val) => E) F (v α)).differentiableAt.comp _ hd')).differentiableWithinAt
  · intro u x hx
    let gchart : E → F := fun y => Y (taylorValue u (X y))
    have ht : ContDiff ℝ ∞ (taylorValue u) :=
      contDiff_pi.mpr fun a => Jets.contDiff_eval (Jets.taylorPolynomial u a)
    have hg : ContDiff ℝ ∞ gchart :=
      Y.contDiff.comp (ht.comp X.toContinuousLinearMap.contDiff)
    funext a α
    change L a (iteratedFDeriv ℝ (order α.val)
      ((P.family u : M → F) ∘ (C.chart i).symm) (C.chart i x) (v α)) =
        base (X (C.chart i x)) a α + translateJet (X (C.chart i x)) u a α
    rw [P.iteratedFDeriv_eq u hx, show (fun y => f ((C.chart i).symm y) +
      Y (taylorValue u (X.toContinuousLinearMap y))) = fchart + gchart from rfl]
    have hk : (order α.val : WithTop ENat) ≤ (∞ : WithTop ENat) := by
      change ((order α.val : ENat) : WithTop ENat) ≤ ((⊤ : ENat) : WithTop ENat)
      exact WithTop.coe_le_coe.mpr le_top
    rw [iteratedFDeriv_add_apply ((hfAt hx).of_le hk) (hg.contDiffAt.of_le hk)]
    have hp := congrFun (congrFun (hTaylor u (C.chart i x)) a) α
    change L a (iteratedFDeriv ℝ (order α.val) gchart (C.chart i x) (v α)) =
      translateJet (X (C.chart i x)) u a α at hp
    simp only [ContinuousMultilinearMap.add_apply, map_add, hp]
    change _ = L a (iteratedFDeriv ℝ (order α.val) fchart
      (X.symm (X (C.chart i x))) (v α)) + _
    rw [X.symm_apply_apply]

/-- Closed ordinary-jet conditions are simultaneously avoided on all compact
chart blocks when the translated Taylor parameters avoiding them are dense on
each compact coordinate subset. -/
theorem CompactChartCover.isOpen_dense_avoidsClosedOrdinaryJets
    (C : CompactChartCover ι E M) (X : E ≃L[ℝ] (Fin n → ℝ))
    (Y : (Fin q → ℝ) ≃L[ℝ] F) (B : Set (OrdinaryJet n q s)) (hB : IsClosed B)
    (hDense : ∀ K : Set (Fin n → ℝ), IsCompact K →
      ∀ base : (Fin n → ℝ) → OrdinaryJet n q s, DifferentiableOn ℝ base K →
        Dense {u | ∀ x ∈ K, base x + translateJet x u ∉ B}) :
    let O := {f : SmoothMap | ∀ i x, x ∈ C.block i →
      rankOrdinaryJetReadout X Y (derivativesInChart (C.chart i) s f x).2 ∉ B}
    (strongTopology E M F).IsOpen O ∧ @Dense _ (strongTopology E M F) O :=
  C.isOpen_dense_avoidsClosedOrdinaryJets_of_polynomial X Y.toContinuousLinearMap
    (rankReadout_directions X) (rankReadout_projections Y) B hB hDense
    (rankOrdinaryJetReadout_taylorValue X Y)

/-- In the maximal target dimension, full first- and second-derivative row
span on every block of a compact chart cover is open and dense in the strong
Whitney topology. -/
theorem CompactChartCover.isOpen_dense_fullRank_maximalTarget
    (C : CompactChartCover ι E M) (hs : 2 ≤ s) (hn : 2 ≤ n)
    (X : E ≃L[ℝ] (Fin n → ℝ))
    (Y : (Fin (n * (n + 1) / 2 - 1) → ℝ) ≃L[ℝ] F) :
    let O := {f : SmoothMap | ∀ i x, x ∈ C.block i →
      rankOrdinaryJetReadout X Y (derivativesInChart (C.chart i) s f x).2 ∉
        rankDeficientJets (n := n) (n * (n + 1) / 2 - 1) hs}
    (strongTopology E M F).IsOpen O ∧ @Dense _ (strongTopology E M F) O := by
  exact C.isOpen_dense_avoidsClosedOrdinaryJets X Y _ (isClosed_rankDeficientJets hs)
    (fun K _ base hbase => dense_taylorParameters_avoid_rankDeficientJets_target hs hn K base hbase)

end Cover

end GenericRigidity.Whitney
