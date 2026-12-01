module

public import GenericRigidity.ScalarModel
public import GenericRigidity.Jets.Taylor
public import GenericRigidity.Algebra.FiniteJetKernel
public import Mathlib.Analysis.Calculus.Deriv.Pi
public import Mathlib.Topology.Algebra.Module.Equiv.Submodule

/-! # Comparing the two ordinary coordinate realizations of a jet -/

@[expose] public noncomputable section

open Set Filter
open scoped BigOperators ContDiff Topology

namespace GenericRigidity.Jets

/-- Identifying finite-support and finite-function multi-indices preserves all
component multiplicities and their total order. -/
def ordinaryIndexEquiv (n s : ℕ) : JetIndex n s ≃ Ordinary.MultiIndex n s where
  toFun α := ⟨α.val, by simpa [order, Finsupp.sum_fintype] using α.prop⟩
  invFun β := ⟨Ordinary.exponent β, by
    simpa [order, Finsupp.sum_fintype, Ordinary.exponent] using β.prop⟩
  left_inv α := Subtype.ext (Finsupp.ext fun _ => rfl)
  right_inv β := Subtype.ext rfl

/-- Reindex the coordinates of an ordinary jet, without rescaling derivatives. -/
def ordinaryCoordinateEquiv (n q s : ℕ) :
    OrdinaryJet n q s ≃L[ℝ] Ordinary.OrdinaryJet n q s where
  toFun J a β := J a ((ordinaryIndexEquiv n s).symm β)
  invFun J a α := J a (ordinaryIndexEquiv n s α)
  left_inv J := by funext a α; simp
  right_inv J := by funext a β; simp
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  continuous_toFun := continuous_pi fun a => continuous_pi fun β =>
    (continuous_apply _).comp (continuous_apply a)
  continuous_invFun := continuous_pi fun a => continuous_pi fun α =>
    (continuous_apply _).comp (continuous_apply a)

/-- The two factorial-normalized Taylor polynomial representatives coincide
coefficient by coefficient. -/
theorem taylorPolynomial_ordinaryCoordinateEquiv {n q s : ℕ} (J : OrdinaryJet n q s) (a : Fin q) :
    Ordinary.taylorPolynomial (ordinaryCoordinateEquiv n q s J) a = taylorPolynomial J a := by
  unfold Ordinary.taylorPolynomial taylorPolynomial
  exact Fintype.sum_equiv (ordinaryIndexEquiv n s).symm _ _ fun _ => rfl

/-- The ordinary one-coordinate derivative agrees with evaluation of the
Fréchet derivative on that coordinate vector at a differentiability point. -/
theorem coordinatePartial_eq_fderiv {n : ℕ} {f : (Fin n → ℝ) → ℝ} {x : Fin n → ℝ}
    (hf : DifferentiableAt ℝ f x) (i : Fin n) :
    Ordinary.coordinatePartial i f x = fderiv ℝ f x (Pi.single i 1) := by
  have ha : HasFDerivAt f (fderiv ℝ f x) (Function.update x i (x i)) := by
    simpa using hf.hasFDerivAt
  exact (ha.comp_hasDerivAt (x i) (hasDerivAt_update x i (x i))).deriv

private theorem partialWord_eq_coordinatePartials {n : ℕ} {V : Set (Fin n → ℝ)}
    (hV : IsOpen V) {f g : (Fin n → ℝ) → ℝ} (he : EqOn f g V)
    (hg : ContDiffOn ℝ ∞ g V) (l : List (Fin n)) :
    EqOn (Ordinary.partialWord l f) (coordinatePartials g l) V := by
  induction l generalizing f g with
  | nil => exact he
  | cons i l ih =>
    apply ih
    · intro x hx
      have hxe := hV.mem_nhds hx
      have hfg := he.eventuallyEq_of_mem hxe
      have hfd := ((hg.contDiffAt hxe).congr_of_eventuallyEq hfg).differentiableAt (by simp)
      rw [coordinatePartial_eq_fderiv hfd, hfg.fderiv_eq]
    · exact (hg.fderiv_of_isOpen hV (by simp)).clm_apply contDiffOn_const

/-- On an open smooth coordinate domain the two conventions compute the
same actual derivatives, including the zeroth derivative. -/
theorem ordinaryCoordinateEquiv_jetAt {n q s : ℕ} {V : Set (Fin n → ℝ)}
    (hV : IsOpen V) {f : (Fin n → ℝ) → Fin q → ℝ} (hf : ContDiffOn ℝ ∞ f V)
    {x : Fin n → ℝ} (hx : x ∈ V) :
    ordinaryCoordinateEquiv n q s (jetAt s f x) =
      fun a β => Ordinary.partialWord (Ordinary.directions β) (fun y => f y a) x := by
  funext a β
  exact (partialWord_eq_coordinatePartials hV (fun _ _ => rfl)
    ((contDiff_apply ℝ (fun _ : Fin q => ℝ) a).comp_contDiffOn hf)
    (Ordinary.directions β) hx).symm

/-- The actual graph residual from the model finite-kernel calculation, on the
canonical finite-support jet domain. It evaluates the original prolonged equations. -/
def canonicalGraphResidual (k : ℕ) (c : Fin (k+2) → ℝ) :
    OrdinaryJet (k+2) 1 (k+4) →ₗ[ℝ]
      (GenericRigidity.Algebra.ScalarModel.Var k → Ordinary.GraphResidualList k) ×
        Ordinary.GraphResidualList k :=
  (Ordinary.finiteGraphResidual k c).comp (ordinaryCoordinateEquiv (k+2) 1 (k+4)).toLinearMap

/-- The scalar polynomial solution space equals the monomial space used by
the canonical graph immersion, in the same named variables. -/
theorem solutionSpace_eq_graphSpace (k : ℕ) :
    GenericRigidity.Algebra.ScalarModel.solutionSpace k = GenericRigidity.ScalarModel.graphSpace k := by
  unfold GenericRigidity.Algebra.ScalarModel.solutionSpace GenericRigidity.ScalarModel.graphSpace
  congr 1
  ext m
  exact (GenericRigidity.ScalarModel.graphExponent_modes m).symm

/-- Membership in the canonical residual kernel is equivalent to the
centered Taylor representative solving the scalar graph equations. -/
theorem mem_canonicalGraphResidual_ker_iff (k : ℕ) (c : Fin (k+2) → ℝ)
    (J : OrdinaryJet (k+2) 1 (k+4)) :
    J ∈ LinearMap.ker (canonicalGraphResidual k c) ↔
      MvPolynomial.renameEquiv ℝ (Ordinary.graphCoordinates k).symm
        (Ordinary.translatePolynomial (-c) (taylorPolynomial J 0)) ∈
        GenericRigidity.Algebra.ScalarModel.solutionSpace k := by
  rw [← taylorPolynomial_ordinaryCoordinateEquiv]
  exact Ordinary.mem_finiteGraphKernel_iff c (ordinaryCoordinateEquiv _ _ _ J)

/-- Reindexing identifies the two genuine linear residual kernels. -/
def canonicalGraphKernelEquiv (k : ℕ) (c : Fin (k+2) → ℝ) :
    LinearMap.ker (canonicalGraphResidual k c) ≃ₗ[ℝ] LinearMap.ker (Ordinary.finiteGraphResidual k c) :=
  by
    rw [canonicalGraphResidual, LinearMap.ker_comp]
    exact (ordinaryCoordinateEquiv (k+2) 1 (k+4)).toLinearEquiv.ofSubmodule' _

theorem finrank_canonicalGraphResidual_ker (k : ℕ) (c : Fin (k+2) → ℝ) :
    Module.finrank ℝ (LinearMap.ker (canonicalGraphResidual k c)) = (k+2)*(k+3)/2 :=
  (canonicalGraphKernelEquiv k c).finrank_eq.trans (Ordinary.finrank_finiteGraphKernel k c)

end GenericRigidity.Jets
