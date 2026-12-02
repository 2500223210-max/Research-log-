module

public import Mathlib.Analysis.InnerProductSpace.LinearMap
public import Mathlib.Geometry.Manifold.ContMDiffMFDeriv
public import Mathlib.Geometry.Manifold.MFDeriv.NormedSpace

@[expose] public section

open scoped Manifold ContDiff

namespace GenericRigidity

variable {E F M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F]
  [TopologicalSpace M] [ChartedSpace E M]

/-- The pullback of the real inner product, as a field of continuous bilinear forms.
The form can be degenerate at a singular point of the map. -/
noncomputable def pullbackMetric
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) (x : M) :
    TangentSpace 𝓘(ℝ, E) x →L[ℝ] TangentSpace 𝓘(ℝ, E) x →L[ℝ] ℝ :=
  letI : IsNormableSpace ℝ (TangentSpace 𝓘(ℝ, E) x) := instIsNormableSpaceTangentSpace 𝓘(ℝ, E) x
  (innerSL ℝ).bilinearComp (mvfderiv 𝓘(ℝ, E) f x) (mvfderiv 𝓘(ℝ, E) f x)

@[simp] theorem pullbackMetric_apply
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) (x : M)
    (v w : TangentSpace 𝓘(ℝ, E) x) :
    pullbackMetric f x v w = inner ℝ (mvfderiv 𝓘(ℝ, E) f x v)
      (mvfderiv 𝓘(ℝ, E) f x w) := rfl

theorem pullbackMetric_symm (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) (x : M)
    (v w : TangentSpace 𝓘(ℝ, E) x) :
    pullbackMetric f x v w = pullbackMetric f x w v :=
  real_inner_comm _ _

theorem pullbackMetric_self_nonneg (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (x : M) (v : TangentSpace 𝓘(ℝ, E) x) : 0 ≤ pullbackMetric f x v v :=
  real_inner_self_nonneg

/-- The null directions of the pullback are precisely the kernel of the differential. -/
theorem pullbackMetric_self_eq_zero_iff (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (x : M) (v : TangentSpace 𝓘(ℝ, E) x) :
    pullbackMetric f x v v = 0 ↔ mvfderiv 𝓘(ℝ, E) f x v = 0 :=
  inner_self_eq_zero

/-- Equality of the fields amounts to agreement of all tangent-vector inner products,
even when the two maps have different target spaces. -/
theorem pullbackMetric_eq_iff
    {G : Type*} [NormedAddCommGroup G] [InnerProductSpace ℝ G]
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, G), G⟯) :
    pullbackMetric f = pullbackMetric g ↔
      ∀ x (v w : TangentSpace 𝓘(ℝ, E) x),
        inner ℝ (mvfderiv 𝓘(ℝ, E) f x v) (mvfderiv 𝓘(ℝ, E) f x w) =
        inner ℝ (mvfderiv 𝓘(ℝ, E) g x v) (mvfderiv 𝓘(ℝ, E) g x w) := by
  constructor
  · intro h x v w
    change pullbackMetric f x v w = pullbackMetric g x v w
    rw [h]
  · intro h
    funext x
    exact ContinuousLinearMap.ext fun v => ContinuousLinearMap.ext fun w => h x v w

/-- Isometrically embedding the target and translating preserves the pullback metric.
This also applies to coordinate inclusions into a larger Euclidean target. -/
theorem pullbackMetric_eq_of_isometricEmbedding
    {G : Type*} [NormedAddCommGroup G] [InnerProductSpace ℝ G]
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, G), G⟯)
    (Q : F →ₗᵢ[ℝ] G) (b : G) (hg : ∀ x, g x = Q (f x) + b) :
    pullbackMetric g = pullbackMetric f := by
  let A : F → G := fun y => Q y + b
  have hA (y : F) : HasFDerivAt A Q.toContinuousLinearMap y :=
    Q.toContinuousLinearMap.hasFDerivAt.add_const b
  have hg' : (g : M → G) = A ∘ (f : M → F) := funext hg
  have hd (x : M) (v : TangentSpace 𝓘(ℝ, E) x) :
      mvfderiv 𝓘(ℝ, E) g x v = Q (mvfderiv 𝓘(ℝ, E) f x v) := by
    rw [hg', mvfderiv_comp_apply x (hA (f x)).differentiableAt.mdifferentiableAt
      (f.contMDiff.mdifferentiableAt (by simp)), mvfderiv_eq_fderiv, (hA (f x)).fderiv]
    rfl
  apply (pullbackMetric_eq_iff g f).2
  intro x v w
  simp only [hd, Q.inner_map_map]

/-- A fixed orthogonal transformation followed by a translation preserves the pullback metric. -/
theorem pullbackMetric_eq_of_rigidMotion
    (f g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (Q : F ≃ₗᵢ[ℝ] F) (b : F) (hg : ∀ x, g x = Q (f x) + b) :
    pullbackMetric g = pullbackMetric f :=
  pullbackMetric_eq_of_isometricEmbedding f g Q.toLinearIsometry b hg

end GenericRigidity
