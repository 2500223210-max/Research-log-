module

public import GenericRigidity.Pullback
public import Mathlib.Analysis.InnerProductSpace.ProdL2

@[expose] public section

open scoped Manifold ContDiff

namespace GenericRigidity

/-- Split the first `q` and last `r` Euclidean coordinates orthogonally. -/
noncomputable def euclideanFinAddIsometry (q r : ℕ) :
    EuclideanSpace ℝ (Fin (q + r)) ≃ₗᵢ[ℝ]
      WithLp 2 (EuclideanSpace ℝ (Fin q) × EuclideanSpace ℝ (Fin r)) :=
  (LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ finSumFinEquiv.symm).trans
    (PiLp.sumPiLpEquivProdLpPiLp 2 _)

variable {E M F H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [TopologicalSpace M] [ChartedSpace E M]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    [NormedAddCommGroup H] [InnerProductSpace ℝ H]

/-- Pair two smooth maps using the orthogonal product inner product. -/
noncomputable def smoothPair (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (h : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, H), H⟯) :
    C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, WithLp 2 (F × H)), WithLp 2 (F × H)⟯ :=
  ⟨fun x => WithLp.toLp 2 (f x, h x),
    (WithLp.prodContinuousLinearEquiv 2 ℝ F H).symm.contDiff.comp_contMDiff
      (f.contMDiff.prodMk_space h.contMDiff)⟩

@[simp] theorem smoothPair_apply (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (h : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, H), H⟯) (x : M) :
    smoothPair f h x = WithLp.toLp 2 (f x, h x) := rfl

private theorem mvfderiv_comp_linear {G K : Type*} [NormedAddCommGroup G] [NormedSpace ℝ G]
    [NormedAddCommGroup K] [NormedSpace ℝ K] (L : G →L[ℝ] K)
    (u : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, G), G⟯) (x : M) (v : TangentSpace 𝓘(ℝ, E) x) :
    mvfderiv 𝓘(ℝ, E) (L ∘ (u : M → G)) x v = L (mvfderiv 𝓘(ℝ, E) u x v) := by
  rw [mvfderiv_comp_apply x L.differentiableAt.mdifferentiableAt
    (u.contMDiff.mdifferentiableAt (by simp)), mvfderiv_eq_fderiv, L.hasFDerivAt.fderiv]
  rfl

/-- The differential of an orthogonal pair has the two component differentials. -/
theorem mvfderiv_smoothPair (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (h : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, H), H⟯) (x : M) (v : TangentSpace 𝓘(ℝ, E) x) :
    mvfderiv 𝓘(ℝ, E) (smoothPair f h) x v =
      WithLp.toLp 2 (mvfderiv 𝓘(ℝ, E) f x v, mvfderiv 𝓘(ℝ, E) h x v) := by
  apply WithLp.ofLp_injective 2
  exact Prod.ext
    (mvfderiv_comp_linear (WithLp.fstL 2 ℝ F H) (smoothPair f h) x v).symm
    (mvfderiv_comp_linear (WithLp.sndL 2 ℝ F H) (smoothPair f h) x v).symm

/-- Pulling back the product inner product adds the two pullback forms pointwise. -/
theorem pullbackMetric_smoothPair (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (h : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, H), H⟯) :
    pullbackMetric (smoothPair f h) = pullbackMetric f + pullbackMetric h := by
  funext x
  apply ContinuousLinearMap.ext
  intro v
  apply ContinuousLinearMap.ext
  intro w
  rw [pullbackMetric_apply, mvfderiv_smoothPair, mvfderiv_smoothPair]
  rfl

/-- Adding the same smooth padding preserves equality of induced metrics. -/
theorem pullbackMetric_common_padding (f g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (h : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, H), H⟯) (hfg : pullbackMetric f = pullbackMetric g) :
    pullbackMetric (smoothPair f h) = pullbackMetric (smoothPair g h) := by
  rw [pullbackMetric_smoothPair, pullbackMetric_smoothPair, hfg]

end GenericRigidity
