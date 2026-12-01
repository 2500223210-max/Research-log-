module

public import GenericRigidity.Jets.GramHessian

@[expose] public section
noncomputable section
namespace GenericRigidity.Jets

open Matrix Set Filter Submodule
open scoped Matrix Topology ContDiff

variable {n q : ℕ}

def tangentProjector (J : Matrix (Fin q) (Fin n) ℝ) : Matrix (Fin q) (Fin q) ℝ :=
  J * (Jᵀ * J)⁻¹ * Jᵀ

/-- Projection onto the orthogonal complement of the derivative columns. -/
def normalProjector (J : Matrix (Fin q) (Fin n) ℝ) : Matrix (Fin q) (Fin q) ℝ :=
  1 - tangentProjector J

theorem tangentProjector_transpose (J : Matrix (Fin q) (Fin n) ℝ) :
    (tangentProjector J)ᵀ = tangentProjector J := by
  simp [tangentProjector, Matrix.transpose_mul, Matrix.transpose_nonsing_inv, Matrix.mul_assoc]

theorem normalProjector_transpose (J : Matrix (Fin q) (Fin n) ℝ) :
    (normalProjector J)ᵀ = normalProjector J := by
  simp [normalProjector, tangentProjector_transpose]

theorem normalProjector_mul_jacobian (J : Matrix (Fin q) (Fin n) ℝ)
    (h : (Jᵀ * J).det ≠ 0) : normalProjector J * J = 0 := by
  unfold normalProjector tangentProjector
  rw [Matrix.sub_mul, Matrix.one_mul, Matrix.mul_assoc _ Jᵀ J,
    Matrix.nonsing_inv_mul_cancel_right _ _ (isUnit_iff_ne_zero.mpr h), sub_self]

theorem transpose_mul_normalProjector (J : Matrix (Fin q) (Fin n) ℝ)
    (h : (Jᵀ * J).det ≠ 0) : Jᵀ * normalProjector J = 0 := by
  simpa only [Matrix.transpose_mul, normalProjector_transpose, Matrix.transpose_zero] using
    congrArg Matrix.transpose (normalProjector_mul_jacobian J h)

theorem normalProjector_idempotent (J : Matrix (Fin q) (Fin n) ℝ) (h : (Jᵀ * J).det ≠ 0) :
    normalProjector J * normalProjector J = normalProjector J := by
  conv_lhs => rhs; unfold normalProjector tangentProjector
  rw [mul_sub, mul_one, ← Matrix.mul_assoc, ← Matrix.mul_assoc,
    normalProjector_mul_jacobian J h, Matrix.zero_mul, Matrix.zero_mul, sub_zero]

/-- Ordered ordinary second derivative, with all q target components. -/
def secondDerivativeVector (F : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) (i j : Fin n) : Fin q → ℝ :=
  fun a => coordDeriv j (coordDeriv i (fun z => F z a)) x

def scalarResidual (F : (Fin n → ℝ) → Fin q → ℝ) (u : (Fin n → ℝ) → ℝ) (x : Fin n → ℝ)
    (b : Sym2 (Fin n)) : ℝ := hessianResidual F (tangentGradientField F u) u b x

def componentHessianSpan (F : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) :
    Submodule ℝ (Sym2 (Fin n) → ℝ) :=
  Submodule.span ℝ (Set.range fun a => scalarResidual F (fun y => F y a) x)

private theorem coordDeriv_comm_on {u : (Fin n → ℝ) → ℝ} {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    {x : Fin n → ℝ} (hx : x ∈ U) (hu : ContDiffOn ℝ ∞ u U) (i j : Fin n) :
    coordDeriv j (coordDeriv i u) x = coordDeriv i (coordDeriv j u) x := by
  obtain ⟨g,hg,he⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hx hu
  have h₁ := (coordinatePartials_eventuallyEq he [i,j]).eq_of_nhds
  have h₂ := (coordinatePartials_eventuallyEq he [j,i]).eq_of_nhds
  exact h₁.symm.trans ((congrFun (coordDeriv_comm hg i j) x).trans h₂)

theorem scalarResidual_apply_on {F : (Fin n → ℝ) → Fin q → ℝ} {u : (Fin n → ℝ) → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hF : ContDiffOn ℝ ∞ F U) (hu : ContDiffOn ℝ ∞ u U) (i j : Fin n) :
    scalarResidual F u x (Sym2.mk i j) =
      coordDeriv j (coordDeriv i u) x - secondDerivativeVector F x i j ⬝ᵥ tangentGradientField F u x := by
  have hs : secondPair F (tangentGradientField F u) j i x = secondPair F (tangentGradientField F u) i j x := by
    apply Finset.sum_congr rfl
    intro b _
    rw [coordDeriv_comm_on hU hx ((contDiffOn_pi.mp hF) b) j i]
  simp only [scalarResidual, hessianResidual, Sym2.lift_mk]
  rw [hs, coordDeriv_comm_on hU hx hu j i]
  change (_ - _ + (_ - _)) / 2 = _ - secondPair F (tangentGradientField F u) i j x
  ring

private theorem tangentGradientField_component (F : (Fin n → ℝ) → Fin q → ℝ)
    (x : Fin n → ℝ) (a : Fin q) :
    tangentGradientField F (fun z => F z a) x = (tangentProjector (coordinateJacobian F x)).col a := by
  let J := coordinateJacobian F x
  rw [← Matrix.mulVec_single_one]
  unfold tangentProjector tangentGradientField coordinateGram
  rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, Matrix.mulVec_single_one]
  rfl

/-- The residual for component a is precisely the ath coordinate of the
projected ordinary second derivative. -/
theorem componentResidual_eq_normalProjector {F : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hF : ContDiffOn ℝ ∞ F U) (a : Fin q) (i j : Fin n) :
    scalarResidual F (fun z => F z a) x (Sym2.mk i j) =
      (normalProjector (coordinateJacobian F x) *ᵥ secondDerivativeVector F x i j) a := by
  let J := coordinateJacobian F x
  let v := secondDerivativeVector F x i j
  rw [scalarResidual_apply_on hU hx hF ((contDiffOn_pi.mp hF) a), tangentGradientField_component,
    normalProjector, Matrix.sub_mulVec, Matrix.one_mulVec]
  change v a - v ⬝ᵥ (tangentProjector J).col a = v a - (tangentProjector J *ᵥ v) a
  congr 1
  rw [← Matrix.vecMul_transpose (tangentProjector J) v, tangentProjector_transpose]
  rfl

/-- A single vector simultaneously matches the ordinary first derivatives and
the ordinary second derivatives of u at the marked point. -/
theorem exists_ordinary_matching_of_residual_mem {F : (Fin n → ℝ) → Fin q → ℝ}
    {u : (Fin n → ℝ) → ℝ} {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    {x : Fin n → ℝ} (hx : x ∈ U) (hF : ContDiffOn ℝ ∞ F U) (hu : ContDiffOn ℝ ∞ u U)
    (hinj : Function.Injective (fderiv ℝ F x))
    (hmem : scalarResidual F u x ∈ componentHessianSpan F x) :
    ∃ a : Fin q → ℝ, (∀ i, coordDeriv i u x = (coordinateJacobian F x).col i ⬝ᵥ a) ∧
      (∀ i j, coordDeriv j (coordDeriv i u) x = secondDerivativeVector F x i j ⬝ᵥ a) := by
  classical
  let J := coordinateJacobian F x
  let N := normalProjector J
  let t := tangentGradientField F u x
  have hdet := coordinateGram_det_ne_zero_of_injective
    (((hF x hx).contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp)) hinj
  obtain ⟨c,hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hmem
  refine ⟨t + N *ᵥ c, ?_, ?_⟩
  · intro i
    rw [dotProduct_add]
    have hzero : Jᵀ *ᵥ (N *ᵥ c) = 0 := by
      rw [Matrix.mulVec_mulVec, transpose_mul_normalProjector J hdet, Matrix.zero_mulVec]
    have hz : J.col i ⬝ᵥ (N *ᵥ c) = 0 := congrFun hzero i
    rw [hz,add_zero]
    exact (gradientPair_tangentGradientField u hdet i).symm
  · intro i j
    let v := secondDerivativeVector F x i j
    have hv := congrFun hc (Sym2.mk i j)
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, componentResidual_eq_normalProjector hU hx hF,
      scalarResidual_apply_on hU hx hF hu] at hv
    change c ⬝ᵥ (N *ᵥ v) = coordDeriv j (coordDeriv i u) x - v ⬝ᵥ t at hv
    have hsym : v ⬝ᵥ (N *ᵥ c) = c ⬝ᵥ (N *ᵥ v) := by
      simpa only [normalProjector_transpose] using Matrix.dotProduct_transpose_mulVec (normalProjector J) v c
    rw [dotProduct_add]
    change _ = v ⬝ᵥ t + v ⬝ᵥ (N *ᵥ c)
    rw [hsym, hv]
    ring

/-- At an immersion point the dimension of the component Hessian span is
bounded by the codimension. -/
theorem componentHessianSpan_finrank_le {F : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hF : ContDiffOn ℝ ∞ F U) (hinj : Function.Injective (fderiv ℝ F x)) :
    Module.finrank ℝ (componentHessianSpan F x) ≤ q - n := by
  classical
  let J := coordinateJacobian F x
  let T := Fintype.linearCombination ℝ (fun a : Fin q => scalarResidual F (fun z => F z a) x)
  have hd := ((hF x hx).contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp)
  have hdet := coordinateGram_det_ne_zero_of_injective hd hinj
  have he : J = LinearMap.toMatrix' (fderiv ℝ F x).toLinearMap := by
    ext a i
    simp [J, coordinateJacobian, coordDeriv, fderiv_apply hd]
  have hj : Function.Injective J.mulVecLin := by
    intro a b hab
    apply hinj
    simpa [he, Matrix.mulVecLin_apply] using hab
  have hker : LinearMap.range J.mulVecLin ≤ LinearMap.ker T := by
    rintro _ ⟨v,rfl⟩
    rw [LinearMap.mem_ker]
    funext b
    induction b using Sym2.inductionOn with
    | _ i j =>
      let w := secondDerivativeVector F x i j
      simp only [T, Fintype.linearCombination_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
        componentResidual_eq_normalProjector hU hx hF, Pi.zero_apply]
      change (J *ᵥ v) ⬝ᵥ (normalProjector J *ᵥ w) = 0
      have hs := Matrix.dotProduct_transpose_mulVec (normalProjector J) (J *ᵥ v) w
      rw [normalProjector_transpose] at hs
      rw [hs, Matrix.mulVec_mulVec, normalProjector_mul_jacobian J hdet, Matrix.zero_mulVec,
        dotProduct_zero]
  have hr := Submodule.finrank_mono hker
  rw [LinearMap.finrank_range_of_inj hj, Module.finrank_pi, Fintype.card_fin] at hr
  have hsum := T.finrank_range_add_finrank_ker
  rw [Module.finrank_pi, Fintype.card_fin] at hsum
  change Module.finrank ℝ (Submodule.span ℝ _) ≤ q - n
  rw [← Fintype.range_linearCombination]
  change Module.finrank ℝ (LinearMap.range T) ≤ q - n
  omega

end GenericRigidity.Jets
