module

public import GenericRigidity.Jets.PolynomialParameters

/-! Finite jet evaluation for polynomial perturbations of a smooth chart-coordinate background. -/

@[expose] public noncomputable section

namespace GenericRigidity.Jets.Ordinary

open scoped ContDiff Topology

variable {n q : ℕ}
local notation "E" => (Fin n → ℝ)
local notation "F" => (Fin q → ℝ)

private theorem coordinatePartials_add_eqOn {U : Set E} (hU : IsOpen U) {f g h : E → ℝ}
    (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U) (he : Set.EqOn h (f+g) U)
    (w : List (Fin n)) :
    Set.EqOn (coordinatePartials h w) (coordinatePartials f w + coordinatePartials g w) U := by
  induction w generalizing f g h with
  | nil => exact he
  | cons i w ih =>
    apply ih
    · exact (hf.fderiv_of_isOpen hU (by simp)).clm_apply contDiffOn_const
    · exact (hg.fderiv_of_isOpen hU (by simp)).clm_apply contDiffOn_const
    · intro x hx
      have hfg := (he.eventuallyEq_of_mem (hU.mem_nhds hx)).fderiv_eq (𝕜 := ℝ)
      have hf' := ((hf x hx).contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp)
      have hg' := ((hg x hx).contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp)
      simp only [hfg, fderiv_add hf' hg', add_apply, Pi.add_apply]

theorem jetAt_add_on (s : ℕ) {U : Set E} {c : E} {f g : E → F} (hU : IsOpen U)
    (hc : c ∈ U) (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U) :
    jetAt s (f+g) c = jetAt s f c + jetAt s g c := by
  funext a α
  exact coordinatePartials_add_eqOn hU (contDiffOn_pi.mp hf a) (contDiffOn_pi.mp hg a)
    (fun _ _ => rfl) α.val.toMultiset.toList hc

/-- At a fixed chart point, the background contributes exactly its own jet. -/
theorem jetAt_add_parameterPolynomial_on (s : ℕ) {U : Set E} {c : E} {f : E → F}
    (hU : IsOpen U) (hc : c ∈ U) (hf : ContDiffOn ℝ ∞ f U) (u : Jets.OrdinaryJet n q s) :
    jetAt s (f + parameterPolynomial u) c = jetAt s f c + parameterJetEquiv n q s c u := by
  rw [parameterJetEquiv_apply]
  apply jetAt_add_on s hU hc hf
  exact (contDiff_pi.mpr (fun a => contDiff_eval (Jets.taylorPolynomial u a))).contDiffOn

theorem hasFDerivAt_jetAt_add_parameterPolynomial_on (s : ℕ) {U : Set E} {c : E} {f : E → F}
    (hU : IsOpen U) (hc : c ∈ U) (hf : ContDiffOn ℝ ∞ f U) (u : Jets.OrdinaryJet n q s) :
    HasFDerivAt (fun v : Jets.OrdinaryJet n q s => jetAt s (f + parameterPolynomial v) c)
      (parameterJetEquiv n q s c).toContinuousLinearMap u := by
  simp_rw [jetAt_add_parameterPolynomial_on s hU hc hf]
  exact (parameterJetEquiv n q s c).toContinuousLinearMap.hasFDerivAt.const_add _

theorem existsUnique_parameter_jetAt_on (s : ℕ) {U : Set E} {c : E} {f : E → F}
    (hU : IsOpen U) (hc : c ∈ U) (hf : ContDiffOn ℝ ∞ f U) (target : Jets.OrdinaryJet n q s) :
    ∃! u : Jets.OrdinaryJet n q s, jetAt s (f + parameterPolynomial u) c = target := by
  let e := parameterJetEquiv n q s c
  refine ⟨e.symm (target - jetAt s f c), ?_, ?_⟩
  · dsimp only
    rw [jetAt_add_parameterPolynomial_on s hU hc hf]
    change _ + e (e.symm _) = _
    rw [e.apply_symm_apply]
    abel
  · intro v hv
    rw [jetAt_add_parameterPolynomial_on s hU hc hf] at hv
    apply e.injective
    rw [e.apply_symm_apply]
    exact eq_sub_of_add_eq (by simpa only [add_comm] using hv)

end GenericRigidity.Jets.Ordinary
