module

public import GenericRigidity.Exceptional.PolynomialJetAvoidance
public import GenericRigidity.Exceptional.RankGenericity
public import GenericRigidity.Jets.ChartMetric

@[expose] public section

namespace GenericRigidity.Exceptional

open Set Jets Whitney MvPolynomial
open scoped ContDiff Manifold Topology

variable {n q s : ℕ} {M : Type*} {ι : Type*}
  [TopologicalSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
  [IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M]
  [T2Space M] [SecondCountableTopology M] [Countable ι]

local notation "E" => EuclideanSpace ℝ (Fin n)
local notation "F" => EuclideanSpace ℝ (Fin q)
local notation "SmoothMap" => C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯

/-- Points inside a coordinate block where the ordinary jet polynomial
used for the local motion test is nonzero. -/
noncomputable def chartPolynomialGood (C : CompactChartCover ι E M)
    (f : SmoothMap) (R : MvPolynomial (Fin q × JetIndex n s) ℝ) : Set M :=
  {x | ∃ i, x ∈ interior (C.block i) ∧
    eval (Function.uncurry (jetAt s (euclideanChartCoordinates (C.chart i) f)
      (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin n => ℝ) (C.chart i x)))) R ≠ 0}

private theorem dense_chartPolynomialGood_of_avoids (C : CompactChartCover ι E M)
    (f : SmoothMap) (r : ℕ → MvPolynomial (Fin q × JetIndex n s) ℝ) (m : ℕ)
    {a : ℝ} (ha : a ≠ 0) (hend : r m = MvPolynomial.C a)
    (havoid : ∀ j < m, ∀ i, ∀ x ∈ C.block i,
      Function.uncurry (jetAt (s + 1) (euclideanChartCoordinates (C.chart i) f)
        (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin n => ℝ) (C.chart i x))) ∉
        criticalBadFiber (r j) (r (j + 1))) :
    Dense (chartPolynomialGood C f (r 0)) := by
  rw [dense_iff_inter_open]
  intro W hW hne
  obtain ⟨x, hx⟩ := hne
  have hxc : x ∈ ⋃ i, interior (C.block i) := by rw [C.interiors_cover]; trivial
  obtain ⟨i, hxi⟩ := mem_iUnion.mp hxc
  let e := C.chart i
  let X : E ≃L[ℝ] (Fin n → ℝ) := PiLp.continuousLinearEquiv 2 ℝ _
  let U := X '' (e '' interior (C.block i))
  have hs : interior (C.block i) ⊆ e.source := interior_subset.trans (C.block_subset_source i)
  have hU : IsOpen U := X.toHomeomorph.isOpenMap _ (e.isOpen_image_of_subset_source isOpen_interior hs)
  have hsub : U ⊆ euclideanChartTarget e := by
    rintro _ ⟨_, ⟨p, hp, rfl⟩, rfl⟩
    change WithLp.toLp 2 (X (e p)) ∈ e.target
    exact e.map_source (hs hp)
  have hf := (contDiffOn_euclideanChartCoordinates e (C.compatible i) f).mono hsub
  have havoid' (j : ℕ) (hj : j < m) : ∀ z ∈ U,
      Function.uncurry (jetAt (s + 1) (euclideanChartCoordinates e f) z) ∉
        criticalBadFiber (r j) (r (j + 1)) := by
    rintro _ ⟨_, ⟨p, hp, rfl⟩, rfl⟩
    exact havoid j hj i p (interior_subset hp)
  have hu := subset_closure_nonzero_of_polynomial_avoidance hU hf r m ha hend havoid'
  have hy : X (e x) ∈ U := ⟨e x, ⟨x, hxi, rfl⟩, rfl⟩
  let V := X '' (e '' (W ∩ interior (C.block i)))
  have hV : IsOpen V :=
    X.toHomeomorph.isOpenMap _ (e.isOpen_image_of_subset_source (hW.inter isOpen_interior)
      (inter_subset_right.trans hs))
  have hyv : X (e x) ∈ V := ⟨e x, ⟨x, ⟨hx, hxi⟩, rfl⟩, rfl⟩
  obtain ⟨z, hzV, hzU, hzP⟩ := mem_closure_iff.mp (hu hy) V hV hyv
  obtain ⟨_, ⟨p, hp, rfl⟩, rfl⟩ := hzV
  exact ⟨p, hp.1, i, hp.2, hzP⟩

private theorem continuous_uncurryJet :
    Continuous (Function.uncurry :
      OrdinaryJet n q s → ((Fin q × JetIndex n s) → ℝ)) :=
  continuous_pi fun a => (continuous_apply a.2).comp (continuous_apply a.1)

/-- Small differentiable covers of the closed critical fibers imply that
the initial polynomial is nonzero on a dense set of source points for every
map in a strong Whitney open dense set. -/
theorem _root_.GenericRigidity.Whitney.CompactChartCover.exists_open_dense_chartPolynomialGood
    (C : CompactChartCover ι E M)
    (r : ℕ → MvPolynomial (Fin q × JetIndex n s) ℝ) (m d : ℕ)
    {a : ℝ} (ha : a ≠ 0) (hend : r m = MvPolynomial.C a)
    (hcodim : n + d < Module.finrank ℝ (OrdinaryJet n q (s + 1)))
    (hcover : ∀ j < m, Nonempty (CountableDifferentiableCover.{0,0}
      ((Fin q × JetIndex n (s + 1)) → ℝ) d (criticalBadFiber (r j) (r (j + 1))))) :
    ∃ O : Set SmoothMap, (strongTopology E M F).IsOpen O ∧
      @Dense _ (strongTopology E M F) O ∧
      ∀ f ∈ O, Dense (chartPolynomialGood C f (r 0)) := by
  classical
  let B' (j : Fin m) : Set (OrdinaryJet n q (s + 1)) :=
    {u | Function.uncurry u ∈ criticalBadFiber (r j.val) (r (j.val + 1))}
  let B := ⋃ j : Fin m, B' j
  have hB : IsClosed B :=
    isClosed_iUnion_of_finite fun j => (isClosed_criticalBadFiber _ _).preimage continuous_uncurryJet
  have hBcover : Nonempty (CountableDifferentiableCover.{0,0} (OrdinaryJet n q (s + 1)) d B) := by
    have hfin := CountableDifferentiableCover.exists_biUnion_finset (Finset.univ : Finset (Fin m))
      B' (fun j _ => by
        obtain ⟨c⟩ := hcover j.val j.isLt
        exact ⟨c.of_uncurryJet⟩)
    simpa [B] using hfin
  let X : E ≃L[ℝ] (Fin n → ℝ) := PiLp.continuousLinearEquiv 2 ℝ _
  let Y : (Fin q → ℝ) ≃L[ℝ] F := (PiLp.continuousLinearEquiv 2 ℝ _).symm
  obtain ⟨c⟩ := hBcover
  obtain ⟨ho, hd⟩ := C.isOpen_dense_avoidsClosedOrdinaryJets X Y B hB
    (fun _ _ _ hb => c.dense_taylorParameters_avoid hcodim hb)
  refine ⟨_, ho, hd, ?_⟩
  intro f hf
  apply dense_chartPolynomialGood_of_avoids C f r m ha hend
  intro j hj i x hx hbad
  have hread := rankOrdinaryJetReadout_derivativesInChart_eq_jetAt (s := s + 1) X Y f (C.chart i)
    (C.compatible i) (C.block_subset_source i hx)
  have hb := hf i x hx
  apply hb
  apply mem_iUnion.mpr
  refine ⟨⟨j, hj⟩, ?_⟩
  rw [hread]
  exact hbad

end GenericRigidity.Exceptional
