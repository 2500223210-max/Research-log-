module

public import GenericRigidity.GraphPencil
public import GenericRigidity.ScalarSmoothJet
public import Mathlib.Analysis.Calculus.ContDiff.WithLp
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.InnerProductSpace.Projection.Basic

@[expose] public section
noncomputable section
namespace GenericRigidity.Graph
open MvPolynomial ScalarModel Jets
open scoped InnerProductSpace ContDiff
variable {k n : ℕ}

abbrev Ambient (k : ℕ) := EuclideanSpace ℝ (Var k ⊕ Vertical k)

/-- The coefficient-one pair column is literally the graph coordinate A*x_i*x_j. -/
theorem verticalPolynomial_pair (s : Selection k 2) (i j : Fin k)
    (hij : i ≠ j) (hs : s.val = {i,j}) :
    verticalPolynomial (.inl s) = X (.inr false) * X (.inl i) * X (.inl j) := by
  classical
  simp only [verticalPolynomial,X,monomial_mul_monomial,one_mul]
  apply congrArg (fun m => monomial m (1 : ℝ))
  ext v
  rcases v with t | (_ | _)
  · by_cases h₁ : i = t <;> by_cases h₂ : j = t <;>
      simp_all [verticalIndex, graphExponent, expOf, eq_comm]
  · simp [verticalIndex,graphExponent,expOf]
  · simp [verticalIndex,graphExponent,expOf]

theorem verticalPolynomial_B (i : Fin k) :
    verticalPolynomial (.inr (.inl i)) = X (.inr true) * X (.inl i) := by
  classical
  simp only [verticalPolynomial,X,monomial_mul_monomial,one_mul]
  apply congrArg (fun m => monomial m (1 : ℝ))
  ext v
  rcases v with j | (_ | _) <;>
    simp [verticalIndex,graphExponent,singletonSelection,expOf,Finsupp.single_apply,eq_comm]

theorem verticalPolynomial_AB (i : Fin k) :
    verticalPolynomial (.inr (.inr i)) = X (.inr false) * X (.inr true) * X (.inl i) := by
  classical
  simp only [verticalPolynomial,X,monomial_mul_monomial,one_mul]
  apply congrArg (fun m => monomial m (1 : ℝ))
  ext v
  rcases v with j | (_ | _) <;>
    simp [verticalIndex,graphExponent,singletonSelection,expOf,Finsupp.single_apply,eq_comm]

def firstVector (x : Var k → ℝ) (i : Var k) : Ambient k :=
  WithLp.toLp 2 (fun a => gradientAt x (coordinatePolynomial a) i)

def secondVector (x : Var k → ℝ) (i j : Var k) : Ambient k :=
  WithLp.toLp 2 (fun a => hessianAt x (coordinatePolynomial a) i j)

theorem firstVector_chart (e : Var k ≃ Fin n) (z : Fin n → ℝ) (i : Var k) (a : Var k ⊕ Vertical k) :
    firstVector (z ∘ e) i a = coordDeriv (e i) (chartEval e (coordinatePolynomial a)) z :=
  (congrFun (coordDeriv_chartEval e (coordinatePolynomial a) i) z).symm

theorem secondVector_chart (e : Var k ≃ Fin n) (z : Fin n → ℝ) (i j : Var k)
    (a : Var k ⊕ Vertical k) :
    secondVector (z ∘ e) i j a = smoothHessian e (chartEval e (coordinatePolynomial a)) i j z :=
  (congrFun (smoothHessian_chartEval e (coordinatePolynomial a) i j) z).symm

/-- The polynomial graph as an actual map to a Euclidean inner product space. -/
def graphMap (e : Var k ≃ Fin n) (z : Fin n → ℝ) : Ambient k :=
  WithLp.toLp 2 (fun a => chartEval e (coordinatePolynomial a) z)

theorem graphMap_contDiff (e : Var k ≃ Fin n) : ContDiff ℝ ∞ (graphMap e) := by
  apply (contDiff_piLp 2).mpr
  intro a
  change ContDiff ℝ ∞ (chartEval e (coordinatePolynomial a))
  rw [chartEval_eq]
  exact contDiff_eval _

private theorem eval_ambient_derivative {F : (Fin n → ℝ) → Ambient k} (z : Fin n → ℝ)
    (hF : DifferentiableAt ℝ F z) (i : Fin n) (a : Var k ⊕ Vertical k) :
    (fderiv ℝ F z (Pi.single i 1)) a = coordDeriv i (fun y => F y a) z := by
  let L : Ambient k →L[ℝ] ℝ := PiLp.proj 2 (fun _ => ℝ) a
  change L (fderiv ℝ F z (Pi.single i 1)) = fderiv ℝ (L ∘ F) z (Pi.single i 1)
  rw [fderiv_comp z L.differentiableAt hF, L.fderiv]
  rfl

theorem firstVector_fderiv (e : Var k ≃ Fin n) (z : Fin n → ℝ) (i : Var k) :
    fderiv ℝ (graphMap e) z (Pi.single (e i) 1) = firstVector (z ∘ e) i := by
  ext a
  rw [eval_ambient_derivative z ((graphMap_contDiff e).differentiable (by simp) z)]
  exact (firstVector_chart e z i a).symm

theorem secondVector_fderiv (e : Var k ≃ Fin n) (z : Fin n → ℝ) (i j : Var k) :
    fderiv ℝ (fun y => fderiv ℝ (graphMap e) y (Pi.single (e j) 1)) z (Pi.single (e i) 1) =
      secondVector (z ∘ e) i j := by
  let G := fun y : Fin n → ℝ => firstVector (y ∘ e) j
  have hG : ContDiff ℝ ∞ G := by
    apply (contDiff_piLp 2).mpr
    intro a
    change ContDiff ℝ ∞ (chartEval e (pderiv j (coordinatePolynomial a)))
    rw [chartEval_eq]
    exact contDiff_eval _
  simp only [firstVector_fderiv]
  ext a
  rw [eval_ambient_derivative z (hG.differentiable (by simp) z)]
  have he : (fun y => G y a) = coordDeriv (e j) (chartEval e (coordinatePolynomial a)) :=
    funext fun y => firstVector_chart e y j a
  change coordDeriv (e i) (fun y => G y a) z = _
  rw [he]
  exact (secondVector_chart e z i j a).symm

theorem firstVector_inl (x : Var k → ℝ) (i j : Var k) :
    firstVector x i (.inl j) = if j = i then 1 else 0 := by
  classical
  by_cases h : j = i <;> simp [firstVector, coordinatePolynomial, gradientAt, pderiv_X, h]

theorem secondVector_inl (x : Var k → ℝ) (i j l : Var k) :
    secondVector x i j (.inl l) = 0 := by
  classical
  by_cases h : l = j <;> simp [secondVector,coordinatePolynomial,hessianAt,pderiv_X,h]

def tangentSpace (x : Var k → ℝ) : Submodule ℝ (Ambient k) := Submodule.span ℝ (Set.range (firstVector x))

def normalParam (x : Var k → ℝ) (v : Vertical k → ℝ) : Ambient k :=
  WithLp.toLp 2 (Sum.elim (fun i => -(∑ a, v a * gradientAt x (verticalPolynomial a) i)) v)

private theorem inner_entries (w u : Ambient k) :
    inner ℝ w u = ∑ j, w j * u j := by
  rw [EuclideanSpace.inner_eq_star_dotProduct]
  simp [dotProduct, mul_comm]

theorem inner_firstVector (x : Var k → ℝ) (w : Ambient k) (i : Var k) :
    inner ℝ w (firstVector x i) = w (.inl i) +
      ∑ v : Vertical k, w (.inr v) * gradientAt x (verticalPolynomial v) i := by
  rw [inner_entries, Fintype.sum_sum_type]
  simp only [firstVector_inl, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ,
    ite_true]
  rfl

private theorem orthogonal_tangent_iff (x : Var k → ℝ) (w : Ambient k) :
    w ∈ (tangentSpace x)ᗮ ↔ ∀ i, inner ℝ w (firstVector x i) = 0 := by
  rw [Submodule.mem_orthogonal']
  constructor
  · intro h i
    exact h _ (Submodule.subset_span ⟨i,rfl⟩)
  · intro h u hu
    obtain ⟨c,rfl⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hu
    simp only [inner_sum,inner_smul_right,h,mul_zero,Finset.sum_const_zero]

theorem normalParam_iff (x : Var k → ℝ) (w : Ambient k) :
    w ∈ (tangentSpace x)ᗮ ↔ ∃ v, w = normalParam x v := by
  classical
  rw [orthogonal_tangent_iff]
  constructor
  · intro h
    refine ⟨fun v => w (.inr v), ?_⟩
    ext a
    rcases a with i | v
    · have hi := h i
      rw [inner_firstVector] at hi
      exact eq_neg_of_add_eq_zero_left hi
    · rfl
  · rintro ⟨v,rfl⟩ i
    rw [inner_firstVector]
    change -(∑ a, v a * gradientAt x (verticalPolynomial a) i) + _ = _
    exact neg_add_cancel _

theorem normalParam_injective (x : Var k → ℝ) : Function.Injective (normalParam x) := by
  intro v w h
  funext a
  exact congrArg (fun (u : Ambient k) => u (.inr a)) h

theorem normal_second_inner (x : Var k → ℝ) (v : Vertical k → ℝ) (i j : Var k) :
    inner ℝ (normalParam x v) (secondVector x i j) =
      ∑ a, v a * hessianAt x (verticalPolynomial a) i j := by
  rw [inner_entries,Fintype.sum_sum_type]
  simp only [secondVector_inl,mul_zero,Finset.sum_const_zero,zero_add]
  rfl

/-- The normal part of the ordinary graph second derivative, with orthogonal projection
computed in the standard Euclidean target. -/
def normalSecond (x : Var k → ℝ) (i j : Var k) : Ambient k :=
  secondVector x i j - (tangentSpace x).starProjection (secondVector x i j)

theorem normalSecond_mem (x : Var k → ℝ) (i j : Var k) : normalSecond x i j ∈ (tangentSpace x)ᗮ :=
  (tangentSpace x).sub_starProjection_mem_orthogonal _

theorem normalSecond_pair (x : Var k → ℝ) {w : Ambient k} (hw : w ∈ (tangentSpace x)ᗮ)
    (i j : Var k) : inner ℝ w (normalSecond x i j) = inner ℝ w (secondVector x i j) := by
  rw [normalSecond,inner_sub_right,(tangentSpace x).inner_left_of_mem_orthogonal
    ((tangentSpace x).starProjection_apply_mem _) hw,sub_zero]

theorem normal_hessian_range (x : Var k → ℝ) :
    Set.range (fun w : (tangentSpace x)ᗮ =>
      fun i j => inner ℝ (w : Ambient k) (normalSecond x i j)) =
      (Submodule.span ℝ (Set.range (fun v : Vertical k => hessianAt x (verticalPolynomial v))) :
        Set (Var k → Var k → ℝ)) := by
  classical
  ext H
  rw [Set.mem_range,SetLike.mem_coe,Submodule.mem_span_range_iff_exists_fun]
  constructor
  · rintro ⟨⟨w,hw⟩,rfl⟩
    obtain ⟨v,rfl⟩ := (normalParam_iff x w).mp hw
    refine ⟨v,?_⟩
    funext i j
    simp only [normalSecond_pair x hw, normal_second_inner, Finset.sum_apply, Pi.smul_apply,smul_eq_mul]
  · rintro ⟨v,rfl⟩
    have hw := (normalParam_iff x (normalParam x v)).mpr ⟨v,rfl⟩
    refine ⟨⟨_,hw⟩,?_⟩
    funext i j
    simp only [normalSecond_pair x hw, normal_second_inner, Finset.sum_apply, Pi.smul_apply,smul_eq_mul]

theorem normal_hessian_range_one (k : ℕ) :
    Set.range (fun w : (tangentSpace (1 : Var k → ℝ))ᗮ =>
      fun i j => inner ℝ (w : Ambient k) (normalSecond 1 i j)) = (HessianSpace k : Set _) :=
  normal_hessian_range 1


/-- At every point the horizontal block of the tangent frame is the identity. -/
theorem tangentReconstruction (x : Var k → ℝ) {w : Ambient k} (hw : w ∈ tangentSpace x) :
    (∑ i : Var k, w (.inl i) • firstVector x i) = w := by
  classical
  obtain ⟨c,rfl⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hw
  have h (i : Var k) : (∑ j : Var k, c j • firstVector x j) (.inl i) = c i := by
    change (PiLp.projₗ 2 (fun _ => ℝ) (.inl i) : Ambient k →ₗ[ℝ] ℝ) _ = c i
    rw [map_sum]
    simp only [map_smul,PiLp.projₗ_apply,smul_eq_mul,firstVector_inl,
      mul_ite,mul_one,mul_zero,Finset.sum_ite_eq,Finset.mem_univ,ite_true]
  simp only [h]

/-- Christoffel coefficients given by the tangent projection of the ordinary second derivative. -/
def graphChristoffel (x : Var k → ℝ) (i j l : Var k) : ℝ :=
  ((tangentSpace x).starProjection (secondVector x i j)) (.inl l)

theorem normalSecond_eq_sub_christoffel (x : Var k → ℝ) (i j : Var k) :
    normalSecond x i j = secondVector x i j - ∑ l, graphChristoffel x i j l • firstVector x l := by
  rw [normalSecond,← tangentReconstruction x ((tangentSpace x).starProjection_apply_mem (secondVector x i j))]
  rfl

theorem component_hessian_span (x : Var k → ℝ) :
    Submodule.span ℝ (Set.range (fun a : Var k ⊕ Vertical k => fun i j => normalSecond x i j a)) =
      Submodule.span ℝ (Set.range (fun v : Vertical k => hessianAt x (verticalPolynomial v))) := by
  classical
  ext H
  change H ∈ Submodule.span ℝ _ ↔ H ∈ (Submodule.span ℝ (Set.range (fun v : Vertical k => hessianAt x (verticalPolynomial v))) : Set _)
  rw [← normal_hessian_range, Set.mem_range, Submodule.mem_span_range_iff_exists_fun]
  constructor
  · rintro ⟨c,rfl⟩
    let w : Ambient k := WithLp.toLp 2 c
    let p := (tangentSpace x).starProjection w
    have hnormal := (tangentSpace x).sub_starProjection_mem_orthogonal w
    refine ⟨⟨w-p,hnormal⟩,?_⟩
    funext i j
    have horth := (tangentSpace x).inner_right_of_mem_orthogonal
      ((tangentSpace x).starProjection_apply_mem w) (normalSecond_mem x i j)
    change inner ℝ (w-p) (normalSecond x i j) = _
    rw [inner_sub_left,show inner ℝ p (normalSecond x i j) = 0 from horth,sub_zero,inner_entries]
    simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul]
    rfl
  · rintro ⟨w,rfl⟩
    refine ⟨fun a => (w : Ambient k) a,?_⟩
    funext i j
    rw [inner_entries]
    simp [Finset.sum_apply]


theorem normal_inner_sub_tangent (x : Var k → ℝ) {w : Ambient k} (hw : w ∈ (tangentSpace x)ᗮ)
    (i j : Var k) (γ : Var k → ℝ) :
    inner ℝ w (secondVector x i j - ∑ l, γ l • firstVector x l) = inner ℝ w (secondVector x i j) := by
  have ht : (∑ l, γ l • firstVector x l) ∈ tangentSpace x :=
    (Submodule.mem_span_range_iff_exists_fun ℝ).mpr ⟨γ,rfl⟩
  rw [inner_sub_right,(tangentSpace x).inner_left_of_mem_orthogonal ht hw,sub_zero]

/-- The last term in the Gauss decomposition is the actual tangent projection; any coefficients
giving a normal remainder must agree with it. -/
theorem graphChristoffel_unique (x : Var k → ℝ) (i j : Var k) (γ : Var k → ℝ)
    (hγ : secondVector x i j - ∑ l, γ l • firstVector x l ∈ (tangentSpace x)ᗮ) :
    γ = graphChristoffel x i j := by
  have hmem : (∑ l, γ l • firstVector x l) ∈ tangentSpace x :=
    (Submodule.mem_span_range_iff_exists_fun ℝ).mpr ⟨γ,rfl⟩
  have he := (tangentSpace x).eq_starProjection_of_mem_orthogonal hmem hγ
  funext l
  rw [graphChristoffel,he]
  change γ l = (PiLp.projₗ 2 (fun _ => ℝ) (.inl l) : Ambient k →ₗ[ℝ] ℝ) _
  rw [map_sum]
  simp only [map_smul,PiLp.projₗ_apply,smul_eq_mul,firstVector_inl,mul_ite,mul_one,mul_zero,
    Finset.sum_ite_eq,Finset.mem_univ,ite_true]


theorem graphMap_horizontal (e : Var k ≃ Fin n) (z : Fin n → ℝ) (i : Var k) :
    graphMap e z (.inl i) = z (e i) := by
  simp [graphMap,coordinatePolynomial,chartEval,PiLp.toLp_apply]

theorem graphMap_fderiv_horizontal (e : Var k ≃ Fin n) (z v : Fin n → ℝ) (i : Var k) :
    (fderiv ℝ (graphMap e) z v) (.inl i) = v (e i) := by
  let L : Ambient k →L[ℝ] ℝ := PiLp.proj 2 (fun _ => ℝ) (.inl i)
  have he : (L ∘ graphMap e) = (ContinuousLinearMap.proj (R := ℝ) (e i) : (Fin n → ℝ) →L[ℝ] ℝ) :=
    funext fun y => graphMap_horizontal e y i
  have hf := congrArg (fun f : (Fin n → ℝ) → ℝ => fderiv ℝ f z v) he
  rw [fderiv_comp z L.differentiableAt ((graphMap_contDiff e).differentiable (by simp) z),
    L.fderiv,ContinuousLinearMap.fderiv] at hf
  exact hf

theorem graphMap_fderiv_injective (e : Var k ≃ Fin n) (z : Fin n → ℝ) :
    Function.Injective (fderiv ℝ (graphMap e) z) := by
  intro v w h
  funext j
  obtain ⟨i,rfl⟩ := e.surjective j
  rw [← graphMap_fderiv_horizontal e z v i,← graphMap_fderiv_horizontal e z w i,h]

theorem tangentSpace_eq_range (e : Var k ≃ Fin n) (z : Fin n → ℝ) :
    tangentSpace (z ∘ e) = LinearMap.range (fderiv ℝ (graphMap e) z).toLinearMap := by
  classical
  apply le_antisymm
  · apply Submodule.span_le.mpr
    rintro _ ⟨i,rfl⟩
    exact ⟨Pi.single (e i) 1,firstVector_fderiv e z i⟩
  · rintro _ ⟨v,rfl⟩
    have he : ∑ i : Var k, v (e i) • Pi.single (e i) (1 : ℝ) = v := by
      rw [e.sum_comp (g := fun j => v j • Pi.single j (1 : ℝ))]
      funext j
      simp [Finset.sum_apply,Pi.single_apply]
    apply (Submodule.mem_span_range_iff_exists_fun ℝ).mpr
    refine ⟨fun i => v (e i),?_⟩
    simp only [← firstVector_fderiv e z]
    have hh := congrArg (fderiv ℝ (graphMap e) z) he
    change _ = fderiv ℝ (graphMap e) z v
    simpa only [map_sum,map_smul] using hh


def normalParamEquiv (x : Var k → ℝ) : (Vertical k → ℝ) ≃ₗ[ℝ] (tangentSpace x)ᗮ where
  toFun v := ⟨normalParam x v,(normalParam_iff x _).mpr ⟨v,rfl⟩⟩
  invFun w := fun v => (w : Ambient k) (.inr v)
  left_inv _ := rfl
  right_inv w := by
    apply Subtype.ext
    obtain ⟨v,hv⟩ := (normalParam_iff x w.val).mp w.property
    change normalParam x (fun a => w.val (.inr a)) = w.val
    rw [hv]
    rfl
  map_add' v w := by
    apply Subtype.ext
    ext a
    rcases a with i | a
    · change -(∑ a, (v a + w a) * _) = -(∑ a, v a * _) + -(∑ a, w a * _)
      simp only [add_mul,Finset.sum_add_distrib]
      ring
    · rfl
  map_smul' c v := by
    apply Subtype.ext
    ext a
    rcases a with i | a
    · change -(∑ a, (c * v a) * _) = c * -(∑ a, v a * _)
      simp only [mul_assoc,← Finset.mul_sum,mul_neg]
    · rfl

theorem normalSpace_finrank (x : Var k → ℝ) :
    Module.finrank ℝ (tangentSpace x)ᗮ = k.choose 2 + 2*k := by
  rw [← (normalParamEquiv x).finrank_eq]
  simp [Vertical,Selection,Fintype.card_finset_len,two_mul]

end GenericRigidity.Graph
