module

public import GenericRigidity.Jets.ScalarCriticalJet
public import GenericRigidity.Jets.BadParameterImage
public import GenericRigidity.Exceptional.TotalDerivative
public import GenericRigidity.Topology.ParametricAvoidance

/-! Density of scalar quadratic perturbations with nonzero first or second
derivative at every point of an open coordinate domain. -/

@[expose] public noncomputable section
namespace GenericRigidity.Jets.ScalarParameterAvoidance

open Ordinary ScalarCriticalJet Set
open scoped ContDiff

variable {n : ℕ}
local notation "E" => (Fin n → ℝ)
local notation "A" => Jets.OrdinaryJet n 1 2

/-- The value slot is the only unrestricted coordinate of a critical scalar two-jet. -/
def constantSlot (n : ℕ) : ℝ →ₗ[ℝ] Jets.OrdinaryJet n 1 2 where
  toFun t _ j := if j.val = 0 then t else 0
  map_add' _ _ := by funext _ j; by_cases h : j.val = 0 <;> simp [h]
  map_smul' _ _ := by funext _ j; by_cases h : j.val = 0 <;> simp [h]

theorem range_constantSlot (n : ℕ) :
    LinearMap.range (constantSlot n) = critical n 2 := by
  ext J
  constructor
  · rintro ⟨t,rfl⟩
    apply LinearMap.mem_ker.mpr
    funext j
    have h : j.val.val ≠ 0 := by
      intro hz
      have hj := j.property
      simp [hz, order] at hj
    simp [constantSlot, restriction, h]
  · intro h
    let z : JetIndex n 2 := ⟨0,by simp [order]⟩
    refine ⟨J 0 z,?_⟩
    funext a j
    obtain rfl : a = 0 := Subsingleton.elim _ _
    by_cases hj : j.val = 0
    · have he : j = z := Subtype.ext hj
      subst j
      simp [constantSlot,z]
    · have hpos : order j.val ≠ 0 := by
        change j.val.degree ≠ 0
        exact mt (Finsupp.degree_eq_zero_iff j.val).mp hj
      have hb := j.property
      have hsel : order j.val = 1 ∨ order j.val = 2 := by omega
      have hv := congrFun (LinearMap.mem_ker.mp h) (⟨j,hsel⟩ : Selected n 2)
      simpa [constantSlot,hj,restriction] using hv.symm

theorem parameterDimension_gt (hn : 2 ≤ n) : n+1 < Module.finrank ℝ A := by
  rw [Jets.finrank_ordinaryJet, one_mul, Nat.choose_symm_of_eq_add (show n+2=n+2 from rfl)]
  rw [Nat.choose_succ_succ, Nat.choose_one_right]
  have hp := Nat.choose_pos (show 2 ≤ n+1 by omega)
  exact Nat.lt_add_of_pos_right hp

/-- Parameter for the unique quadratic perturbation having just the indicated value at x. -/
def badChart (f : E → ℝ) (p : ℝ × E) : A :=
  solveParameter 2 (fun x (_ : Fin 1) => f x) (constantSlot n p.1,p.2)

theorem badParameters_eq_image {U : Set E} (hU : IsOpen U) (f : E → ℝ)
    (hf : ContDiffOn ℝ ∞ f U) :
    {a : A | ∃ x ∈ U, jetAt 2 ((fun x (_ : Fin 1) => f x) + parameterPolynomial a) x ∈ critical n 2} =
      badChart f '' (univ ×ˢ U) := by
  let F := fun x (_ : Fin 1) => f x
  have hF : ContDiffOn ℝ ∞ F U := contDiffOn_pi.mpr fun _ => hf
  ext a
  constructor
  · rintro ⟨x,hx,h⟩
    rw [← range_constantSlot] at h
    obtain ⟨t,ht⟩ := h
    refine ⟨(t,x),⟨mem_univ _,hx⟩,?_⟩
    change (parameterJetEquiv n 1 2 x).symm (constantSlot n t - jetAt 2 F x) = a
    rw [ht, jetAt_add_parameterPolynomial_on 2 hU hx hF]
    simp
  · rintro ⟨⟨t,x⟩,⟨_,hx⟩,rfl⟩
    refine ⟨x,hx,?_⟩
    rw [← range_constantSlot]
    refine ⟨t,?_⟩
    rw [jetAt_add_parameterPolynomial_on 2 hU hx hF]
    change constantSlot n t = jetAt 2 F x +
      parameterJetEquiv n 1 2 x ((parameterJetEquiv n 1 2 x).symm (constantSlot n t - jetAt 2 F x))
    simp

theorem dense_nonzero_derivative (hn : 2 ≤ n) {U : Set E} (hU : IsOpen U)
    (f : E → ℝ) (hf : ContDiffOn ℝ ∞ f U) :
    Dense {a : A | ∀ x ∈ U, ∃ j : Selected n 2,
      jetAt 2 ((fun x (_ : Fin 1) => f x) + parameterPolynomial a) x 0 j.val ≠ 0} := by
  let F := fun x (_ : Fin 1) => f x
  have hF : ContDiffOn ℝ ∞ F U := contDiffOn_pi.mpr fun _ => hf
  have hj := Exceptional.contDiffOn_jetAt hU hF 2
  have hjet : ContDiffOn ℝ ∞ (fun p : ℝ × E => jetAt 2 F p.2) (univ ×ˢ U) :=
    hj.comp contDiff_snd.contDiffOn fun _ h => h.2
  have hbad : ContDiffOn ℝ ∞ (badChart f) (univ ×ˢ U) := by
    let h : ℝ × E → E × A := fun p => (p.2, constantSlot n p.1 - jetAt 2 F p.2)
    have hh : ContDiffOn ℝ ∞ h (univ ×ˢ U) :=
      contDiff_snd.contDiffOn.prodMk (((constantSlot n).toContinuousLinearMap.contDiff.comp
        contDiff_fst).contDiffOn.sub hjet)
    change ContDiffOn ℝ ∞ (fun p : ℝ × E => (parameterJetEquiv n 1 2 p.2).symm (constantSlot n p.1 - jetAt 2 F p.2)) (univ ×ˢ U)
    simpa only [h,Function.comp_def] using
      (contDiff_parameterJetEquiv_symm_apply (n := n) (q := 1) (s := 2)).comp_contDiffOn hh
  have hd := dense_compl_iUnion_image_of_finrank_le
    (ι := Unit) (fun _ => univ ×ˢ U) (fun _ => badChart f) (n+1)
    (fun _ => hbad.differentiableOn (by simp))
    (fun _ => by simp [Module.finrank_prod, Module.finrank_fintype_fun_eq_card, Nat.add_comm])
    (parameterDimension_gt hn)
  apply hd.mono
  intro a ha x hx
  by_contra! hz
  have hcrit : jetAt 2 (F + parameterPolynomial a) x ∈ critical n 2 := by
    apply LinearMap.mem_ker.mpr
    exact funext hz
  have hmem := (badParameters_eq_image hU f hf).le (show a ∈ _ from ⟨x,hx,hcrit⟩)
  exact ha (mem_iUnion.mpr ⟨(),hmem⟩)

end GenericRigidity.Jets.ScalarParameterAvoidance
