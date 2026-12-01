module

public import GenericRigidity.Congruence
public import GenericRigidity.Pullback.Products

public section

open scoped Manifold ContDiff

namespace GenericRigidity

variable {E M F H K : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [TopologicalSpace M] [ChartedSpace E M]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F]
    [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    [NormedAddCommGroup K] [InnerProductSpace ℝ K]

/-- If a map is determined by its metric up to a motion in `K`, its orthogonal
projection to `F` has the same property in `F`. Complete a comparison map using
the original second component, then cancel the common summand in chord lengths. -/
theorem exists_motion_of_rigid_lift (e : K ≃ₗᵢ[ℝ] WithLp 2 (F × H))
    (u : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, K), K⟯)
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) (h : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, H), H⟯)
    (hu : ∀ x, e (u x) = smoothPair f h x)
    (hrigid : ∀ w : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, K), K⟯, pullbackMetric w = pullbackMetric u →
      ∃ (Q : K ≃ₗᵢ[ℝ] K) (b : K), ∀ x, w x = Q (u x) + b)
    (g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) (hgf : pullbackMetric g = pullbackMetric f) :
    ∃ (Q : F ≃ₗᵢ[ℝ] F) (b : F), ∀ x, g x = Q (f x) + b := by
  let w : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, K), K⟯ :=
    ⟨fun x => e.symm (smoothPair g h x),
      e.symm.toContinuousLinearEquiv.contDiff.comp_contMDiff (smoothPair g h).contMDiff⟩
  have hwu : pullbackMetric w = pullbackMetric u := calc
    pullbackMetric w = pullbackMetric (smoothPair g h) :=
      pullbackMetric_eq_of_isometricEmbedding _ _ e.symm.toLinearIsometry 0
        (fun x => (add_zero _).symm)
    _ = pullbackMetric (smoothPair f h) := pullbackMetric_common_padding g f h hgf
    _ = pullbackMetric u :=
      pullbackMetric_eq_of_isometricEmbedding _ _ e.toLinearIsometry 0
        (fun x => (hu x).symm.trans (add_zero _).symm)
  obtain ⟨Q, b, hw⟩ := hrigid w hwu
  apply exists_motion_of_common_padding f g h (e.symm.trans (Q.trans e)) (e b)
  intro x
  calc
    WithLp.toLp 2 (g x, h x) = e (w x) := (e.apply_symm_apply _).symm
    _ = e (Q (u x)) + e b := by rw [hw, map_add]
    _ = (e.symm.trans (Q.trans e)) (WithLp.toLp 2 (f x, h x)) + e b := by
      change _ = e (Q (e.symm (smoothPair f h x))) + e b
      rw [← hu, e.symm_apply_apply]

end GenericRigidity
