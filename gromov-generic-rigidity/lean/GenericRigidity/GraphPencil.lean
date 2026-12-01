module

public import GenericRigidity.GraphConstraints
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Algebra.MvPolynomial.Funext
public import Mathlib.Algebra.BigOperators.Field

@[expose] public section
noncomputable section
namespace GenericRigidity.Graph
open ScalarModel
variable {k : ℕ}

def HessianSpace (k : ℕ) : Submodule ℝ (Var k → Var k → ℝ) :=
  Submodule.span ℝ (Set.range (fun v : Vertical k => hessian (verticalPolynomial v)))

def symProduct (ξ η : Var k → ℝ) (i j : Var k) : ℝ := (ξ i * η j + ξ j * η i) / 2

private theorem symProduct_comm (ξ η : Var k → ℝ) (i j : Var k) :
    symProduct ξ η i j = symProduct ξ η j i := by simp [symProduct, add_comm]

private theorem weighted_sub (x : Var k → ℝ) (b h : Var k → Var k → ℝ) :
    weighted x (b-h) = weighted x b - weighted x h := by
  simp only [weighted, Pi.sub_apply, mul_sub, Finset.sum_sub_distrib]
  ring

private theorem recovered_weight (b : Var k → Var k → ℝ) (hs : ∀ i j, b i j = b j i)
    (ξ : Var k → ℝ) (hξ : ∀ i, ξ i ≠ 0)
    (hm : ∃ η, b - symProduct ξ η ∈ HessianSpace k) :
    weighted 1 b = weighted 1 (symProduct ξ (fun i => b i i / ξ i)) := by
  obtain ⟨η,hη⟩ := hm
  have hS (i j) : (b - symProduct ξ η) i j = (b - symProduct ξ η) j i := by
    simp only [Pi.sub_apply, hs i j, symProduct_comm ξ η i j]
  obtain ⟨hd,hw⟩ := (hessian_span_iff (x := (1 : Var k → ℝ)) (by simp) _ hS).mp hη
  have he : η = fun i => b i i / ξ i := by
    funext i
    apply (eq_div_iff (hξ i)).mpr
    have h := hd i
    simp only [Pi.sub_apply, symProduct] at h
    linarith
  rw [weighted_sub, sub_eq_zero] at hw
  rwa [← he]

private def testDirection (z : Fin k → ℝ) (a t : ℝ) : Var k → ℝ :=
  Sum.elim z (fun b => if b then t else a)

private theorem testDirection_ne (z : Fin k → ℝ) (hz : ∀ i, z i ≠ 0)
    {a t : ℝ} (ha : a ≠ 0) (ht : t ≠ 0) (i : Var k) : testDirection z a t i ≠ 0 := by
  rcases i with i | (_ | _)
  · exact hz i
  · exact ha
  · exact ht

private theorem direction_identity (b : Var k → Var k → ℝ) (hs : ∀ i j, b i j = b j i)
    (hp : ∀ ξ : Var k → ℝ, (∀ i, ξ i ≠ 0) → ∃ η, b - symProduct ξ η ∈ HessianSpace k)
    (z : Fin k → ℝ) (hz : ∀ i, z i ≠ 0) (t : ℝ) (ht : t ≠ 0) :
    (∑ i : Fin k, (b (.inl i) (.inl i) / z i + z i * b (.inr false) (.inr false))) =
      b (.inr true) (.inr true) / t + t * b (.inr false) (.inr false) := by
  have test (a : ℝ) (ha : a ≠ 0) := recovered_weight b hs (testDirection z a t)
    (testDirection_ne z hz ha ht) (hp _ (testDirection_ne z hz ha ht))
  have h := (test 1 one_ne_zero).symm.trans (test (-1) (by norm_num))
  simp only [weighted, Pi.one_apply, one_mul, symProduct, testDirection, Sum.elim_inl,
    Sum.elim_inr, Bool.false_eq_true, ↓reduceIte, div_one, div_neg, neg_mul, one_mul,
    mul_neg, ← neg_add, neg_div, Finset.sum_neg_distrib] at h
  simp only [← Finset.sum_div] at h
  linarith

theorem model_pencil_intersection (b : Var k → Var k → ℝ) (hs : ∀ i j, b i j = b j i) :
    (∀ ξ : Var k → ℝ, (∀ i, ξ i ≠ 0) → ∃ η, b - symProduct ξ η ∈ HessianSpace k) ↔
      b ∈ HessianSpace k := by
  classical
  constructor
  · intro hp
    let A := b (.inr false) (.inr false)
    let B := b (.inr true) (.inr true)
    let S := ∑ i : Fin k, (b (.inl i) (.inl i) + A)
    have h (t : ℝ) (ht : t ≠ 0) : S = B / t + t * A := by
      simpa [S,A,B] using direction_identity b hs hp (fun _ => 1) (by simp) t ht
    have h₁ := h 1 one_ne_zero
    have h₂ := h (-1) (by norm_num)
    have h₃ := h 2 (by norm_num)
    have ha : A = 0 := by linarith
    have hb : B = 0 := by linarith
    have hS : S = 0 := h₁.trans (by simp [ha,hb])
    have hbase : ∑ i : Fin k, b (.inl i) (.inl i) = 0 := by simpa only [S,ha,add_zero] using hS
    have hx (i : Fin k) : b (.inl i) (.inl i) = 0 := by
      let z (j : Fin k) : ℝ := if i = j then -1 else 1
      have hz (j : Fin k) : z j ≠ 0 := by by_cases he : i = j <;> simp [z,he]
      have hh := direction_identity b hs hp z hz 1 one_ne_zero
      change (∑ j : Fin k, (b (.inl j) (.inl j) / z j + z j * A)) = B / 1 + 1 * A at hh
      simp only [ha,hb,mul_zero,add_zero,zero_div] at hh
      rw [← Finset.sum_erase_add _ _ (Finset.mem_univ i)] at hh hbase
      have hrem : (∑ j ∈ Finset.univ.erase i, b (.inl j) (.inl j) / z j) =
          ∑ j ∈ Finset.univ.erase i, b (.inl j) (.inl j) := by
        apply Finset.sum_congr rfl
        intro j hj
        simp [z,(Finset.ne_of_mem_erase hj).symm]
      rw [hrem] at hh
      simp only [z, ite_eq_left rfl, div_neg,div_one] at hh
      linarith
    have hd (i : Var k) : b i i = 0 := by rcases i with i | (_ | _); exacts [hx i, ha, hb]
    have hw := recovered_weight b hs 1 (by simp) (hp 1 (by simp))
    exact (hessian_span_iff (x := (1 : Var k → ℝ)) (by simp) _ hs).mpr
      ⟨hd,by simpa [hd,symProduct,weighted] using hw⟩
  · intro h ξ _
    have hzero : symProduct ξ 0 = 0 := by funext i j; simp [symProduct]
    exact ⟨0,by simpa [hzero] using h⟩


/-- Testing a dense family of nonzero-coordinate directions suffices, by continuity of the
explicit diagonal recovery formula on the coordinate torus. -/
theorem model_pencil_intersection_of_dense (S : Set (Var k → ℝ)) (hS : Dense S)
    (b : Var k → Var k → ℝ) (hs : ∀ i j, b i j = b j i) :
    (∀ ξ ∈ S, (∀ i, ξ i ≠ 0) → ∃ η, b - symProduct ξ η ∈ HessianSpace k) ↔
      b ∈ HessianSpace k := by
  classical
  constructor
  · intro hp
    apply (model_pencil_intersection b hs).mp
    intro ξ hξ
    let η (i : Var k) := b i i / ξ i
    refine ⟨η, (hessian_span_iff (x := (1 : Var k → ℝ)) (by simp) _ ?_).mpr ⟨?_,?_⟩⟩
    · intro i j
      simp only [Pi.sub_apply, hs i j, symProduct_comm ξ η i j]
    · intro i
      change b i i - (ξ i * (b i i / ξ i) + ξ i * (b i i / ξ i)) / 2 = 0
      field_simp [hξ i]
      ring
    · rw [weighted_sub,sub_eq_zero]
      let F (z : Var k → ℝ) := weighted 1 (symProduct z (fun i => b i i / z i))
      have hc : ContinuousAt F ξ := by
        have he (i j : Var k) : ContinuousAt (fun z : Var k → ℝ => symProduct z (fun i => b i i / z i) i j) ξ := by
          have hz (r : Var k) : ContinuousAt (fun z : Var k → ℝ => z r) ξ := (continuous_apply r).continuousAt
          have hd (r : Var k) : ContinuousAt (fun z : Var k → ℝ => b r r / z r) ξ :=
            continuousAt_const.div (hz r) (hξ r)
          exact (((hz i).mul (hd j)).add ((hz j).mul (hd i))).div_const 2
        simp only [F,weighted,Pi.one_apply,one_mul]
        apply ContinuousAt.add _ (he _ _)
        apply ContinuousAt.sub
        · exact tendsto_finsetSum _ fun i _ => tendsto_finsetSum _ fun j _ => he _ _
        · exact tendsto_finsetSum _ fun i _ => he _ _
      have ho : IsOpen {z : Var k → ℝ | ∀ i, z i ≠ 0} := by
        rw [show {z : Var k → ℝ | ∀ i, z i ≠ 0} = ⋂ i, {z | z i ≠ 0} by ext z; simp]
        exact isOpen_iInter_of_finite fun i => isOpen_ne_fun (continuous_apply _) continuous_const
      have hfreq := (mem_closure_iff_frequently.mp (hS ξ)).and_eventually (ho.mem_nhds hξ)
      exact tendsto_nhds_unique_of_frequently_eq tendsto_const_nhds hc
        (hfreq.mono fun z ⟨hz,hz'⟩ => recovered_weight b hs z hz' (hp z hz hz'))
  · intro h ξ _ hξ
    exact (model_pencil_intersection b hs).mpr h ξ hξ


def tangentMap (ξ : Var k → ℝ) : (Var k → ℝ) →ₗ[ℝ] (Var k → Var k → ℝ) where
  toFun := symProduct ξ
  map_add' η θ := by funext i j; simp [symProduct]; ring
  map_smul' c η := by funext i j; simp [symProduct]; ring

def pencil (ξ : Var k → ℝ) : Submodule ℝ (Var k → Var k → ℝ) :=
  HessianSpace k ⊔ LinearMap.range (tangentMap ξ)

theorem tangentMap_injective (ξ : Var k → ℝ) (hξ : ∀ i, ξ i ≠ 0) :
    Function.Injective (tangentMap ξ) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro η h
  funext i
  have he := congrFun (congrFun h i) i
  change (ξ i * η i + ξ i * η i) / 2 = 0 at he
  exact (mul_eq_zero.mp (show ξ i * η i = 0 by linarith)).resolve_left (hξ i)

theorem hessianSpace_disjoint_tangent (ξ : Var k → ℝ) (hξ : ∀ i, ξ i ≠ 0) :
    Disjoint (HessianSpace k) (LinearMap.range (tangentMap ξ)) := by
  rw [Submodule.disjoint_def]
  rintro _ hh ⟨η,rfl⟩
  have hd := ((hessian_span_iff (x := (1 : Var k → ℝ)) (by simp) _ (symProduct_comm ξ η)).mp hh).1
  have he : η = 0 := by
    funext i
    have hi := hd i
    change (ξ i * η i + ξ i * η i) / 2 = 0 at hi
    exact (mul_eq_zero.mp (show ξ i * η i = 0 by linarith)).resolve_left (hξ i)
  rw [he,map_zero]

theorem pencil_finrank (ξ : Var k → ℝ) (hξ : ∀ i, ξ i ≠ 0) :
    Module.finrank ℝ (pencil ξ) = k.choose 2 + 3*k + 2 := by
  classical
  have hh : Module.finrank ℝ (HessianSpace k) = k.choose 2 + (k+k) := by
    rw [HessianSpace,finrank_span_eq_card (verticalHessian_linearIndependent k)]
    simp [Vertical,Selection,Fintype.card_finset_len]
  have hr := Submodule.finrank_sup_add_finrank_inf_eq (HessianSpace k) (LinearMap.range (tangentMap ξ))
  rw [(hessianSpace_disjoint_tangent ξ hξ).eq_bot,finrank_bot, add_zero,hh,
    LinearMap.finrank_range_of_inj (tangentMap_injective ξ hξ)] at hr
  apply hr.trans
  simp [Var]
  omega


/-- A nonzero real polynomial cannot vanish on an open box: every component of a
product neighborhood contains infinitely many scalars. -/
theorem dense_polynomial_nonzero {ι : Type*} (P : MvPolynomial ι ℝ) (hP : P ≠ 0) :
    Dense {ξ : ι → ℝ | MvPolynomial.eval ξ P ≠ 0} := by
  classical
  intro x
  rw [mem_closure_iff]
  intro U hU hx
  by_contra hnone
  have hn := hU.mem_nhds hx
  rw [nhds_pi,Filter.mem_pi'] at hn
  obtain ⟨I,t, ht,hsub⟩ := hn
  apply hP
  apply MvPolynomial.funext_set t (fun i => infinite_of_mem_nhds (x i) (ht i))
  intro ξ hξ
  rw [map_zero]
  by_contra hne
  exact hnone ⟨ξ,hsub (fun i _ => hξ i (Set.mem_univ i)),hne⟩

theorem model_pencil_intersection_on_polynomial_nonzero (P : Poly k) (hP : P ≠ 0)
    (b : Var k → Var k → ℝ) (hs : ∀ i j, b i j = b j i) :
    (∀ ξ : Var k → ℝ, MvPolynomial.eval ξ P ≠ 0 → (∀ i, ξ i ≠ 0) →
      ∃ η, b - symProduct ξ η ∈ HessianSpace k) ↔ b ∈ HessianSpace k :=
  model_pencil_intersection_of_dense _ (dense_polynomial_nonzero P hP) b hs


theorem mem_pencil_iff (b : Var k → Var k → ℝ) (ξ : Var k → ℝ) :
    b ∈ pencil ξ ↔ ∃ η, b - symProduct ξ η ∈ HessianSpace k := by
  rw [pencil, Submodule.mem_sup]
  constructor
  · rintro ⟨h,hh,_,⟨η,rfl⟩,rfl⟩
    exact ⟨η,by simpa [tangentMap] using hh⟩
  · rintro ⟨η,hη⟩
    exact ⟨_,hη,_,⟨η,rfl⟩,sub_add_cancel _ _⟩

theorem hessianSpace_symmetric {b : Var k → Var k → ℝ} (hb : b ∈ HessianSpace k)
    (i j : Var k) : b i j = b j i := by
  rw [HessianSpace,Submodule.mem_span_range_iff_exists_fun] at hb
  obtain ⟨c,rfl⟩ := hb
  simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul]
  exact Finset.sum_congr rfl fun v _ => congrArg (c v * ·) (hessianAt_symmetric 1 _ i j)

theorem pencil_symmetric {b : Var k → Var k → ℝ} {ξ : Var k → ℝ} (hb : b ∈ pencil ξ)
    (i j : Var k) : b i j = b j i := by
  obtain ⟨η,hη⟩ := (mem_pencil_iff b ξ).mp hb
  have h := hessianSpace_symmetric hη i j
  simp only [Pi.sub_apply, symProduct_comm ξ η i j, sub_left_inj] at h
  exact h

theorem iInf_pencil_eq (k : ℕ) :
    (⨅ ξ : {ξ : Var k → ℝ // ∀ i, ξ i ≠ 0}, pencil ξ.val) = HessianSpace k := by
  ext b
  rw [Submodule.mem_iInf]
  constructor
  · intro h
    have hs := pencil_symmetric (h ⟨1,by simp⟩)
    exact (model_pencil_intersection b hs).mp fun ξ hξ =>
      (mem_pencil_iff b ξ).mp (h ⟨ξ,hξ⟩)
  · intro h ξ
    exact (mem_pencil_iff b ξ.val).mpr ((model_pencil_intersection b (hessianSpace_symmetric h)).mpr h _ ξ.property)

theorem hessianSpace_finrank (k : ℕ) :
    Module.finrank ℝ (HessianSpace k) = k.choose 2 + 2*k := by
  classical
  rw [HessianSpace,finrank_span_eq_card (verticalHessian_linearIndependent k)]
  simp [Vertical,Selection,Fintype.card_finset_len,two_mul]


/-- The explicit scalar equation of the pencil, restricted to symmetric arrays. -/
def pencilEquation (ξ : Var k → ℝ) (b : Var k → Var k → ℝ) : ℝ :=
  weighted 1 b - weighted 1 (symProduct ξ (fun i => b i i / ξ i))

theorem mem_pencil_iff_equation (b : Var k → Var k → ℝ) (hs : ∀ i j, b i j = b j i)
    (ξ : Var k → ℝ) (hξ : ∀ i, ξ i ≠ 0) : b ∈ pencil ξ ↔ pencilEquation ξ b = 0 := by
  rw [mem_pencil_iff, pencilEquation, sub_eq_zero]
  constructor
  · exact recovered_weight b hs ξ hξ
  · intro hw
    let η (i : Var k) := b i i / ξ i
    refine ⟨η,(hessian_span_iff (x := (1 : Var k → ℝ)) (by simp) _ ?_).mpr ⟨?_,?_⟩⟩
    · intro i j
      simp only [Pi.sub_apply, hs i j, symProduct_comm ξ η i j]
    · intro i
      change b i i - (ξ i * (b i i / ξ i) + ξ i * (b i i / ξ i)) / 2 = 0
      field_simp [hξ i]
      ring
    · rw [weighted_sub,sub_eq_zero]
      exact hw

end GenericRigidity.Graph
