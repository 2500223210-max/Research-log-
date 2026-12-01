module

public import GenericRigidity.Globalization.MotionDerivatives
public import Mathlib.Analysis.Calculus.MeanValue

/-! # Constancy of coefficients recovered from matching three-jets

In the comparisons of iterated derivatives the coefficient is held fixed at the evaluation
point. When one instead differentiates the matching identity over the open set, the extra
product-rule term measures the derivative of the coefficient. The match at the next order
forces this term to vanish.
-/

public section

open Filter Set
open scoped Topology

namespace GenericRigidity.LocalRigidity

variable {E F G ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [NormedAddCommGroup G] [NormedSpace ℝ G]

/-- One linear map at each point matches every evaluation of the first three derivatives. -/
@[expose] def MatchesThroughThreeOn (s : Set E) (f : E → F) (g : E → G) (A : E → F →L[ℝ] G) : Prop :=
  ∀ x ∈ s, ∀ k : ℕ, 1 ≤ k → k ≤ 3 → ∀ v : Fin k → E,
    iteratedFDeriv ℝ k g x v = A x (iteratedFDeriv ℝ k f x v)

variable {s : Set E} {f : E → F} {g : E → G} {A : E → F →L[ℝ] G} {x : E}

/-- Matching persists on any smaller domain. -/
theorem MatchesThroughThreeOn.mono {t : Set E} (hm : MatchesThroughThreeOn s f g A)
    (hts : t ⊆ s) : MatchesThroughThreeOn t f g A :=
  fun x hx ↦ hm x (hts hx)

/-- The matched tensors specialize to each first- or second-order column. -/
theorem MatchesThroughThreeOn.derivativeColumn (hm : MatchesThroughThreeOn s f g A)
    (directions : ι → E) (hx : x ∈ s) (i : ι ⊕ (ι × ι)) :
    Globalization.derivativeColumn directions g x i =
      A x (Globalization.derivativeColumn directions f x i) := by
  rcases i with i | ⟨i, j⟩
  · simpa [Globalization.derivativeColumn] using hm x hx 1 (by decide) (by decide) ![directions i]
  · exact hm x hx 2 (by decide) (by decide) ![directions i, directions j]

/-- Matching in two consecutive orders annihilates the order-`k` derivative of `f`
under each directional derivative of the coefficient field. -/
private theorem coefficient_derivative_apply_iterated_eq_zero {k : ℕ}
    (hf : DifferentiableAt ℝ (iteratedFDeriv ℝ k f) x)
    (hg : DifferentiableAt ℝ (iteratedFDeriv ℝ k g) x)
    (hA : DifferentiableAt ℝ A x) (v : Fin k → E) (w : E)
    (hm : (fun y ↦ iteratedFDeriv ℝ k g y v) =ᶠ[𝓝 x]
      fun y ↦ A y (iteratedFDeriv ℝ k f y v))
    (hnext : iteratedFDeriv ℝ (k + 1) g x (Fin.cons w v) =
      A x (iteratedFDeriv ℝ (k + 1) f x (Fin.cons w v))) :
    fderiv ℝ A x w (iteratedFDeriv ℝ k f x v) = 0 := by
  have hprod := DFunLike.congr_fun (hm.fderiv_eq (𝕜 := ℝ)) w
  rw [fderiv_clm_apply hA (hf.hasFDerivAt.continuousMultilinear_apply_const v).differentiableAt]
    at hprod
  change fderiv ℝ (fun y ↦ iteratedFDeriv ℝ k g y v) x w =
    A x (fderiv ℝ (fun y ↦ iteratedFDeriv ℝ k f y v) x w) +
      fderiv ℝ A x w (iteratedFDeriv ℝ k f x v) at hprod
  rw [hg.iteratedFDeriv_succ_apply_left', hf.iteratedFDeriv_succ_apply_left',
    Fin.tail_cons, Fin.cons_zero] at hnext
  exact add_left_cancel ((hprod.symm.trans hnext).trans (add_zero _).symm)

/-- Spanning by the first and second derivative columns makes the coefficient derivative zero. -/
theorem fderiv_eq_zero_of_matchesThroughThreeOn (directions : ι → E) (hs : IsOpen s)
    (hf : ContDiffOn ℝ 3 f s) (hg : ContDiffOn ℝ 3 g s) (hA : DifferentiableOn ℝ A s)
    (hm : MatchesThroughThreeOn s f g A)
    (hspan : Submodule.span ℝ (range (Globalization.derivativeColumn directions f x)) = ⊤)
    (hx : x ∈ s) : fderiv ℝ A x = 0 := by
  have hann (k : ℕ) (hk₁ : 1 ≤ k) (hk₂ : k ≤ 2) (v : Fin k → E) (w : E) :
      fderiv ℝ A x w (iteratedFDeriv ℝ k f x v) = 0 := by
    have hk : (k : WithTop ℕ∞) < 3 := by interval_cases k <;> decide
    apply coefficient_derivative_apply_iterated_eq_zero
      ((hf.contDiffAt (hs.mem_nhds hx)).differentiableAt_iteratedFDeriv hk)
      ((hg.contDiffAt (hs.mem_nhds hx)).differentiableAt_iteratedFDeriv hk)
      (hA.differentiableAt (hs.mem_nhds hx))
    · filter_upwards [hs.mem_nhds hx] with y hy
      exact hm y hy k hk₁ (by omega) v
    · exact hm x hx (k + 1) (by omega) (by omega) _
  apply ContinuousLinearMap.ext
  intro w
  have heq : (fderiv ℝ A x w).toLinearMap = 0 := by
    apply LinearMap.ext_on_range hspan
    intro i
    rcases i with i | ⟨i, j⟩
    · simpa [Globalization.derivativeColumn] using hann 1 (by decide) (by decide) ![directions i] w
    · exact hann 2 (by decide) (by decide) ![directions i, directions j] w
  exact ContinuousLinearMap.ext fun z ↦ LinearMap.congr_fun heq z

/-- On a preconnected open set, the matching coefficients give one fixed affine map. -/
theorem exists_affine_of_matchesThroughThreeOn (directions : ι → E)
    (hs : IsOpen s) (hc : IsPreconnected s) (hf : ContDiffOn ℝ 3 f s) (hg : ContDiffOn ℝ 3 g s)
    (hA : DifferentiableOn ℝ A s) (hm : MatchesThroughThreeOn s f g A)
    (hspan : ∀ x ∈ s, Submodule.span ℝ (range (Globalization.derivativeColumn directions f x)) = ⊤) :
    ∃ C : F →L[ℝ] G, ∃ b : G, ∀ x ∈ s, A x = C ∧ g x = C (f x) + b := by
  obtain ⟨C, hC⟩ := hs.exists_is_const_of_fderiv_eq_zero hc hA fun x hx ↦
    fderiv_eq_zero_of_matchesThroughThreeOn directions hs hf hg hA hm (hspan x hx) hx
  have hdf := hf.differentiableOn (by decide)
  have hdg := hg.differentiableOn (by decide)
  obtain ⟨b, hb⟩ := hs.exists_eq_add_of_fderiv_eq hc hdg
    (C.differentiable.comp_differentiableOn hdf) (fun x hx ↦ by
      rw [C.fderiv_comp_left (hdf.differentiableAt (hs.mem_nhds hx))]
      apply ContinuousLinearMap.ext
      intro w
      simpa [hC x hx] using hm x hx 1 (by decide) (by decide) ![w])
  exact ⟨C, b, fun x hx ↦ ⟨hC x hx, hb hx⟩⟩

end GenericRigidity.LocalRigidity
