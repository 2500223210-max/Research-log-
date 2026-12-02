module

public import GenericRigidity.Gluing.GlobalMotion
public import GenericRigidity.Jets.ChartMetric
public import GenericRigidity.Jets.SmoothJet
public import Mathlib.Analysis.InnerProductSpace.LinearMap

/-! Relate ordinary coordinate rank and motion germs to global manifold gluing. -/

@[expose] public section

namespace GenericRigidity

open Filter Function Set
open scoped Manifold Topology ContDiff RealInnerProductSpace

open GenericRigidity.Jets

variable {n q : ℕ} {M : Type*} [TopologicalSpace M]
  [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
  [IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M]

local notation "Eₙ" => EuclideanSpace ℝ (Fin n)
local notation "Fq" => EuclideanSpace ℝ (Fin q)
local notation "SmoothMap" => C^∞⟮𝓘(ℝ, Eₙ), M; 𝓘(ℝ, Fq), Fq⟯

noncomputable section

open GenericRigidity.Exceptional in
private theorem coordinatePartials_chart_eq_iteratedFDeriv
    (e : OpenPartialHomeomorph M Eₙ) (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, Eₙ) ∞ M)
    (f : SmoothMap) {x : M} (hx : x ∈ e.source) (l : List (Fin n)) (a : Fin q) :
    let cin := EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin n)
    coordinatePartials (fun z => euclideanChartCoordinates e f z a) l (cin (e x)) =
      (iteratedFDeriv ℝ l.length ((f : M → Fq) ∘ e.symm) (e x)
        (fun i => cin.symm (wordDirections l i))) a := by
  dsimp only
  let cin := EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin n)
  let z := cin (e x)
  let F : Eₙ → Fq := (f : M → Fq) ∘ e.symm
  let L : Fq →L[ℝ] ℝ := PiLp.proj 2 (fun _ : Fin q => ℝ) a
  let g := fun y => euclideanChartCoordinates e f y a
  have hz : z ∈ euclideanChartTarget e := mem_euclideanChartTarget_of_mem_source e hx
  have hg : ContDiffOn ℝ ∞ g (euclideanChartTarget e) :=
    (contDiffOn_pi.mp (contDiffOn_euclideanChartCoordinates e he f)) a
  obtain ⟨G, hG, hGg⟩ := ChartBridge.exists_contDiff_eventuallyEq_of_contDiffOn
    (isOpen_euclideanChartTarget e) hg hz
  have hderiv : iteratedFDeriv ℝ l.length G z = iteratedFDeriv ℝ l.length g z := by
    simpa only [iteratedFDerivWithin_univ] using
      ((show G =ᶠ[𝓝[univ] z] g by simpa only [nhdsWithin_univ] using hGg).iteratedFDerivWithin_eq
        hGg.eq_of_nhds l.length)
  have hF : ContDiffAt ℝ ∞ F (e x) := by
    exact (f.contMDiff.contMDiffAt.comp _
      (contMDiffAt_symm_of_mem_maximalAtlas he (e.map_source hx))).contDiffAt
  have hF₀ : ContDiffAt ℝ ∞ F (cin.symm z) := by
    simpa only [z, ContinuousLinearEquiv.symm_apply_apply] using hF
  have hF' : ContDiffAt ℝ ∞ (F ∘ cin.symm) z :=
    hF₀.comp z cin.symm.contDiff.contDiffAt
  have hpre := cin.symm.iteratedFDerivWithin_comp_right F uniqueDiffOn_univ
    (x := z) (mem_univ _) l.length
  simp only [preimage_univ, iteratedFDerivWithin_univ, z,
    ContinuousLinearEquiv.symm_apply_apply] at hpre
  have hword :
      coordinatePartials g l z = iteratedFDeriv ℝ l.length g z (wordDirections l) := by
    rw [← (ChartBridge.coordinatePartials_eventuallyEq hGg l).eq_of_nhds,
      coordinatePartials_eq_iteratedFDeriv hG, hderiv]
  change coordinatePartials g l z = _
  rw [hword]
  change iteratedFDeriv ℝ l.length (L ∘ F ∘ cin.symm) z (wordDirections l) = _
  rw [L.iteratedFDeriv_comp_left hF' (WithTop.coe_le_coe.mpr le_top), hpre]
  rfl

open GenericRigidity.Exceptional in
/-- In a fixed chart the ordinary scalar derivative rows have the same spanning
content as the manifold derivative columns used to reconstruct motions. -/
theorem chartDerivativeSpan_of_ordinary_coordinateSpan
    {ι : Type*} (words : ι → List (Fin n))
    (hword : ∀ k, (∃ i, words k = [i]) ∨ ∃ i j, words k = [i, j])
    (e : OpenPartialHomeomorph M Eₙ) (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, Eₙ) ∞ M)
    (f : SmoothMap) {x : M} (hx : x ∈ e.source)
    (hspan : Submodule.span ℝ (range fun k a => coordinatePartials
      (fun z => euclideanChartCoordinates e f z a) (words k)
      (EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin n) (e x))) = ⊤) :
    Submodule.span ℝ (range fun a : Eₙ ⊕ (Eₙ × Eₙ) =>
      Gluing.derivativeColumnsInChart e f a x) = ⊤ := by

  let cin := EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin n)
  let cout := EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin q)
  let v (i : Fin n) : Eₙ := cin.symm (Pi.single i 1)
  have hmap : Submodule.span ℝ
      (range fun k => cout.symm (fun a => coordinatePartials
        (fun z => euclideanChartCoordinates e f z a) (words k) (cin (e x)))) = ⊤ := by
    let row (k : ι) (a : Fin q) := coordinatePartials
      (fun z => euclideanChartCoordinates e f z a) (words k) (cin (e x))
    let T : (Fin q → ℝ) →ₗ[ℝ] Fq := cout.symm.toLinearEquiv.toLinearMap
    have hspan' : Submodule.span ℝ (range row) = ⊤ := hspan
    change Submodule.span ℝ (range (T ∘ row)) = ⊤
    rw [range_comp, ← Submodule.map_span, hspan', Submodule.map_top]
    exact LinearMap.range_eq_top.mpr cout.symm.surjective
  apply top_unique
  rw [← hmap]
  apply Submodule.span_mono
  rintro _ ⟨k, rfl⟩
  rcases hword k with ⟨i, hi⟩ | ⟨i, j, hij⟩
  · refine ⟨Sum.inl (v i), cout.injective ?_⟩
    rw [ContinuousLinearEquiv.apply_symm_apply]
    funext a
    rw [hi, coordinatePartials_chart_eq_iteratedFDeriv e he f hx]
    change (fderiv ℝ ((f : M → Fq) ∘ e.symm) (e x) (v i)) a =
      (iteratedFDeriv ℝ 1 ((f : M → Fq) ∘ e.symm) (e x)
        (fun k => cin.symm (wordDirections [i] k))) a
    rw [iteratedFDeriv_one_apply]
    rfl
  · refine ⟨Sum.inr (v j, v i), cout.injective ?_⟩
    rw [ContinuousLinearEquiv.apply_symm_apply]
    funext a
    rw [hij, coordinatePartials_chart_eq_iteratedFDeriv e he f hx]
    change (fderiv ℝ (fderiv ℝ ((f : M → Fq) ∘ e.symm)) (e x) (v j) (v i)) a =
      (iteratedFDeriv ℝ 2 ((f : M → Fq) ∘ e.symm) (e x)
        (fun k => cin.symm (wordDirections [i, j] k))) a
    rw [iteratedFDeriv_two_apply]
    rfl

open GenericRigidity.Exceptional in
/-- Spanning ordinary first and second partials in one compatible chart at each point
is the manifold spanning hypothesis for reconstruction of a single global motion. -/
theorem exists_motion_of_dense_ordinary_coordinate_span [PreconnectedSpace M]
    {ι : Type*} (words : ι → List (Fin n))
    (hword : ∀ k, (∃ i, words k = [i]) ∨ ∃ i j, words k = [i, j])
    (f g : SmoothMap) {good : Set M} (hgood : Dense good)
    (hspan : ∀ x : M, ∃ e : OpenPartialHomeomorph M Eₙ,
      e ∈ IsManifold.maximalAtlas 𝓘(ℝ, Eₙ) ∞ M ∧ x ∈ e.source ∧
      Submodule.span ℝ (range fun k a => coordinatePartials
        (fun z => euclideanChartCoordinates e f z a) (words k)
        (EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin n) (e x))) = ⊤)
    (hmotion : ∀ x ∈ good, ∃ (Q : Fq ≃ₗᵢ[ℝ] Fq) (b : Fq),
      g =ᶠ[𝓝 x] fun y => Q (f y) + b) :
    ∃ (Q : Fq ≃ₗᵢ[ℝ] Fq) (b : Fq), ∀ x, g x = Q (f x) + b := by
  apply Gluing.exists_global_motion_of_dense_local_motion_in_smooth_atlas
    f.contMDiff g.contMDiff _ hgood hmotion
  intro x
  obtain ⟨e, he, hx, hspan⟩ := hspan x
  refine ⟨e, he, hx, ?_⟩
  exact chartDerivativeSpan_of_ordinary_coordinateSpan words hword e he f hx hspan

open GenericRigidity.Exceptional in
omit [IsManifold 𝓘(ℝ, Eₙ) ∞ M] in
/-- Converting scalar chart coordinates back to the Euclidean target recovers
the actual manifold map in the ordinary chart parametrization. -/
theorem toLp_euclideanChartCoordinates
    (e : OpenPartialHomeomorph M Eₙ) (f : SmoothMap) (y : Fin n → ℝ) :
    WithLp.toLp 2 (euclideanChartCoordinates e f y) = f (ordinaryChartParam e y) := by
  simp only [euclideanChartCoordinates, ordinaryChartParam, EuclideanSpace.equiv,
    PiLp.coe_continuousLinearEquiv, PiLp.coe_symm_continuousLinearEquiv, WithLp.toLp_ofLp]


omit [IsManifold 𝓘(ℝ, Eₙ) ∞ M] in
/-- An inner-product-preserving affine germ in scalar coordinates is a genuine
Euclidean motion germ on the manifold. -/
theorem eventuallyEq_manifold_of_euclideanChartMotion
    (e : OpenPartialHomeomorph M Eₙ) (f g : SmoothMap) {x : M} (hx : x ∈ e.source)
    (A : Fq →L[ℝ] Fq) (b : Fq) (hA : ∀ u v, ⟪A u, A v⟫ = ⟪u, v⟫)
    (h : (fun y => g (ordinaryChartParam e y)) =ᶠ[
        𝓝 (EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin n) (e x))]
      fun y => A (f (ordinaryChartParam e y)) + b) :
    ∃ Q : Fq ≃ₗᵢ[ℝ] Fq, g =ᶠ[𝓝 x] fun y => Q (f y) + b := by
  let L := A.toLinearMap.isometryOfInner hA
  let Q := LinearIsometryEquiv.ofSurjective L (LinearMap.surjective_of_injective L.injective)
  refine ⟨Q, ?_⟩
  let cin := EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin n)
  have hnear := (cin.continuous.continuousAt.comp (e.continuousAt hx)).tendsto.eventually h
  filter_upwards [hnear, e.open_source.mem_nhds hx] with y hy hye
  have hparam : ordinaryChartParam e (cin (e y)) = y := by
    change e.symm (cin.symm (cin (e y))) = y
    rw [ContinuousLinearEquiv.symm_apply_apply, e.left_inv hye]
  change g y = A (f y) + b
  simpa only [comp_apply, hparam] using hy

end
end GenericRigidity








