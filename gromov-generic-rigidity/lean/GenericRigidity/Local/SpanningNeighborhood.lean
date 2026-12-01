module

public import GenericRigidity.Globalization.Frames
public import GenericRigidity.Globalization.MotionDerivatives

/-! # Persistence of spanning by derivative columns -/

public section

open Set Filter Module
open scoped Topology

namespace GenericRigidity.LocalRigidity

variable {X E F ι : Type*} [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]

/-- In a finite-dimensional target, full span is stable under continuous variation of the
columns. Only a finite subfamily needs to remain independent. -/
theorem eventually_span_eq_top_of_continuousAt {x : X} (V : ι → X → F)
    (hV : ∀ i, ContinuousAt (V i) x)
    (hspan : Submodule.span ℝ (range (fun i => V i x)) = ⊤) :
    ∀ᶠ y in 𝓝 x, Submodule.span ℝ (range (fun i => V i y)) = ⊤ := by
  obtain ⟨κ, a, _, b, hb⟩ := Globalization.exists_basis_from_columns (fun i => V i x) hspan
  let := FiniteDimensional.fintypeBasisIndex b
  have hli : LinearIndependent ℝ (fun j => V (a j) x) := by
    simpa only [← funext hb] using b.linearIndependent
  have hcont : ContinuousAt (fun y j => V (a j) y) x :=
    continuousAt_pi.mpr fun j => hV (a j)
  filter_upwards [hcont.eventually hli.eventually] with y hy
  apply top_unique
  rw [← hy.span_eq_top_of_card_eq_finrank' (finrank_eq_card_basis b).symm]
  exact Submodule.span_mono (fun z ⟨j, hj⟩ ↦ ⟨a j, hj⟩)

/-- If the first and second derivative columns span at the center, they span on an
open neighborhood inside the coordinate patch. -/
theorem exists_open_derivativeColumn_span {s : Set E} {f : E → F} {x : E}
    (directions : ι → E) (hs : IsOpen s) (hf : ContDiffOn ℝ 3 f s) (hx : x ∈ s)
    (hspan : Submodule.span ℝ (range (Globalization.derivativeColumn directions f x)) = ⊤) :
    ∃ o : Set E, IsOpen o ∧ x ∈ o ∧ o ⊆ s ∧
      ∀ y ∈ o, Submodule.span ℝ (range (Globalization.derivativeColumn directions f y)) = ⊤ := by
  have hfull := eventually_span_eq_top_of_continuousAt
    (fun i y => Globalization.derivativeColumn directions f y i)
    (fun i => (Globalization.contDiffAt_derivativeColumn directions
      (hf.contDiffAt (hs.mem_nhds hx)) i).continuousAt) hspan
  obtain ⟨o, hsub, ho, hxo⟩ := mem_nhds_iff.mp (inter_mem (hs.mem_nhds hx) hfull)
  exact ⟨o, ho, hxo, fun y hy ↦ (hsub hy).1, fun y hy ↦ (hsub hy).2⟩

end GenericRigidity.LocalRigidity
