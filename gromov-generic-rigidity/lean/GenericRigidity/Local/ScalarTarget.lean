module

public import GenericRigidity.Pullback
public import Mathlib.Analysis.Calculus.MeanValue
public import Mathlib.Analysis.Calculus.ContDiff.Comp
public import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace

/-! A scalar-target comparison at a regular point is locally a signed translation. -/

@[expose] public noncomputable section
namespace GenericRigidity.Local.ScalarTarget

open Set Filter
open scoped Manifold ContDiff Topology

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Set E} {c : E}

theorem local_motion_of_fderiv_products {f g : E → ℝ} (hU : IsOpen U) (hc : c ∈ U)
    (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
    (hm : ∀ x ∈ U, ∀ v w : E,
      fderiv ℝ g x v * fderiv ℝ g x w = fderiv ℝ f x v * fderiv ℝ f x w)
    (hn : fderiv ℝ f c ≠ 0) :
    ∃ r > 0, Metric.ball c r ⊆ U ∧ ∃ ε b : ℝ, (ε = 1 ∨ ε = -1) ∧
      ∀ x ∈ Metric.ball c r, g x = ε * f x + b := by
  obtain ⟨v,hv⟩ : ∃ v : E, fderiv ℝ f c v ≠ 0 := by
    by_contra! H
    exact hn (ContinuousLinearMap.ext H)
  obtain ⟨ε,hε,he⟩ : ∃ ε : ℝ, (ε = 1 ∨ ε = -1) ∧ fderiv ℝ g c v = ε * fderiv ℝ f c v := by
    rcases mul_self_eq_mul_self_iff.mp (hm c hc v v) with h | h
    · exact ⟨1, Or.inl rfl, by simpa using h⟩
    · exact ⟨-1, Or.inr rfl, by simpa using h⟩
  have hsum : fderiv ℝ g c v + ε * fderiv ℝ f c v ≠ 0 := by
    rw [he]
    rcases hε with rfl | rfl <;> simp at * <;> grind
  have hcont (u : E → ℝ) (hu : ContDiffOn ℝ ∞ u U) :
      ContinuousAt (fun x => fderiv ℝ u x v) c :=
    (((hu c hc).contDiffAt (hU.mem_nhds hc)).continuousAt_fderiv (by simp)).clm_apply continuousAt_const
  have hnear := ((hcont g hg).add (continuousAt_const.mul (hcont f hf))).eventually_ne hsum
  obtain ⟨r,hr,hball⟩ := Metric.mem_nhds_iff.mp (inter_mem (hU.mem_nhds hc) hnear)
  have hsub : Metric.ball c r ⊆ U := fun x hx => (hball hx).1
  have hf' := (hf.differentiableOn (by simp)).mono hsub
  have hg' := (hg.differentiableOn (by simp)).mono hsub
  have heq : (Metric.ball c r).EqOn (fderiv ℝ g) (fderiv ℝ (fun x => ε * f x)) := by
    intro x hx
    have hnon := (hball hx).2
    change fderiv ℝ g x v + ε * fderiv ℝ f x v ≠ 0 at hnon
    have hxU := hsub hx
    have hu := ((hf x hxU).contDiffAt (hU.mem_nhds hxU)).differentiableAt (by simp)
    have hder := ((hu.hasFDerivAt).const_smul ε).fderiv
    change fderiv ℝ (fun x => ε * f x) x = ε • fderiv ℝ f x at hder
    rw [hder]
    ext w
    change fderiv ℝ g x w = ε * fderiv ℝ f x w
    have hs := mul_self_eq_mul_self_iff.mp (hm x hxU v v)
    have hp := hm x hxU v w
    rcases hε with rfl | rfl <;> rcases hs with hs | hs <;>
      rw [hs] at hp hnon <;> simp at * <;> grind
  obtain ⟨b,hb⟩ := Metric.isOpen_ball.exists_eq_add_of_fderiv_eq
    (convex_ball c r).isPreconnected hg' ((differentiableOn_const ε).mul hf') heq
  exact ⟨r,hr,hsub,ε,b,hε,hb⟩

/-- Local equality of the actual bundled pullback fields suffices on the chart. -/
theorem local_motion_of_pullbackMetric (f g : C^∞⟮𝓘(ℝ,E), E; 𝓘(ℝ), ℝ⟯)
    (hU : IsOpen U) (hc : c ∈ U)
    (hm : ∀ x ∈ U, GenericRigidity.pullbackMetric g x = GenericRigidity.pullbackMetric f x)
    (hn : fderiv ℝ f c ≠ 0) :
    ∃ r > 0, Metric.ball c r ⊆ U ∧ ∃ ε b : ℝ, (ε = 1 ∨ ε = -1) ∧
      ∀ x ∈ Metric.ball c r, g x = ε * f x + b := by
  apply local_motion_of_fderiv_products hU hc f.contMDiff.contDiff.contDiffOn
    g.contMDiff.contDiff.contDiffOn _ hn
  intro x hx v w
  have he := congrArg (fun L : E →L[ℝ] E →L[ℝ] ℝ => L v w) (hm x hx)
  change inner ℝ (mvfderiv 𝓘(ℝ,E) g x v) (mvfderiv 𝓘(ℝ,E) g x w) =
    inner ℝ (mvfderiv 𝓘(ℝ,E) f x v) (mvfderiv 𝓘(ℝ,E) f x w) at he
  erw [mvfderiv_eq_fderiv, mvfderiv_eq_fderiv, Real.inner_apply, Real.inner_apply] at he
  exact he

end GenericRigidity.Local.ScalarTarget
