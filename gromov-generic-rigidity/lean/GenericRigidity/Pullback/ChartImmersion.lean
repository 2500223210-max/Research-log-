module

public import GenericRigidity.Pullback.CoordinateJets

/-! # Injectivity of the differential in ordinary coordinates -/

public section

open Set
open scoped Manifold ContDiff Topology

namespace GenericRigidity

variable {E F G M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [NormedAddCommGroup G] [InnerProductSpace ℝ G]
  [TopologicalSpace M] [ChartedSpace E M]

/-- At a point where two pullback metrics agree their differentials have the same kernel. -/
theorem ker_mvfderiv_eq_of_pullbackMetric_eq_at
    {f : C^∞⟮𝓘(ℝ,E), M; 𝓘(ℝ,F), F⟯} {g : C^∞⟮𝓘(ℝ,E), M; 𝓘(ℝ,G), G⟯} {x : M}
    (h : pullbackMetric f x = pullbackMetric g x) :
    (mvfderiv 𝓘(ℝ,E) f x).ker = (mvfderiv 𝓘(ℝ,E) g x).ker := by
  ext v
  change mvfderiv 𝓘(ℝ,E) f x v = 0 ↔ mvfderiv 𝓘(ℝ,E) g x v = 0
  rw [← pullbackMetric_self_eq_zero_iff, ← pullbackMetric_self_eq_zero_iff, h]

theorem injective_mvfderiv_iff_of_pullbackMetric_eq_at
    {f : C^∞⟮𝓘(ℝ,E), M; 𝓘(ℝ,F), F⟯} {g : C^∞⟮𝓘(ℝ,E), M; 𝓘(ℝ,G), G⟯} {x : M}
    (h : pullbackMetric f x = pullbackMetric g x) :
    Function.Injective (mvfderiv 𝓘(ℝ,E) f x) ↔ Function.Injective (mvfderiv 𝓘(ℝ,E) g x) := by
  change Function.Injective (mvfderiv 𝓘(ℝ,E) f x).toLinearMap ↔
    Function.Injective (mvfderiv 𝓘(ℝ,E) g x).toLinearMap
  rw [← LinearMap.ker_eq_bot, ← LinearMap.ker_eq_bot, ker_mvfderiv_eq_of_pullbackMetric_eq_at h]

variable {n q : ℕ} [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
  {c : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n))}
  {f : C^∞⟮𝓘(ℝ, EuclideanSpace ℝ (Fin n)), M; 𝓘(ℝ, EuclideanSpace ℝ (Fin q)), EuclideanSpace ℝ (Fin q)⟯}

/-- The ordinary Jacobian in a compatible chart is injective exactly at the immersion points. -/
theorem injective_fderiv_ordinaryChartMap_iff
    (hc : c ∈ IsManifold.maximalAtlas 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M)
    {x : Fin n → ℝ} (hx : WithLp.toLp 2 x ∈ c.target) :
    Function.Injective (fderiv ℝ (ordinaryChartMap c f) x) ↔
      Function.Injective (mvfderiv 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) f (ordinaryChartParam c x)) := by
  let X := (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin n => ℝ)).symm
  let Y := PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin q => ℝ)
  let I := 𝓘(ℝ, EuclideanSpace ℝ (Fin n))
  have he : c.MDifferentiable I I :=
    ⟨fun y hy => ((contMDiffAt_of_mem_maximalAtlas hc hy).mdifferentiableAt (by simp)).mdifferentiableWithinAt,
     fun y hy => ((contMDiffAt_symm_of_mem_maximalAtlas hc hy).mdifferentiableAt (by simp)).mdifferentiableWithinAt⟩
  let A (v : Fin n → ℝ) := mfderiv I I c.symm (X x) ((NormedSpace.fromTangentSpace (𝕜 := ℝ) (X x)).symm (X v))
  have hA : Function.Bijective A := (he.symm.mfderiv_bijective hx).comp
    ((NormedSpace.fromTangentSpace (𝕜 := ℝ) (X x)).symm.bijective.comp X.bijective)
  have hd := mvfderiv_comp_apply (X x) (f.contMDiff.mdifferentiableAt (by simp))
    (he.mdifferentiableAt_symm hx)
  let F := (f : M → EuclideanSpace ℝ (Fin q)) ∘ c.symm
  have hF : DifferentiableAt ℝ F (X x) :=
    ((f.contMDiff.mdifferentiableAt (by simp)).comp _ (he.mdifferentiableAt_symm hx)).differentiableAt
  have hJ (v : Fin n → ℝ) : fderiv ℝ (ordinaryChartMap c f) x v =
      Y (mvfderiv I f (ordinaryChartParam c x) (A v)) := by
    change fderiv ℝ (Y ∘ F ∘ X) x v = _
    rw [fderiv_comp _ Y.differentiableAt (hF.comp _ X.differentiableAt),
      fderiv_comp _ hF X.differentiableAt, Y.fderiv, X.fderiv]
    change Y (fderiv ℝ F (X x) (X v)) = Y _
    apply congrArg Y
    change fderiv ℝ F (X x) (X v) = mvfderiv I f (c.symm (X x)) (A v)
    dsimp [I] at hd
    simpa only [A, F, I, mvfderiv_eq_fderiv, ContinuousLinearMap.comp_apply, ContinuousLinearEquiv.coe_coe,
      ContinuousLinearEquiv.symm_apply_apply, ContinuousLinearEquiv.apply_symm_apply] using
      hd ((NormedSpace.fromTangentSpace (𝕜 := ℝ) (X x)).symm (X v))
  constructor
  · intro h v w hvw
    obtain ⟨a, rfl⟩ := hA.surjective v
    obtain ⟨b, rfl⟩ := hA.surjective w
    exact congrArg A (h (by rw [hJ, hJ, hvw]))
  · intro h v w hEq
    rw [hJ, hJ] at hEq
    exact hA.injective (h (Y.injective hEq))

/-- Maps with equal pullback metrics have the same immersion locus in chart coordinates. -/
theorem injective_fderiv_ordinaryChartMap_iff_of_pullbackMetric_eq {r : ℕ}
    {g : C^∞⟮𝓘(ℝ, EuclideanSpace ℝ (Fin n)), M; 𝓘(ℝ, EuclideanSpace ℝ (Fin r)), EuclideanSpace ℝ (Fin r)⟯}
    (hfg : pullbackMetric f = pullbackMetric g)
    (hc : c ∈ IsManifold.maximalAtlas 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M)
    {x : Fin n → ℝ} (hx : WithLp.toLp 2 x ∈ c.target) :
    Function.Injective (fderiv ℝ (ordinaryChartMap c f) x) ↔
      Function.Injective (fderiv ℝ (ordinaryChartMap c g) x) := by
  rw [injective_fderiv_ordinaryChartMap_iff hc hx, injective_fderiv_ordinaryChartMap_iff hc hx]
  exact injective_mvfderiv_iff_of_pullbackMetric_eq_at (congrFun hfg _)

end GenericRigidity
