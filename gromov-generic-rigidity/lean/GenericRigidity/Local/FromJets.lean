module

public import GenericRigidity.Globalization.Frames
public import GenericRigidity.Local.CoefficientConstancy
public import GenericRigidity.Local.Orthogonality
public import GenericRigidity.Local.SpanningNeighborhood

/-! # Local motions from actual matching three-jets

Pointwise linear matches of three-jets need not be chosen regularly. A fixed
frame of derivative columns constructs a C¹ matching field, which the next
order identities force to be constant. Equality of the induced metric then
forces its constant linear part to be orthogonal.

The pointwise three-jet match is an explicit algebraic input here. Its
derivation from the prolonged scalar equations is a separate step.
-/

public section

open Set Filter
open scoped Topology

namespace GenericRigidity.LocalRigidity

variable {E F G ι : Type*} [Finite ι]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
  [NormedAddCommGroup G] [NormedSpace ℝ G]
  {s : Set E} {x : E} {f : E → F} {g : E → G}

/-- Construct a C¹ matching field from possibly unrelated pointwise choices. -/
theorem exists_local_matching_field (directions : ι → E)
    (hs : IsOpen s) (hx : x ∈ s) (hf : ContDiffOn ℝ 3 f s) (hg : ContDiffOn ℝ 3 g s)
    (hspan : Submodule.span ℝ (range (Globalization.derivativeColumn directions f x)) = ⊤)
    (hm : ∀ y ∈ s, ∃ L : F →L[ℝ] G, ∀ k : ℕ, 1 ≤ k → k ≤ 3 → ∀ v : Fin k → E,
      iteratedFDeriv ℝ k g y v = L (iteratedFDeriv ℝ k f y v)) :
    ∃ o : Set E, IsOpen o ∧ x ∈ o ∧ o ⊆ s ∧ ∃ A : E → F →L[ℝ] G,
      ContDiffOn ℝ 1 A o ∧ MatchesThroughThreeOn o f g A := by
  obtain ⟨o, ho, hxo, hos, A, hA, hrec⟩ := Globalization.exists_local_frame_recovery hs hx
    (fun i y => Globalization.derivativeColumn directions f y i)
    (fun i y => Globalization.derivativeColumn directions g y i)
    (Globalization.contDiffOn_derivativeColumn directions hs hf)
    (Globalization.contDiffOn_derivativeColumn directions hs hg) hspan
  refine ⟨o, ho, hxo, hos, A, hA, ?_⟩
  intro y hy
  obtain ⟨L, hL⟩ := hm y (hos hy)
  have hAL : A y = L := hrec y hy L (fun i => by
    rcases i with i | ⟨i, j⟩
    · simpa [Globalization.derivativeColumn] using
        (hL 1 (by decide) (by decide) ![directions i]).symm
    · exact (hL 2 (by decide) (by decide) ![directions i, directions j]).symm)
  simpa only [hAL] using hL

/-- Pointwise three-jet matching gives one affine formula on a neighborhood. -/
theorem exists_local_affine_of_pointwise_matches (directions : ι → E)
    (hs : IsOpen s) (hx : x ∈ s) (hf : ContDiffOn ℝ 3 f s) (hg : ContDiffOn ℝ 3 g s)
    (hspan : ∀ y ∈ s,
      Submodule.span ℝ (range (Globalization.derivativeColumn directions f y)) = ⊤)
    (hm : ∀ y ∈ s, ∃ L : F →L[ℝ] G, ∀ k : ℕ, 1 ≤ k → k ≤ 3 → ∀ v : Fin k → E,
      iteratedFDeriv ℝ k g y v = L (iteratedFDeriv ℝ k f y v)) :
    ∃ o : Set E, IsOpen o ∧ x ∈ o ∧ o ⊆ s ∧ ∃ C : F →L[ℝ] G, ∃ b : G,
      EqOn g (fun y => C (f y) + b) o := by
  obtain ⟨o, ho, hxo, hos, A, hA, hmA⟩ :=
    exists_local_matching_field directions hs hx hf hg (hspan x hx) hm
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.mp (ho.mem_nhds hxo)
  have hbs : Metric.ball x r ⊆ s := hball.trans hos
  obtain ⟨C, b, hCb⟩ := exists_affine_of_matchesThroughThreeOn directions
    Metric.isOpen_ball (convex_ball x r).isPreconnected (hf.mono hbs) (hg.mono hbs)
    ((hA.mono hball).differentiableOn (by decide)) (hmA.mono hball)
    (fun y hy => hspan y (hbs hy))
  exact ⟨Metric.ball x r, Metric.isOpen_ball, Metric.mem_ball_self hr, hbs, C, b,
    fun y hy => (hCb y hy).2⟩

/-- Rank at the center suffices: the required spanning condition persists nearby. -/
theorem exists_local_affine_of_pointwise_matches_at (directions : ι → E)
    (hs : IsOpen s) (hx : x ∈ s) (hf : ContDiffOn ℝ 3 f s) (hg : ContDiffOn ℝ 3 g s)
    (hspan : Submodule.span ℝ (range (Globalization.derivativeColumn directions f x)) = ⊤)
    (hm : ∀ y ∈ s, ∃ L : F →L[ℝ] G, ∀ k : ℕ, 1 ≤ k → k ≤ 3 → ∀ v : Fin k → E,
      iteratedFDeriv ℝ k g y v = L (iteratedFDeriv ℝ k f y v)) :
    ∃ o : Set E, IsOpen o ∧ x ∈ o ∧ o ⊆ s ∧ ∃ C : F →L[ℝ] G, ∃ b : G,
      EqOn g (fun y => C (f y) + b) o := by
  obtain ⟨o, ho, hxo, hos, hspano⟩ := exists_open_derivativeColumn_span directions hs hf hx hspan
  obtain ⟨t, ht, hxt, hto, C, b, hCb⟩ := exists_local_affine_of_pointwise_matches directions
    ho hxo (hf.mono hos) (hg.mono hos) hspano (fun y hy => hm y (hos hy))
  exact ⟨t, ht, hxt, hto.trans hos, C, b, hCb⟩

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [FiniteDimensional ℝ V]

/-- Equality of the actual tangent metric upgrades the local affine formula to
a genuine Euclidean motion. No regularity of the pointwise choices is assumed. -/
theorem exists_local_motion_of_pointwise_matches (directions : ι → E)
    {f g : E → V} (hs : IsOpen s) (hx : x ∈ s)
    (hf : ContDiffOn ℝ 3 f s) (hg : ContDiffOn ℝ 3 g s)
    (hspan : ∀ y ∈ s,
      Submodule.span ℝ (range (Globalization.derivativeColumn directions f y)) = ⊤)
    (hm : ∀ y ∈ s, ∃ L : V →L[ℝ] V, ∀ k : ℕ, 1 ≤ k → k ≤ 3 → ∀ v : Fin k → E,
      iteratedFDeriv ℝ k g y v = L (iteratedFDeriv ℝ k f y v))
    (hmetric : ∀ y ∈ s, ∀ i j,
      inner ℝ (fderiv ℝ g y (directions i)) (fderiv ℝ g y (directions j)) =
      inner ℝ (fderiv ℝ f y (directions i)) (fderiv ℝ f y (directions j))) :
    ∃ Q : V ≃ₗᵢ[ℝ] V, ∃ b : V, g =ᶠ[𝓝 x] fun y => Q (f y) + b := by
  obtain ⟨o, ho, hxo, hos, C, b, haff⟩ :=
    exists_local_affine_of_pointwise_matches directions hs hx hf hg hspan hm
  obtain ⟨Q, hQ⟩ := exists_linearIsometryEquiv_of_affine_metric directions ho ⟨x, hxo⟩
    ((hf.of_le (by decide)).mono hos) C b haff (fun y hy => hmetric y (hos hy))
    (fun y hy => hspan y (hos hy))
  refine ⟨Q, b, ?_⟩
  filter_upwards [ho.mem_nhds hxo] with y hy
  simpa only [hQ] using haff hy

/-- The local rigidity implication needs full derivative rank only at its center. -/
theorem exists_local_motion_of_pointwise_matches_at (directions : ι → E)
    {f g : E → V} (hs : IsOpen s) (hx : x ∈ s)
    (hf : ContDiffOn ℝ 3 f s) (hg : ContDiffOn ℝ 3 g s)
    (hspan : Submodule.span ℝ (range (Globalization.derivativeColumn directions f x)) = ⊤)
    (hm : ∀ y ∈ s, ∃ L : V →L[ℝ] V, ∀ k : ℕ, 1 ≤ k → k ≤ 3 → ∀ v : Fin k → E,
      iteratedFDeriv ℝ k g y v = L (iteratedFDeriv ℝ k f y v))
    (hmetric : ∀ y ∈ s, ∀ i j,
      inner ℝ (fderiv ℝ g y (directions i)) (fderiv ℝ g y (directions j)) =
      inner ℝ (fderiv ℝ f y (directions i)) (fderiv ℝ f y (directions j))) :
    ∃ Q : V ≃ₗᵢ[ℝ] V, ∃ b : V, g =ᶠ[𝓝 x] fun y => Q (f y) + b := by
  obtain ⟨o, ho, hxo, hos, hspano⟩ := exists_open_derivativeColumn_span directions hs hf hx hspan
  exact exists_local_motion_of_pointwise_matches directions ho hxo (hf.mono hos) (hg.mono hos)
    hspano (fun y hy => hm y (hos hy)) (fun y hy => hmetric y (hos hy))

end GenericRigidity.LocalRigidity
