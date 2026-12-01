module

public import Mathlib.Analysis.Calculus.FDeriv.CompCLM
public import Mathlib.Analysis.Calculus.FDeriv.Symmetric
public import Mathlib.Analysis.Calculus.MeanValue
public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.Analysis.InnerProductSpace.Calculus
public import Mathlib.LinearAlgebra.Span.Basic
public import Mathlib.Tactic.Linarith

/-! Matching the first three derivatives in a spanning frame produces a local affine motion. -/

public section

open Filter Set
open scoped Topology RealInnerProductSpace ContDiff ENat

namespace GenericRigidity.Local

section NormedSpace

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  {ι : Type*} {direction : ι → E} {chart : Set E}

/-- First and second directional derivatives of a function in fixed chart directions.
The derivatives of the second directional derivatives encode the third-order data. -/
structure DirectionalDerivatives (direction : ι → E) (chart : Set E) (f : E → F) where
  first : ι → E → F
  second : ι → ι → E → F
  dFirst : E → E →L[ℝ] F
  dSecond : ι → E → E →L[ℝ] F
  dThird : ι → ι → E → E →L[ℝ] F
  hasDFirst : ∀ x ∈ chart, HasFDerivAt f (dFirst x) x
  hasDSecond : ∀ x ∈ chart, ∀ i, HasFDerivAt (first i) (dSecond i x) x
  hasDThird : ∀ x ∈ chart, ∀ i j, HasFDerivAt (second i j) (dThird i j x) x
  first_eq : ∀ x ∈ chart, ∀ i, dFirst x (direction i) = first i x
  second_eq : ∀ x ∈ chart, ∀ i j, dSecond i x (direction j) = second i j x

/-- The directional derivative fields of a smooth function in fixed chart directions. -/
noncomputable def DirectionalDerivatives.ofContDiff {f : E → F}
    (direction : ι → E) (chart : Set E) (hf : ContDiff ℝ ∞ f) :
    DirectionalDerivatives direction chart f := by
  let first (i : ι) := fun x => fderiv ℝ f x (direction i)
  let second (i j : ι) := fun x => fderiv ℝ (first i) x (direction j)
  have firstSmooth (i : ι) : ContDiff ℝ ∞ (first i) :=
    (hf.fderiv_right (by simp)).clm_apply contDiff_const
  have secondSmooth (i j : ι) : ContDiff ℝ ∞ (second i j) :=
    ((firstSmooth i).fderiv_right (by simp)).clm_apply contDiff_const
  exact {
    first := first
    second := second
    dFirst := fderiv ℝ f
    dSecond := fun i => fderiv ℝ (first i)
    dThird := fun i j => fderiv ℝ (second i j)
    hasDFirst := fun x _ => (hf.differentiable (by simp) x).hasFDerivAt
    hasDSecond := fun x _ i => ((firstSmooth i).differentiable (by simp) x).hasFDerivAt
    hasDThird := fun x _ i j => ((secondSmooth i j).differentiable (by simp) x).hasFDerivAt
    first_eq := fun _ _ _ => rfl
    second_eq := fun _ _ _ _ => rfl }

/-- The second directional derivative fields of a smooth function are symmetric. -/
theorem DirectionalDerivatives.ofContDiff_second_comm {f : E → F}
    (hf : ContDiff ℝ ∞ f) (x : E) (i j : ι) :
    (ofContDiff direction chart hf).second i j x =
      (ofContDiff direction chart hf).second j i x := by
  have hs : ContDiff ℝ ∞ (fderiv ℝ f) := hf.fderiv_right (by simp)
  have hd := hs.differentiable (by simp) x
  have heval (v : E) :
      fderiv ℝ (fun y => fderiv ℝ f y v) x =
        (ContinuousLinearMap.apply ℝ F v).comp (fderiv ℝ (fderiv ℝ f) x) :=
    ((ContinuousLinearMap.apply ℝ F v).hasFDerivAt.comp x hd.hasFDerivAt).fderiv
  change fderiv ℝ (fun y => fderiv ℝ f y (direction i)) x (direction j) =
    fderiv ℝ (fun y => fderiv ℝ f y (direction j)) x (direction i)
  rw [heval, heval]
  have hsymm : IsSymmSndFDerivAt ℝ f x := by
    apply hf.contDiffAt.isSymmSndFDerivAt
    simp
    exact WithTop.coe_le_coe.mpr (show (2 : ℕ∞) ≤ ⊤ from le_top)
  exact hsymm.eq (direction j) (direction i)

private theorem eq_zero_of_spanning
    {U V κ : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V]
    {v : κ → U} (hspan : Submodule.span ℝ (Set.range v) = ⊤)
    {A : U →ₗ[ℝ] V} (hzero : ∀ i, A (v i) = 0) : A = 0 := by
  rw [← LinearMap.ker_eq_top]
  apply top_unique
  rw [← hspan]
  apply Submodule.span_le.mpr
  rintro _ ⟨i, rfl⟩
  exact hzero i

/-- Compare a derivative obtained from the product rule with the matched derivative. -/
private theorem coefficient_derivative_apply_eq_zero
    {c : E → F →L[ℝ] F} {u v : E → F} {x : E}
    {c' : E →L[ℝ] F →L[ℝ] F} {u' v' : E →L[ℝ] F}
    (hc : HasFDerivAt c c' x) (hu : HasFDerivAt u u' x) (hv : HasFDerivAt v v' x)
    (hvalue : v =ᶠ[𝓝 x] fun y => c y (u y))
    (hderivative : v' = (c x).comp u') (w : E) : c' w (u x) = 0 := by
  have heq := (hc.clm_apply hu).fderiv.symm.trans
    ((hvalue.fderiv_eq (𝕜 := ℝ)).symm.trans hv.fderiv)
  have happ := congrArg (fun L : E →L[ℝ] F => L w) (heq.trans hderivative)
  simpa using happ

variable {f g : E → F}

/-- The first three derivative identities force a differentiable coefficient field to be
constant on a connected open chart wherever first and second derivatives span the target. -/
theorem coefficient_eqOn_of_matching
    (hopen : IsOpen chart) (hconnected : IsPreconnected chart)
    (jf : DirectionalDerivatives direction chart f) (jg : DirectionalDerivatives direction chart g)
    {coefficient : E → F →L[ℝ] F} (hc : DifferentiableOn ℝ coefficient chart)
    (hspan : ∀ x ∈ chart, Submodule.span ℝ (Set.range
      (Sum.elim (fun i => jf.first i x) (fun p : ι × ι => jf.second p.1 p.2 x))) = ⊤)
    (hfirst : ∀ x ∈ chart, ∀ i, jg.first i x = coefficient x (jf.first i x))
    (hsecond : ∀ x ∈ chart, ∀ i, jg.dSecond i x = (coefficient x).comp (jf.dSecond i x))
    (hthird : ∀ x ∈ chart, ∀ i j,
      jg.dThird i j x = (coefficient x).comp (jf.dThird i j x))
    {x₀ : E} (hx₀ : x₀ ∈ chart) :
    Set.EqOn coefficient (fun _ => coefficient x₀) chart := by
  apply fun x hx => hopen.is_const_of_fderiv_eq_zero hconnected hc ?_ hx hx₀
  intro x hx
  have hnhds : chart ∈ 𝓝 x := hopen.mem_nhds hx
  have hcx := (hc.differentiableAt hnhds).hasFDerivAt
  have hsecondValue (y : E) (hy : y ∈ chart) (i j : ι) :
      jg.second i j y = coefficient y (jf.second i j y) := by
    rw [← jg.second_eq y hy, hsecond y hy, ContinuousLinearMap.comp_apply, jf.second_eq y hy]
  apply ContinuousLinearMap.ext
  intro w
  have hzero : (fderiv ℝ coefficient x w).toLinearMap = 0 := by
    apply eq_zero_of_spanning (hspan x hx)
    intro k
    cases k with
    | inl i =>
      exact coefficient_derivative_apply_eq_zero hcx (jf.hasDSecond x hx i)
        (jg.hasDSecond x hx i) (eventually_of_mem hnhds fun y hy => hfirst y hy i)
        (hsecond x hx i) w
    | inr p =>
      exact coefficient_derivative_apply_eq_zero hcx (jf.hasDThird x hx p.1 p.2)
        (jg.hasDThird x hx p.1 p.2)
        (eventually_of_mem hnhds fun y hy => hsecondValue y hy p.1 p.2)
        (hthird x hx p.1 p.2) w
  ext u
  exact DFunLike.congr_fun hzero u

/-- A constant coefficient field matching first derivatives yields a constant translation. -/
theorem exists_translation_of_first_matching
    (hopen : IsOpen chart) (hconnected : IsPreconnected chart)
    (jf : DirectionalDerivatives direction chart f) (jg : DirectionalDerivatives direction chart g)
    (hdirection : Submodule.span ℝ (Set.range direction) = ⊤)
    (A : F →L[ℝ] F)
    (hfirst : ∀ x ∈ chart, ∀ i, jg.first i x = A (jf.first i x)) :
    ∃ b : F, Set.EqOn g (fun x => A (f x) + b) chart := by
  have hdA (x : E) (hx : x ∈ chart) :
      HasFDerivAt (fun y => A (f y)) (A.comp (jf.dFirst x)) x :=
    A.hasFDerivAt.comp x (jf.hasDFirst x hx)
  apply hopen.exists_eq_add_of_fderiv_eq hconnected
    (fun x hx => (jg.hasDFirst x hx).differentiableAt.differentiableWithinAt)
    (fun x hx => (hdA x hx).differentiableAt.differentiableWithinAt)
  intro x hx
  rw [(jg.hasDFirst x hx).fderiv, (hdA x hx).fderiv]
  have hzero : (jg.dFirst x - A.comp (jf.dFirst x)).toLinearMap = 0 := by
    apply eq_zero_of_spanning hdirection
    intro i
    change jg.dFirst x (direction i) - A (jf.dFirst x (direction i)) = 0
    rw [jg.first_eq x hx, jf.first_eq x hx, hfirst x hx, sub_self]
  apply sub_eq_zero.mp
  ext u
  exact DFunLike.congr_fun hzero u

end NormedSpace

section InnerProductSpace

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  {ι : Type*} {direction : ι → E} {chart : Set E} {f g : E → F}

/-- A constant linear map preserving the induced first-order metric on an open chart
preserves the ambient inner product if the first and second derivatives span. -/
theorem preserves_inner_of_metric
    (hopen : IsOpen chart) (jf : DirectionalDerivatives direction chart f)
    (hsymm : ∀ x ∈ chart, ∀ i j, jf.second i j x = jf.second j i x)
    (hspan : ∀ x ∈ chart, Submodule.span ℝ (Set.range
      (Sum.elim (fun i => jf.first i x) (fun p : ι × ι => jf.second p.1 p.2 x))) = ⊤)
    (A : F →L[ℝ] F)
    (hmetric : ∀ x ∈ chart, ∀ i j,
      ⟪A (jf.first i x), A (jf.first j x)⟫ = ⟪jf.first i x, jf.first j x⟫)
    {x₀ : E} (hx₀ : x₀ ∈ chart) :
    ∀ u v : F, ⟪A u, A v⟫ = ⟪u, v⟫ := by
  let S := A.adjoint.comp A - ContinuousLinearMap.id ℝ F
  have hS (u v : F) : ⟪u, S v⟫ = ⟪A u, A v⟫ - ⟪u, v⟫ := by
    simp [S, inner_sub_right, A.adjoint_inner_right]
  have hsymmS (u v : F) : ⟪u, S v⟫ = ⟪v, S u⟫ := by
    rw [hS, hS, real_inner_comm (A u), real_inner_comm u]
  have hz (x : E) (hx : x ∈ chart) (i j : ι) : ⟪jf.first i x, S (jf.first j x)⟫ = 0 := by
    rw [hS, hmetric x hx, sub_self]
  have hd (x : E) (hx : x ∈ chart) (i j k : ι) :
      ⟪jf.first i x, S (jf.second j k x)⟫ +
      ⟪jf.second i k x, S (jf.first j x)⟫ = 0 := by
    have h := (jf.hasDSecond x hx i).inner ℝ
      (S.hasFDerivAt.comp x (jf.hasDSecond x hx j))
    have heq : (fun y => ⟪jf.first i y, S (jf.first j y)⟫) =ᶠ[𝓝 x] Function.const E 0 :=
      eventually_of_mem (hopen.mem_nhds hx) fun y hy => hz y hy i j
    have he := h.fderiv.symm.trans (heq.fderiv_eq (𝕜 := ℝ))
    rw [fderiv_const] at he
    simpa only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.prod_apply,
      fderivInnerCLM_apply, ContinuousLinearMap.zero_apply, jf.second_eq x hx] using
      congrArg (fun L : E →L[ℝ] ℝ => L (direction k)) he
  have hmix (x : E) (hx : x ∈ chart) (i j k : ι) :
      ⟪jf.second i j x, S (jf.first k x)⟫ = 0 := by
    have h₁ := hd x hx j k i
    have h₂ := hd x hx i k j
    have h₃ := hd x hx i j k
    rw [hsymm x hx j i, hsymm x hx k i, hsymmS] at h₁
    rw [hsymm x hx k j, hsymmS] at h₂
    rw [hsymmS] at h₃
    linarith
  have hfirst (x : E) (hx : x ∈ chart) (k : ι) : S (jf.first k x) = 0 := by
    have hzero : (innerSL ℝ (S (jf.first k x))).toLinearMap = 0 := by
      apply eq_zero_of_spanning (hspan x hx)
      intro a
      cases a with
      | inl i => simpa [real_inner_comm] using hz x hx i k
      | inr p => simpa [real_inner_comm] using hmix x hx p.1 p.2 k
    have he := congrArg (fun L : F →ₗ[ℝ] ℝ => L (S (jf.first k x))) hzero
    simpa using he
  have hsecond (x : E) (hx : x ∈ chart) (i j : ι) : S (jf.second i j x) = 0 := by
    have h := S.hasFDerivAt.comp x (jf.hasDSecond x hx i)
    have heq : (fun y => S (jf.first i y)) =ᶠ[𝓝 x] Function.const E 0 :=
      eventually_of_mem (hopen.mem_nhds hx) fun y hy => hfirst y hy i
    have he := h.fderiv.symm.trans (heq.fderiv_eq (𝕜 := ℝ))
    rw [fderiv_const] at he
    simpa only [ContinuousLinearMap.comp_apply, jf.second_eq x hx,
      ContinuousLinearMap.zero_apply] using
      congrArg (fun L : E →L[ℝ] F => L (direction j)) he
  have hzero : S.toLinearMap = 0 := by
    apply eq_zero_of_spanning (hspan x₀ hx₀)
    intro a
    cases a with
    | inl i => exact hfirst x₀ hx₀ i
    | inr p => exact hsecond x₀ hx₀ p.1 p.2
  have hSzero : S = 0 := by
    ext u
    exact DFunLike.congr_fun hzero u
  intro u v
  have h := hS u v
  rw [hSzero, ContinuousLinearMap.zero_apply, inner_zero_right] at h
  exact sub_eq_zero.mp h.symm

/-- On a connected good chart, matching the directional derivatives through order three
with a differentiable coefficient and matching the induced metrics give one affine motion. -/
theorem exists_motion_of_matching
    (hopen : IsOpen chart) (hconnected : IsPreconnected chart)
    (jf : DirectionalDerivatives direction chart f) (jg : DirectionalDerivatives direction chart g)
    (hdirection : Submodule.span ℝ (Set.range direction) = ⊤)
    (hsymm : ∀ x ∈ chart, ∀ i j, jf.second i j x = jf.second j i x)
    (hspan : ∀ x ∈ chart, Submodule.span ℝ (Set.range
      (Sum.elim (fun i => jf.first i x) (fun p : ι × ι => jf.second p.1 p.2 x))) = ⊤)
    {coefficient : E → F →L[ℝ] F} (hc : DifferentiableOn ℝ coefficient chart)
    (hfirst : ∀ x ∈ chart, ∀ i, jg.first i x = coefficient x (jf.first i x))
    (hsecond : ∀ x ∈ chart, ∀ i j, jg.second i j x = coefficient x (jf.second i j x))
    (hthird : ∀ x ∈ chart, ∀ i j k,
      jg.dThird i j x (direction k) = coefficient x (jf.dThird i j x (direction k)))
    (hmetric : ∀ x ∈ chart, ∀ i j,
      ⟪jg.first i x, jg.first j x⟫ = ⟪jf.first i x, jf.first j x⟫)
    {x₀ : E} (hx₀ : x₀ ∈ chart) :
    Set.EqOn coefficient (fun _ => coefficient x₀) chart ∧
      (∀ u v : F, ⟪coefficient x₀ u, coefficient x₀ v⟫ = ⟪u, v⟫) ∧
      ∃ b : F, Set.EqOn g (fun x => coefficient x₀ (f x) + b) chart := by
  have heq (B C : E →L[ℝ] F) (h : ∀ i, B (direction i) = C (direction i)) :
      B = C := by
    have hz : (B - C).toLinearMap = 0 :=
      eq_zero_of_spanning hdirection (fun i => sub_eq_zero.mpr (h i))
    apply sub_eq_zero.mp
    ext u
    exact DFunLike.congr_fun hz u
  have hsecondCLM (x : E) (hx : x ∈ chart) (i : ι) :
      jg.dSecond i x = (coefficient x).comp (jf.dSecond i x) := by
    apply heq
    intro j
    simpa only [ContinuousLinearMap.comp_apply, jf.second_eq x hx, jg.second_eq x hx]
      using hsecond x hx i j
  have hthirdCLM (x : E) (hx : x ∈ chart) (i j : ι) :
      jg.dThird i j x = (coefficient x).comp (jf.dThird i j x) :=
    heq _ _ (hthird x hx i j)
  have hconstant := coefficient_eqOn_of_matching hopen hconnected jf jg hc hspan
    hfirst hsecondCLM hthirdCLM hx₀
  have hfirstConst (x : E) (hx : x ∈ chart) (i : ι) :
      jg.first i x = coefficient x₀ (jf.first i x) := by
    rw [hfirst x hx, hconstant hx]
  refine ⟨hconstant, ?_, exists_translation_of_first_matching
    hopen hconnected jf jg hdirection (coefficient x₀) hfirstConst⟩
  apply preserves_inner_of_metric hopen jf hsymm hspan (coefficient x₀) ?_ hx₀
  intro x hx i j
  rw [← hfirstConst x hx i, ← hfirstConst x hx j, hmetric x hx]

end InnerProductSpace

end GenericRigidity.Local
