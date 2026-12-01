module

public import GenericRigidity.Local.PencilClearing
public import GenericRigidity.Local.PencilSymbol
public import GenericRigidity.GraphNormalWeights
public import GenericRigidity.Jets.GramImmersion

@[expose] public section
noncomputable section

namespace GenericRigidity.Local

open GenericRigidity.Jets GenericRigidity.Graph GenericRigidity.ScalarModel
open MvPolynomial Set Submodule
open scoped ContDiff

variable {k n q r K : ℕ}

/-- The fixed nonzero real Gram determinant at the graph model. -/
def modelGramValue (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q) : ℝ :=
  eval (Function.uncurry (jetAt 2 (modelMap e τ) 1)) (normalJetDenominator n q)

theorem modelGramValue_ne_zero (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q) :
    modelGramValue e τ ≠ 0 := model_normalJetDenominator_ne_zero e τ

/-- Cleared normal Hessians with constant model normal weights. The only
division in the coefficients is by a fixed nonzero real model value. -/
def normalizedNormalBasis (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q)
    (ν : Vertical k ≃ Fin r) (a : Fin r) (b : Sym2 (Fin n)) :
    MvPolynomial (JetVariable n q 2) ℝ :=
  C ((modelGramValue e τ)⁻¹) *
    ∑ j, C (modelNormalWeights τ ν a j) * normalHessianNumerator n q j b

theorem eval_normalizedNormalBasis_model (e : Var k ≃ Fin n)
    (τ : (Var k ⊕ Vertical k) ≃ Fin q) (ν : Vertical k ≃ Fin r) :
    (fun a b => eval (Function.uncurry (jetAt 2 (modelMap e τ) 1))
      (normalizedNormalBasis e τ ν a b)) = modelPencilBasis e ν := by
  funext a b
  simp only [normalizedNormalBasis, map_mul, eval_C]
  rw [model_normalHessianNumerator_weights]
  change (modelGramValue e τ)⁻¹ * (modelGramValue e τ * _) = _
  rw [← mul_assoc, inv_mul_cancel₀ (modelGramValue_ne_zero e τ), one_mul]

/-- On an actual immersive jet these polynomial forms are a common scalar
multiple of fixed linear combinations of actual component residuals. -/
theorem eval_normalizedNormalBasis_on (e : Var k ≃ Fin n)
    (τ : (Var k ⊕ Vertical k) ≃ Fin q) (ν : Vertical k ≃ Fin r)
    {F : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U) (hF : ContDiffOn ℝ ∞ F U)
    (hinj : Function.Injective (fderiv ℝ F x)) (a : Fin r) :
    (fun b => eval (Function.uncurry (jetAt 2 F x)) (normalizedNormalBasis e τ ν a b)) =
      ((modelGramValue e τ)⁻¹ *
        eval (Function.uncurry (jetAt 2 F x)) (normalJetDenominator n q)) •
          ∑ j, modelNormalWeights τ ν a j • scalarResidual F (fun y => F y j) x := by
  classical
  have hd := (eval_normalJetDenominator_jetAt_ne_zero_iff_on hU hx hF).mpr hinj
  funext b
  simp only [normalizedNormalBasis, map_mul, eval_C, map_sum,
    Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  have hj := (div_eq_iff hd).mp (eval_normalHessianNumerator_smooth_on hU hx hF hinj j b)
  rw [hj]
  ring

theorem eval_normalizedNormalBasis_mem (e : Var k ≃ Fin n)
    (τ : (Var k ⊕ Vertical k) ≃ Fin q) (ν : Vertical k ≃ Fin r)
    {F : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U) (hF : ContDiffOn ℝ ∞ F U)
    (hinj : Function.Injective (fderiv ℝ F x)) (a : Fin r) :
    (fun b => eval (Function.uncurry (jetAt 2 F x)) (normalizedNormalBasis e τ ν a b)) ∈
      componentHessianSpan F x := by
  rw [eval_normalizedNormalBasis_on e τ ν hU hx hF hinj a]
  apply Submodule.smul_mem
  apply Submodule.sum_mem
  intro j _
  exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨j,rfl⟩)

/-- One explicit ordinary two-jet polynomial supplies immersion and the actual
normal-Hessian pencil kernel equality. The model witness is fully constructed. -/
theorem exists_normalPencilPolynomial (e : Var k ≃ Fin n)
    (τ : (Var k ⊕ Vertical k) ≃ Fin q) (ν : Vertical k ≃ Fin r) (hr : r = q-n) :
    ∃ R : MvPolynomial (JetVariable n q 2) ℝ, R ≠ 0 ∧
      eval (Function.uncurry (jetAt 2 (modelMap e τ) 1)) R ≠ 0 ∧
      ∀ {F : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}, IsOpen U →
        ∀ {x : Fin n → ℝ}, x ∈ U → ContDiffOn ℝ ∞ F U →
        eval (Function.uncurry (jetAt 2 F x)) R ≠ 0 →
        Function.Injective (fderiv ℝ F x) ∧
        LinearMap.ker (formPencilLinear (modelPencilEntries e ν)
          (fun a b => eval (Function.uncurry (jetAt 2 F x)) (normalizedNormalBasis e τ ν a b))) =
          componentHessianSpan F x := by
  classical
  let x₀ := Function.uncurry (jetAt 2 (modelMap e τ) 1)
  let B := normalizedNormalBasis e τ ν
  let E := modelPencilEntries e ν
  have he : (fun a b => eval x₀ (B a b)) = modelPencilBasis e ν :=
    eval_normalizedNormalBasis_model e τ ν
  obtain ⟨P,hP,hP₀,hgood⟩ := exists_pencilKernelPolynomial E B x₀
    (he.symm ▸ modelPencilBasis_linearIndependent e ν)
    (he.symm ▸ model_formPencil_kernel e ν E)
  have hd₀ : eval x₀ (normalJetDenominator n q) ≠ 0 := model_normalJetDenominator_ne_zero e τ
  have hd : normalJetDenominator n q ≠ 0 := fun hz => hd₀ (by rw [hz,map_zero])
  refine ⟨normalJetDenominator n q * P, mul_ne_zero hd hP,
    by simpa only [map_mul] using mul_ne_zero hd₀ hP₀, ?_⟩
  intro F U hU x hx hF hR
  rw [map_mul,mul_ne_zero_iff] at hR
  have hinj := (eval_normalJetDenominator_jetAt_ne_zero_iff_on hU hx hF).mp hR.1
  obtain ⟨hi,hker⟩ := hgood (Function.uncurry (jetAt 2 F x)) hR.2
  refine ⟨hinj,hker.trans ?_⟩
  apply Submodule.eq_of_le_of_finrank_le
  · apply Submodule.span_le.mpr
    rintro _ ⟨a,rfl⟩
    exact eval_normalizedNormalBasis_mem e τ ν hU hx hF hinj a
  · rw [finrank_span_eq_card hi,Fintype.card_fin,hr]
    exact componentHessianSpan_finrank_le hU hx hF hinj

/-- Every component Hessian lies in the kernel of the common actual symbol. -/
theorem componentHessianSpan_le_symbol_kernel
    {F : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U) (hF : ContDiffOn ℝ ∞ F U)
    (hinj : Function.Injective (fderiv ℝ F x)) (P : MvPolynomial (MetricVariable n K) ℝ)
    (hP : aeval (metricJetFamily q K) P = 0) (ξ : Fin n → ℝ) :
    componentHessianSpan F x ≤ LinearMap.ker (metricSymbolLinear P (smoothMetricJet K F x) ξ) := by
  apply Submodule.span_le.mpr
  rintro _ ⟨a,rfl⟩
  change metricSymbolLinear P (smoothMetricJet K F x) ξ _ = 0
  rw [metricSymbolLinear_apply]
  exact metricPrincipalSymbol_hessian_on hU hx hF hF hinj (fun _ _ _ _ => rfl) a ξ P hP

/-- Use the genuine pencil equality to recover the residual of any comparison
component from the common metric and the surviving actual symbol coefficient. -/
theorem common_residual_mem_of_pencil_kernel
    (E : PencilIndex r n ≃ Sym2 (Fin n)) (B : Fin r → Sym2 (Fin n) → ℝ)
    {F G : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hF : ContDiffOn ℝ ∞ F U) (hG : ContDiffOn ℝ ∞ G U)
    (hinj : Function.Injective (fderiv ℝ F x))
    (hmetric : ∀ i j, EqOn (smoothMetric F i j) (smoothMetric G i j) U)
    (hB : ∀ a, B a ∈ componentHessianSpan F x)
    (hker : LinearMap.ker (formPencilLinear E B) = componentHessianSpan F x)
    (P : MvPolynomial (MetricVariable n K) ℝ) (hP : aeval (metricJetFamily q K) P = 0)
    (c : Sym2 (Fin n)) (α : JetIndex n K) (hα : order α.val = K)
    (hc : eval (smoothMetricJet K F x) (pderiv (c,α) P) ≠ 0) (a : Fin q) :
    scalarResidual F (fun y => G y a) x ∈ componentHessianSpan F x := by
  rw [← hker]
  apply formPencilLinear_eq_zero_of_metricSymbol E B _ P (smoothMetricJet K F x) c α hα hc
  · intro ξ j
    have hj := componentHessianSpan_le_symbol_kernel hU hx hF hinj P hP ξ (hB j)
    change metricSymbolLinear P (smoothMetricJet K F x) ξ (B j) = 0 at hj
    rwa [metricSymbolLinear_apply] at hj
  · intro ξ η
    exact metricPrincipalSymbol_tangent_on hU hx hF hinj ξ η P hP
  · intro ξ
    exact metricPrincipalSymbol_hessian_on hU hx hF hG hinj hmetric a ξ P hP

end GenericRigidity.Local
