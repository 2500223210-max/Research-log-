module

public import GenericRigidity.Jets.HessianSymbol

@[expose] public section
noncomputable section
namespace GenericRigidity.Jets

open MvPolynomial Set
open scoped ContDiff Matrix

variable {n q K : ℕ}

/-- Matrix of ordinary first partial derivatives, with target-indexed rows. -/
def coordinateJacobian (F : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) :
    Matrix (Fin q) (Fin n) ℝ := fun a i => coordDeriv i (fun z => F z a) x

/-- Gram matrix of the ordinary derivative columns. -/
def coordinateGram (F : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) :
    Matrix (Fin n) (Fin n) ℝ := (coordinateJacobian F x)ᵀ * coordinateJacobian F x

theorem coordinateGram_apply (F : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) (i j : Fin n) :
    coordinateGram F x i j = smoothMetric F i j x := rfl

/-- The tangent vector J(JᵀJ)⁻¹du in ambient coordinates. -/
def tangentGradientField (F : (Fin n → ℝ) → Fin q → ℝ) (u : (Fin n → ℝ) → ℝ)
    (x : Fin n → ℝ) : Fin q → ℝ :=
  coordinateJacobian F x *ᵥ ((coordinateGram F x)⁻¹ *ᵥ fun i => coordDeriv i u x)

theorem gradientPair_tangentGradientField {F : (Fin n → ℝ) → Fin q → ℝ} (u : (Fin n → ℝ) → ℝ)
    {x : Fin n → ℝ} (h : (coordinateGram F x).det ≠ 0) (i : Fin n) :
    gradientPair F (tangentGradientField F u) i x = coordDeriv i u x := by
  let J := coordinateJacobian F x
  let M := coordinateGram F x
  let d := fun i => coordDeriv i u x
  change (Jᵀ *ᵥ (J *ᵥ (M⁻¹ *ᵥ d))) i = d i
  rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec]
  change ((M * M⁻¹) *ᵥ d) i = d i
  rw [Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr h), Matrix.one_mulVec]

private theorem smoothDet {U : Set (Fin n → ℝ)}
    (M : (Fin n → ℝ) → Matrix (Fin n) (Fin n) ℝ)
    (hM : ∀ i j, ContDiffOn ℝ ∞ (fun x => M x i j) U) :
    ContDiffOn ℝ ∞ (fun x => (M x).det) U := by
  classical
  simp_rw [Matrix.det_apply']
  apply ContDiffOn.sum
  intro σ _
  apply contDiffOn_const.mul
  generalize hf : (Finset.univ : Finset (Fin n)) = s
  clear hf
  induction s using Finset.induction_on with
  | empty => simpa using (contDiffOn_const (c := (1 : ℝ)) : ContDiffOn ℝ ∞ (fun _ => (1:ℝ)) U)
  | insert a s ha ih => simpa [Finset.prod_insert ha] using (hM (σ a) a).mul ih

private theorem smoothInverse_entry {U : Set (Fin n → ℝ)}
    (M : (Fin n → ℝ) → Matrix (Fin n) (Fin n) ℝ)
    (hM : ∀ i j, ContDiffOn ℝ ∞ (fun x => M x i j) U)
    (hD : ∀ x ∈ U, (M x).det ≠ 0) (i j : Fin n) : ContDiffOn ℝ ∞ (fun x => (M x)⁻¹ i j) U := by
  classical
  simp_rw [Matrix.inv_def, Ring.inverse_eq_inv', Matrix.smul_apply, smul_eq_mul, Matrix.adjugate_apply]
  apply ((smoothDet M hM).inv hD).mul
  apply smoothDet
  intro k l
  by_cases hk : k = j
  · subst k
    simp [Matrix.updateRow_self, contDiffOn_const]
  · simpa only [Matrix.updateRow_ne hk] using hM k l

private theorem jacobian_smooth_entry {F : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) (hF : ContDiffOn ℝ ∞ F U) (a : Fin q) (i : Fin n) :
    ContDiffOn ℝ ∞ (fun x => coordinateJacobian F x a i) U :=
  contDiffOn_coordDeriv hU ((contDiffOn_pi.mp hF) a) i

theorem coordinateGram_smooth_entry {F : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) (hF : ContDiffOn ℝ ∞ F U) (i j : Fin n) :
    ContDiffOn ℝ ∞ (fun x => coordinateGram F x i j) U := by
  simp only [coordinateGram, Matrix.mul_apply, Matrix.transpose_apply]
  exact ContDiffOn.sum fun a _ => (jacobian_smooth_entry hU hF a i).mul (jacobian_smooth_entry hU hF a j)

theorem tangentGradientField_contDiffOn {F : (Fin n → ℝ) → Fin q → ℝ} {u : (Fin n → ℝ) → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) (hF : ContDiffOn ℝ ∞ F U)
    (hu : ContDiffOn ℝ ∞ u U) (hD : ∀ x ∈ U, (coordinateGram F x).det ≠ 0) :
    ContDiffOn ℝ ∞ (tangentGradientField F u) U := by
  apply contDiffOn_pi.mpr
  intro a
  simp only [tangentGradientField, Matrix.mulVec, dotProduct]
  apply ContDiffOn.sum
  intro i _
  apply (jacobian_smooth_entry hU hF a i).mul
  apply ContDiffOn.sum
  intro j _
  exact (smoothInverse_entry _ (coordinateGram_smooth_entry hU hF) hD i j).mul
    (contDiffOn_coordDeriv hU hu j)

theorem coordinateGram_det_ne_zero_of_injective {F : (Fin n → ℝ) → Fin q → ℝ} {x : Fin n → ℝ}
    (hd : DifferentiableAt ℝ F x) (hinj : Function.Injective (fderiv ℝ F x)) :
    (coordinateGram F x).det ≠ 0 := by
  classical
  let J := coordinateJacobian F x
  have he : J = LinearMap.toMatrix' (fderiv ℝ F x).toLinearMap := by
    ext a i
    simp [J, coordinateJacobian, coordDeriv, fderiv_apply hd]
  have hJ : Function.Injective J.mulVec := by
    intro a b hab
    apply hinj
    simpa [he] using hab
  have hker : LinearMap.ker (Jᵀ * J).mulVecLin = ⊥ := by
    rw [Matrix.ker_mulVecLin_transpose_mul_self,
      LinearMap.ker_eq_bot]
    exact hJ
  have hunit : IsUnit (Jᵀ * J) := Matrix.mulVec_injective_iff_isUnit.mp (LinearMap.ker_eq_bot.mp hker)
  exact isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det _).mp hunit)

/-- At every immersion point the inverse Gram construction supplies the matching
field on an open neighborhood, and the common symbol annihilates its Hessian residual. -/
theorem metricPrincipalSymbol_hessian_on {F G : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hF : ContDiffOn ℝ ∞ F U) (hG : ContDiffOn ℝ ∞ G U)
    (hinj : Function.Injective (fderiv ℝ F x))
    (hm : ∀ i j, EqOn (smoothMetric F i j) (smoothMetric G i j) U)
    (a : Fin q) (ξ : Fin n → ℝ) (P : MvPolynomial (MetricVariable n K) ℝ)
    (hP : aeval (metricJetFamily q K) P = 0) :
    metricPrincipalSymbol P (smoothMetricJet K F x) ξ
      (fun b => hessianResidual F (tangentGradientField F (fun y => G y a)) (fun y => G y a) b x) = 0 := by
  let V := U ∩ (fun z => (coordinateGram F z).det) ⁻¹' ({0}ᶜ : Set ℝ)
  have hV : IsOpen V := (smoothDet _ (coordinateGram_smooth_entry hU hF)).continuousOn.isOpen_inter_preimage
    hU isClosed_singleton.isOpen_compl
  have hXV : x ∈ V := ⟨hx, coordinateGram_det_ne_zero_of_injective
    (((hF x hx).contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp)) hinj⟩
  have hsub : V ⊆ U := inter_subset_left
  have hD : ∀ z ∈ V, (coordinateGram F z).det ≠ 0 := fun _ hz => hz.2
  have hA := tangentGradientField_contDiffOn hV (hF.mono hsub)
    (((contDiffOn_pi.mp hG) a).mono hsub) hD
  apply metricPrincipalSymbol_hessianMatched_on hV hXV (hF.mono hsub) (hG.mono hsub) hA
    (fun i j => (hm i j).mono hsub) a _ ξ P hP
  intro i z hz
  exact gradientPair_tangentGradientField _ (hD z hz) i

end GenericRigidity.Jets
