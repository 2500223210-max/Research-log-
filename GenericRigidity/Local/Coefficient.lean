module

public import GenericRigidity.Local.AffineMotion
public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-! Smooth coefficient recovery and the local motion from pointwise matched jets. -/

public section

open Filter Set
open scoped Topology RealInnerProductSpace

namespace GenericRigidity.Local

/-- An operator field matching differentiable spanning families is differentiable on an open chart. -/
theorem differentiableOn_coefficient_of_spanning
    {E F ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    {chart : Set E} (hopen : IsOpen chart) {u v : ι → E → F}
    (hu : ∀ i, DifferentiableOn ℝ (u i) chart)
    (hv : ∀ i, DifferentiableOn ℝ (v i) chart)
    (hspan : ∀ x ∈ chart, Submodule.span ℝ (Set.range fun i => u i x) = ⊤)
    {C : E → F →L[ℝ] F} (hmatch : ∀ x ∈ chart, ∀ i, v i x = C x (u i x)) :
    DifferentiableOn ℝ C chart := by
  classical
  intro x hx
  let b := Module.Basis.ofSpan (le_of_eq (hspan x hx).symm)
  have hb (i : _) : ∃ k, u k x = b i := by
    have h := Set.mem_range_self (f := b) i
    rw [Module.Basis.range_ofSpan] at h
    have h' : b i ∈ Set.range (fun k => u k x) :=
      (LinearIndepOn.extend_subset _ _) h
    exact h'
  choose k hk using hb
  letI := FiniteDimensional.fintypeBasisIndex b
  let assemble : (_ → F) →L[ℝ] F →L[ℝ] F :=
    LinearMap.toContinuousLinearMap ({
      toFun := b.constrL
      map_add' := fun p q => by
        apply ContinuousLinearMap.ext
        intro w
        simp [b.constrL_apply, smul_add, Finset.sum_add_distrib]
      map_smul' := fun r p => by
        apply ContinuousLinearMap.ext
        intro w
        simp [b.constrL_apply, Finset.smul_sum, smul_comm _ r] } : (_ → F) →ₗ[ℝ] F →L[ℝ] F)
  let U : E → F →L[ℝ] F := fun y => assemble fun i => u (k i) y
  let V : E → F →L[ℝ] F := fun y => assemble fun i => v (k i) y
  have hU : DifferentiableAt ℝ U x :=
    assemble.differentiableAt.comp x
      (differentiableAt_pi.mpr fun i => (hu (k i)).differentiableAt (hopen.mem_nhds hx))
  have hV : DifferentiableAt ℝ V x :=
    assemble.differentiableAt.comp x
      (differentiableAt_pi.mpr fun i => (hv (k i)).differentiableAt (hopen.mem_nhds hx))
  have hUx : U x = ContinuousLinearMap.id ℝ F := by
    have he : (U x).toLinearMap = LinearMap.id := by
      apply b.ext
      intro i
      change b.constrL _ (b i) = b i
      simp [hk]
    exact ContinuousLinearMap.ext fun w => DFunLike.congr_fun he w
  have hunit : (U x).IsInvertible := ⟨ContinuousLinearEquiv.refl ℝ F, hUx.symm⟩
  have hnear : ∀ᶠ y in 𝓝 x, (U y).IsInvertible :=
    hU.continuousAt (ContinuousLinearEquiv.isOpen.mem_nhds hunit)
  have hcue : C =ᶠ[𝓝 x] fun y => (V y).comp (U y).inverse := by
    filter_upwards [hopen.mem_nhds hx, hnear] with y hy hy'
    have hUV : V y = (C y).comp (U y) := by
      have he : (V y).toLinearMap = ((C y).comp (U y)).toLinearMap := by
        apply b.ext
        intro i
        change b.constrL _ (b i) = C y (b.constrL _ (b i))
        simp [hmatch y hy]
      exact ContinuousLinearMap.ext fun w => DFunLike.congr_fun he w
    rw [hUV, ContinuousLinearMap.comp_assoc, hy'.self_comp_inverse,
      ContinuousLinearMap.comp_id]
  have hInv : DifferentiableAt ℝ (fun y => (U y).inverse) x :=
    ((hunit.contDiffAt_map_inverse (n := 1)).differentiableAt (by simp)).comp x hU
  exact ((hV.hasFDerivAt.clm_comp hInv.hasFDerivAt).differentiableAt.congr_of_eventuallyEq
    hcue).differentiableWithinAt

/-- Pointwise matching through order three suffices. The first and second derivative
frame determines the coefficient and forces it to be differentiable. -/
theorem exists_motion_of_pointwise_matching
    {E F ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F]
    {direction : ι → E} {chart : Set E} {f g : E → F}
    (hopen : IsOpen chart) (hconnected : IsPreconnected chart)
    (jf : DirectionalDerivatives direction chart f) (jg : DirectionalDerivatives direction chart g)
    (hdirection : Submodule.span ℝ (Set.range direction) = ⊤)
    (hsymm : ∀ x ∈ chart, ∀ i j, jf.second i j x = jf.second j i x)
    (hspan : ∀ x ∈ chart, Submodule.span ℝ (Set.range
      (Sum.elim (fun i => jf.first i x) (fun p : ι × ι => jf.second p.1 p.2 x))) = ⊤)
    (hmatch : ∀ x ∈ chart, ∃ A : F →L[ℝ] F,
      (∀ i, jg.first i x = A (jf.first i x)) ∧
      (∀ i j, jg.second i j x = A (jf.second i j x)) ∧
      (∀ i j k, jg.dThird i j x (direction k) = A (jf.dThird i j x (direction k))))
    (hmetric : ∀ x ∈ chart, ∀ i j,
      ⟪jg.first i x, jg.first j x⟫ = ⟪jf.first i x, jf.first j x⟫)
    {x₀ : E} (hx₀ : x₀ ∈ chart) :
    ∃ (A : F →L[ℝ] F) (b : F), (∀ u v : F, ⟪A u, A v⟫ = ⟪u, v⟫) ∧
      Set.EqOn g (fun x => A (f x) + b) chart := by
  classical
  let C (x : E) : F →L[ℝ] F := if hx : x ∈ chart then (hmatch x hx).choose else 0
  have hC (x : E) (hx : x ∈ chart) : C x = (hmatch x hx).choose := dif_pos hx
  have hm (x : E) (hx : x ∈ chart) :
      (∀ i, jg.first i x = C x (jf.first i x)) ∧
      (∀ i j, jg.second i j x = C x (jf.second i j x)) ∧
      (∀ i j k, jg.dThird i j x (direction k) = C x (jf.dThird i j x (direction k))) := by
    rw [hC x hx]
    exact (hmatch x hx).choose_spec
  let frame (j : DirectionalDerivatives direction chart f) : ι ⊕ (ι × ι) → E → F :=
    Sum.elim j.first (fun p => j.second p.1 p.2)
  let gframe : ι ⊕ (ι × ι) → E → F :=
    Sum.elim jg.first (fun p => jg.second p.1 p.2)
  have hcf : DifferentiableOn ℝ C chart := by
    apply differentiableOn_coefficient_of_spanning hopen
      (u := frame jf) (v := gframe)
    · intro i x hx
      cases i with
      | inl i => exact (jf.hasDSecond x hx i).differentiableAt.differentiableWithinAt
      | inr p => exact (jf.hasDThird x hx p.1 p.2).differentiableAt.differentiableWithinAt
    · intro i x hx
      cases i with
      | inl i => exact (jg.hasDSecond x hx i).differentiableAt.differentiableWithinAt
      | inr p => exact (jg.hasDThird x hx p.1 p.2).differentiableAt.differentiableWithinAt
    · intro x hx
      have he :
          (fun i => frame jf i x) =
            Sum.elim (fun i => jf.first i x) (fun p => jf.second p.1 p.2 x) := by
        funext i
        cases i <;> rfl
      rw [he]
      exact hspan x hx
    · intro x hx i
      cases i with
      | inl i => exact (hm x hx).1 i
      | inr p => exact (hm x hx).2.1 p.1 p.2
  obtain ⟨_, horth, b, hb⟩ := exists_motion_of_matching hopen hconnected jf jg
    hdirection hsymm hspan hcf (fun x hx => (hm x hx).1) (fun x hx => (hm x hx).2.1)
    (fun x hx => (hm x hx).2.2) hmetric hx₀
  exact ⟨C x₀, b, horth, hb⟩

end GenericRigidity.Local
