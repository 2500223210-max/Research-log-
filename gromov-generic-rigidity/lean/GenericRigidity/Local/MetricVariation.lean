module

public import Mathlib.Analysis.Calculus.FDeriv.Symmetric
public import Mathlib.Analysis.Calculus.Deriv.Add
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Analysis.InnerProductSpace.Calculus
public import Mathlib.Analysis.InnerProductSpace.PiL2

public section

open Filter
open scoped Topology

namespace GenericRigidity

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]

/-- First variation of the pullback metric along `f + t W`, evaluated on two
source directions. Only differentiability at the source point is needed. -/
theorem hasDerivAt_metric_variation {f W : E → F} {x : E}
    (hf : DifferentiableAt ℝ f x) (hW : DifferentiableAt ℝ W x) (v w : E) :
    HasDerivAt (fun t : ℝ =>
      inner ℝ (fderiv ℝ (fun y => f y + t • W y) x v)
        (fderiv ℝ (fun y => f y + t • W y) x w))
      (inner ℝ (fderiv ℝ f x v) (fderiv ℝ W x w) +
        inner ℝ (fderiv ℝ W x v) (fderiv ℝ f x w)) 0 := by
  have hlin (a : E) :
      HasDerivAt (fun t : ℝ => fderiv ℝ f x a + t • fderiv ℝ W x a) (fderiv ℝ W x a) 0 := by
    have hv : HasDerivAt (fun t : ℝ => t • fderiv ℝ W x a) (fderiv ℝ W x a) 0 := by
      simpa only [one_smul] using (hasDerivAt_id' (0 : ℝ)).smul_const (fderiv ℝ W x a)
    exact (hasDerivAt_const_add_iff (fderiv ℝ f x a)).2 hv
  have hd (t : ℝ) (a : E) : fderiv ℝ (fun y => f y + t • W y) x a =
      fderiv ℝ f x a + t • fderiv ℝ W x a := by
    change fderiv ℝ (f + t • W) x a = _
    rw [fderiv_add hf (hW.const_smul t), fderiv_const_smul hW t]
    rfl
  simpa only [hd, zero_smul, add_zero] using (hlin v).inner ℝ (hlin w)

/-- Varying only component `a` adds the symmetrized product of its differential
with the differential of the scalar variation. -/
theorem hasDerivAt_metric_single_variation {q : ℕ} {f : E → EuclideanSpace ℝ (Fin q)}
    {φ : E → ℝ} {x : E} (hf : DifferentiableAt ℝ f x) (hφ : DifferentiableAt ℝ φ x)
    (a : Fin q) (v w : E) :
    HasDerivAt (fun t : ℝ =>
      inner ℝ (fderiv ℝ (fun y => f y + t • (φ y • EuclideanSpace.single a 1)) x v)
        (fderiv ℝ (fun y => f y + t • (φ y • EuclideanSpace.single a 1)) x w))
      ((fderiv ℝ φ x w) * (fderiv ℝ f x v) a + (fderiv ℝ φ x v) * (fderiv ℝ f x w) a) 0 := by
  have hW := hφ.smul_const (EuclideanSpace.single a (1 : ℝ))
  simpa [fderiv_smul_const hφ, real_inner_smul_left, real_inner_smul_right,
    EuclideanSpace.inner_single_left, EuclideanSpace.inner_single_right] using
    hasDerivAt_metric_variation hf hW v w

/-- The tangential variation of the metric is the symmetrized derivative of
the one-form `⟨W,df⟩` minus its second-derivative term. -/
theorem hasDerivAt_metric_tangential_variation {f W : E → F} {x : E}
    (hf : ContDiffAt ℝ 2 f x) (hW : DifferentiableAt ℝ W x) (v w : E) :
    HasDerivAt (fun t : ℝ =>
      inner ℝ (fderiv ℝ (fun y => f y + t • W y) x v)
        (fderiv ℝ (fun y => f y + t • W y) x w))
      (fderiv ℝ (fun y => inner ℝ (W y) (fderiv ℝ f y w)) x v +
        fderiv ℝ (fun y => inner ℝ (W y) (fderiv ℝ f y v)) x w -
        2 * inner ℝ (W x) (fderiv ℝ (fderiv ℝ f) x v w)) 0 := by
  have hDf := (hf.fderiv_right (m := 1) le_rfl).differentiableAt one_ne_zero
  have hcol (a : E) : DifferentiableAt ℝ (fun y => fderiv ℝ f y a) x :=
    (ContinuousLinearMap.apply ℝ F a).differentiableAt.comp x hDf
  have hdcol (a b : E) :
      fderiv ℝ (fun y => fderiv ℝ f y a) x b = fderiv ℝ (fderiv ℝ f) x b a :=
    DFunLike.congr_fun ((ContinuousLinearMap.apply ℝ F a).hasFDerivAt.comp x hDf.hasFDerivAt).fderiv b
  have hsym := hf.isSymmSndFDerivAt (by simp) w v
  rw [fderiv_inner_apply ℝ hW (hcol w), fderiv_inner_apply ℝ hW (hcol v),
    hdcol, hdcol, hsym, real_inner_comm (fderiv ℝ f x v) (fderiv ℝ W x w)]
  convert hasDerivAt_metric_variation (hf.differentiableAt (by decide)) hW v w using 1
  ring

/-- Subtract the scalar-component variation from the tangential variation when
the one-form of the tangential field is `φ du` near the point. The remaining
second derivative is the Hessian term used in the common-symbol argument. -/
theorem metric_variation_sub_scalar_eq_hessian {f W : E → F} {φ u : E → ℝ} {x : E}
    (hf : ContDiffAt ℝ 2 f x) (hW : DifferentiableAt ℝ W x)
    (hu : ContDiffAt ℝ 2 u x) (hφ : DifferentiableAt ℝ φ x)
    (hdual : ∀ a : E, (fun y => inner ℝ (W y) (fderiv ℝ f y a)) =ᶠ[𝓝 x]
      fun y => φ y * fderiv ℝ u y a) (v w : E) :
    inner ℝ (fderiv ℝ f x v) (fderiv ℝ W x w) +
      inner ℝ (fderiv ℝ W x v) (fderiv ℝ f x w) -
      (fderiv ℝ φ x w * fderiv ℝ u x v + fderiv ℝ φ x v * fderiv ℝ u x w) =
      2 * (φ x * fderiv ℝ (fderiv ℝ u) x v w -
        inner ℝ (W x) (fderiv ℝ (fderiv ℝ f) x v w)) := by
  have hd := (hasDerivAt_metric_variation (hf.differentiableAt (by decide)) hW v w).unique
    (hasDerivAt_metric_tangential_variation hf hW v w)
  have hDu := (hu.fderiv_right (m := 1) le_rfl).differentiableAt one_ne_zero
  have hcol (a : E) : DifferentiableAt ℝ (fun y => fderiv ℝ u y a) x :=
    (ContinuousLinearMap.apply ℝ ℝ a).differentiableAt.comp x hDu
  have hdcol (a b : E) :
      fderiv ℝ (fun y => fderiv ℝ u y a) x b = fderiv ℝ (fderiv ℝ u) x b a :=
    DFunLike.congr_fun ((ContinuousLinearMap.apply ℝ ℝ a).hasFDerivAt.comp x hDu.hasFDerivAt).fderiv b
  have hprod (a b : E) :
      fderiv ℝ (fun y => φ y * fderiv ℝ u y a) x b =
        fderiv ℝ φ x b * fderiv ℝ u x a + φ x * fderiv ℝ (fderiv ℝ u) x b a := by
    rw [fderiv_fun_mul hφ (hcol a)]
    simp [hdcol, mul_comm, add_comm]
  rw [hd, (hdual w).fderiv_eq, (hdual v).fderiv_eq, hprod, hprod,
    hu.isSymmSndFDerivAt (by simp) w v]
  ring

end GenericRigidity
