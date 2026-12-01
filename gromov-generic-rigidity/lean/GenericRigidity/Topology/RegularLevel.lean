module

public import Mathlib.Analysis.Calculus.ImplicitContDiff
public import Mathlib.Topology.Bases

/-!
# Countable differentiable charts for regular levels

Adapted from the published validation source
`a0a6dad13e7cdfc7435cb250d8c2191d700a0ca2`,
`GenericRigidity/Exceptional/RegularLevel.lean` (session20261201-2029-4f0f24f0).
The original source is preserved. Its pinned local check left the smoothness
order implicit in the differentiated neighborhood field; this version states
that order explicitly and uses a separate namespace to preserve ownership.
-/

public section

namespace GenericRigidity.RegularLevel

open Filter Set TopologicalSpace
open scoped Topology

variable {X Y Z : Type*}
  [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
  [NormedAddCommGroup Y] [NormedSpace ℝ Y] [CompleteSpace Y]
  [NormedAddCommGroup Z] [NormedSpace ℝ Z] [CompleteSpace Z]

/-- A level set at a point with invertible partial derivative is locally
the differentiable graph of a function on the remaining coordinates. -/
theorem exists_differentiable_level_graph
    {f : X × Y → Z} {z : X × Y} (hf : ContDiffAt ℝ 1 f z)
    (hinv : (fderiv ℝ f z ∘L ContinuousLinearMap.inr ℝ X Y).IsInvertible) :
    ∃ (W : Set (X × Y)) (V : Set X) (φ : X → X × Y),
      IsOpen W ∧ z ∈ W ∧ IsOpen V ∧ z.1 ∈ V ∧
        DifferentiableOn ℝ φ V ∧ (∀ p ∈ W, f p = f z ↔ p ∈ φ '' V) := by
  let ψ := hf.implicitFunction (by decide) hinv
  have heq : ∀ᶠ p in 𝓝 z, f p = f z ↔ ψ p.1 = p.2 :=
    hf.eventually_apply_eq_iff_implicitFunction (by decide) hinv
  have hψ : ContDiffAt ℝ 1 ψ z.1 := hf.contDiffAt_implicitFunction (by decide) hinv
  obtain ⟨W, hWW, hWo, hzW⟩ := mem_nhds_iff.mp heq
  obtain ⟨V, hVV, hVo, hzV⟩ := mem_nhds_iff.mp (hψ.eventually (by simp))
  let φ : X → X × Y := fun x => (x, ψ x)
  refine ⟨W ∩ Prod.fst ⁻¹' V, V, φ, hWo.inter (hVo.preimage continuous_fst),
    ⟨hzW, hzV⟩, hVo, hzV, ?_, ?_⟩
  · exact differentiable_id.differentiableOn.prodMk (fun x hx =>
      ((show ContDiffAt ℝ 1 ψ x from hVV hx).differentiableAt (by decide)).differentiableWithinAt)
  · intro p hp
    have hiff : f p = f z ↔ ψ p.1 = p.2 := hWW hp.1
    rw [hiff]
    constructor
    · intro h
      exact ⟨p.1, hp.2, Prod.ext rfl h⟩
    · rintro ⟨a, _, ha⟩
      have h1 : a = p.1 := congrArg Prod.fst ha
      have h2 : ψ a = p.2 := congrArg Prod.snd ha
      exact h1 ▸ h2

/-- A subset of a single level whose points all have an invertible partial
derivative admits a countable family of differentiable parametrizations
covering it. Each family member has domain in the free-coordinate space. -/
theorem exists_countable_differentiable_cover_of_regular_level
    [SecondCountableTopology (X × Y)]
    {f : X × Y → Z} {value : Z} {S : Set (X × Y)}
    (hS : ∀ z ∈ S, f z = value ∧ ContDiffAt ℝ 1 f z ∧
      (fderiv ℝ f z ∘L ContinuousLinearMap.inr ℝ X Y).IsInvertible) :
    ∃ I : Set S, I.Countable ∧
      ∃ (V : I → Set X) (φ : I → X → X × Y),
        (∀ i, IsOpen (V i)) ∧ (∀ i, DifferentiableOn ℝ (φ i) (V i)) ∧
        S ⊆ ⋃ i, φ i '' V i := by
  classical
  choose W V φ ho hm hVo hVm hd hφ using fun z : S =>
    exists_differentiable_level_graph (hS z z.property).2.1 (hS z z.property).2.2
  obtain ⟨I, hI, hUnion⟩ := isOpen_iUnion_countable W ho
  refine ⟨I, hI, (fun i => V i.1), (fun i => φ i.1), (fun i => hVo i.1),
    (fun i => hd i.1), ?_⟩
  intro z hz
  have hzW : z ∈ ⋃ j : S, W j := mem_iUnion.mpr ⟨⟨z, hz⟩, hm ⟨z, hz⟩⟩
  rw [← hUnion] at hzW
  obtain ⟨j, hzj⟩ := mem_iUnion.mp hzW
  obtain ⟨hJ, hzj⟩ := mem_iUnion.mp hzj
  exact mem_iUnion.mpr ⟨⟨j, hJ⟩, (hφ j z hzj).mp ((hS z hz).1.trans (hS j j.property).1.symm)⟩

end GenericRigidity.RegularLevel
