module

public import GenericRigidity.Exceptional.PolynomialJetGenericity
public import GenericRigidity.Global.LocalMotionFields
public import GenericRigidity.Local.JetMotion
public import GenericRigidity.TargetReduction

@[expose] public section

namespace GenericRigidity

open Filter Set Jets Whitney Exceptional
open scoped ContDiff Manifold Topology RealInnerProductSpace

variable {n : ℕ} {M : Type*} [TopologicalSpace M]
  [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
  [IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M]
  [T2Space M] [SecondCountableTopology M] [PreconnectedSpace M]

local notation "qmax" => n * (n + 1) / 2 - 1
local notation "SourceModel" => EuclideanSpace ℝ (Fin n)
local notation "F" => EuclideanSpace ℝ (Fin qmax)
local notation "SmoothMap" => C^∞⟮𝓘(ℝ, SourceModel), M; 𝓘(ℝ, F), F⟯

/-- Combine a polynomial local-motion criterion and low-dimensional covers
of its critical fibers. The manifold hypotheses are those of the generic
rigidity statement, including noncompact and empty sources. -/
theorem genericMetricRigidity_maximal_of_localPolynomial
    (hn : 2 ≤ n) {s : ℕ}
    (r : ℕ → MvPolynomial (Fin qmax × JetIndex n s) ℝ) (m d : ℕ)
    {a : ℝ} (ha : a ≠ 0) (hend : r m = MvPolynomial.C a)
    (hcodim : n + d < Module.finrank ℝ (OrdinaryJet n qmax (s + 1)))
    (hcover : ∀ j < m, Nonempty (CountableDifferentiableCover.{0,0}
      ((Fin qmax × JetIndex n (s + 1)) → ℝ) d (criticalBadFiber (r j) (r (j + 1)))))
    (hlocal : ∀ {U : Set (Fin n → ℝ)} {f g : (Fin n → ℝ) → Fin qmax → ℝ}
      {x : Fin n → ℝ}, IsOpen U → ContDiffOn ℝ ∞ f U → ContDiffOn ℝ ∞ g U →
      x ∈ U → (∀ i j, EqOn (ChartBridge.inducedMetricCoeff f i j)
        (ChartBridge.inducedMetricCoeff g i j) U) →
      MvPolynomial.eval (Function.uncurry (jetAt s f x)) (r 0) ≠ 0 →
      ∃ (A : F →L[ℝ] F) (b : F), (∀ u v, ⟪A u, A v⟫ = ⟪u, v⟫) ∧
        Local.euclideanMap g =ᶠ[𝓝 x] fun y => A (Local.euclideanMap f y) + b) :
    GenericMetricRigidity n qmax M := by
  classical
  letI : TopologicalSpace SmoothMap := strongTopology SourceModel M F
  intro _ _ _
  obtain ⟨ι, hι, ⟨C⟩⟩ := exists_countable_compactChartCover (E := SourceModel) (M := M)
  letI : Countable ι := hι
  let X : SourceModel ≃L[ℝ] (Fin n → ℝ) := PiLp.continuousLinearEquiv 2 ℝ _
  let Y : (Fin qmax → ℝ) ≃L[ℝ] F := (PiLp.continuousLinearEquiv 2 ℝ _).symm
  have hs : (2 : ℕ) ≤ 2 := le_rfl
  let V : Set SmoothMap := {f | ∀ i x, x ∈ C.block i →
    rankOrdinaryJetReadout (s := 2) X Y (derivativesInChart (C.chart i) 2 f x).2
      ∉ rankDeficientJets (n := n) qmax hs}
  have hV : IsOpen V ∧ Dense V := C.isOpen_dense_fullRank_maximalTarget hs hn X Y
  obtain ⟨W, hWopen, hWdense, hW⟩ :=
    C.exists_open_dense_chartPolynomialGood r m d ha hend hcodim hcover
  refine ⟨V ∩ W, hV.1.inter hWopen, (hV.2.inter_of_isOpen_right hWdense hWopen), ?_⟩
  intro f hf g hmetric
  let words (j : DerivativeRows n) := (derivativeRowMultiset j).toList
  have hwords (j : DerivativeRows n) : (∃ i, words j = [i]) ∨ ∃ i l, words j = [i, l] := by
    cases j with
    | inl i => exact Or.inl ⟨i, by simp [words, derivativeRowMultiset]⟩
    | inr p =>
      apply Or.inr
      apply List.length_eq_two.mp
      change p.toMultiset.toList.length = 2
      rw [← Multiset.coe_card, Multiset.coe_toList, Sym2.card_toMultiset]
  apply exists_motion_of_dense_ordinary_coordinate_span words hwords f g (hW f hf.2)
  · intro x
    have hx : x ∈ ⋃ i, interior (C.block i) := by rw [C.interiors_cover]; trivial
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    have hbi : x ∈ C.block i := interior_subset hi
    let e := C.chart i
    have he : x ∈ e.source := C.block_subset_source i hbi
    refine ⟨e, C.compatible i, he, ?_⟩
    have hnospan := hf.1 i x hbi
    rw [rankOrdinaryJetReadout_derivativesInChart_eq_jetAt X Y f e (C.compatible i) he] at hnospan
    rw [rankDeficientJets, mem_setOf_eq, not_not] at hnospan
    have hrows :
        (fun j a => coordinatePartials (fun z => euclideanChartCoordinates e f z a)
          (words j) (X (e x))) =
        Matrix.row (jetDerivativeRows hs (jetAt 2
          (euclideanChartCoordinates e f) (X (e x)))) := by
      funext j a
      exact (jetDerivativeRows_jetAt hs _ _ j a).symm
    rw [hrows]
    exact hnospan
  · intro x hx
    obtain ⟨i, hi, hP⟩ := hx
    let e := C.chart i
    have hsrc : x ∈ e.source := C.block_subset_source i (interior_subset hi)
    have hy : X (e x) ∈ euclideanChartTarget e := e.map_source hsrc
    have he := C.compatible i
    obtain ⟨A, b, hA, hgerm⟩ := hlocal (isOpen_euclideanChartTarget e)
      (contDiffOn_euclideanChartCoordinates e he f) (contDiffOn_euclideanChartCoordinates e he g)
      hy (inducedMetricCoeff_eqOn_of_pullbackMetric_eq e he f g hmetric.symm) hP
    have hgerm' : (fun y => g (ordinaryChartParam e y)) =ᶠ[𝓝 (X (e x))]
        fun y => A (f (ordinaryChartParam e y)) + b := by
      filter_upwards [hgerm] with y hy
      rw [← toLp_euclideanChartCoordinates e f y, ← toLp_euclideanChartCoordinates e g y]
      exact hy
    obtain ⟨Q, hQ⟩ := eventuallyEq_manifold_of_euclideanChartMotion e f g hsrc A b hA hgerm'
    exact ⟨Q, b, hQ⟩

end GenericRigidity
