module

public import GenericRigidity.Jets.PrimaryAdapter
public import GenericRigidity.Algebra.ModelElimination

/-! The explicit polynomial graph's scalar kernel in primary Finsupp jet coordinates. -/

@[expose] public noncomputable section

namespace GenericRigidity.Algebra.PrimaryModelKernel

open GenericRigidity.Jets.Ordinary GenericRigidity.Jets
open scoped ContDiff Topology

abbrev PrimaryResidual (k : ℕ) :=
  (ScalarModel.Var k → JetIndex (k+2) (k+2) → ℝ) × (JetIndex (k+2) (k+2) → ℝ)

/-- Reindex the derivatives of each diagonal equation and the last equation L. -/
def residualEquiv (k : ℕ) :
    ((ScalarModel.Var k → GraphResidualList k) × GraphResidualList k) ≃ₗ[ℝ] PrimaryResidual k where
  toFun r := (fun i α => r.1 i (primaryIndexEquiv _ _ α), fun α => r.2 (primaryIndexEquiv _ _ α))
  invFun r := (fun i α => r.1 i ((primaryIndexEquiv _ _).symm α),
    fun α => r.2 ((primaryIndexEquiv _ _).symm α))
  left_inv r := by ext <;> simp
  right_inv r := by ext <;> simp
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- Source dimension n=k+2, scalar target q=1, input order n+2, residual order n. -/
def residual (k : ℕ) (c : GraphDomain k) :
    Jets.OrdinaryJet (k+2) 1 (k+4) →ₗ[ℝ] PrimaryResidual k :=
  (residualEquiv k).toLinearMap.comp
    ((finiteGraphResidual k c).comp (primaryJetEquiv _ _ _).toLinearMap)

theorem mem_kernel_iff (k : ℕ) (c : GraphDomain k) (J : Jets.OrdinaryJet (k+2) 1 (k+4)) :
    J ∈ LinearMap.ker (residual k c) ↔
      primaryJetEquiv _ _ _ J ∈ LinearMap.ker (finiteGraphResidual k c) := by
  change residualEquiv k _ = 0 ↔ _
  exact (residualEquiv k).map_eq_zero_iff

def kernelEquiv (k : ℕ) (c : GraphDomain k) :
    LinearMap.ker (residual k c) ≃ₗ[ℝ] LinearMap.ker (finiteGraphResidual k c) where
  toFun J := ⟨primaryJetEquiv _ _ _ J.val, (mem_kernel_iff k c J.val).mp J.property⟩
  invFun J := ⟨(primaryJetEquiv _ _ _).symm J.val, (mem_kernel_iff k c _).mpr (by simp)⟩
  left_inv J := Subtype.ext ((primaryJetEquiv _ _ _).symm_apply_apply J.val)
  right_inv J := Subtype.ext ((primaryJetEquiv _ _ _).apply_symm_apply J.val)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem finrank_kernel (k : ℕ) (c : GraphDomain k) :
    Module.finrank ℝ (LinearMap.ker (residual k c)) = (k+2)*(k+3)/2 :=
  (kernelEquiv k c).finrank_eq.trans (finrank_finiteGraphKernel k c)

variable {k : ℕ}

/-- Actual primary scalar jet, using the sole output component of Fin 1. -/
def scalarJet (s : ℕ) (c : GraphDomain k) (u : GraphDomain k → ℝ) :
    Jets.OrdinaryJet (k+2) 1 s := jetAt s (fun x (_ : Fin 1) => u x) c

private theorem coordinatePartials_germ {f g : GraphDomain k → ℝ} {c : GraphDomain k}
    (w : List (Fin (k+2))) (h : f =ᶠ[𝓝 c] g) :
    coordinatePartials f w =ᶠ[𝓝 c] coordinatePartials g w := by
  induction w generalizing f g with
  | nil => exact h
  | cons i w ih =>
    apply ih
    exact (h.fderiv (𝕜 := ℝ)).mono fun x hx => congrArg (fun l => l (Pi.single i 1)) hx

theorem scalarJet_transport_on (s : ℕ) {U : Set (GraphDomain k)} {c : GraphDomain k}
    (hU : IsOpen U) (hc : c ∈ U) (u : GraphDomain k → ℝ) (hu : ContDiffOn ℝ ∞ u U) :
    primaryJetEquiv _ _ _ (scalarJet s c u) = graphScalarJet s c u := by
  obtain ⟨v,hv,hg⟩ := exists_global_smooth_of_contDiffOn hU hc hu
  have hj : scalarJet s c v = scalarJet s c u := by
    funext a α
    exact (coordinatePartials_germ α.val.toMultiset.toList hg).eq_of_nhds
  rw [← hj, ← graphScalarJet_congr_germ hg]
  exact primaryJetEquiv_jetAt s (contDiff_pi.mpr fun _ => hv) c

theorem residual_scalarJet_on {U : Set (GraphDomain k)} {c : GraphDomain k}
    (hU : IsOpen U) (hc : c ∈ U) (u : GraphDomain k → ℝ) (hu : ContDiffOn ℝ ∞ u U) :
    residual k c (scalarJet (k+4) c u) = residualEquiv k (smoothGraphResidual k c u) := by
  change residualEquiv k (finiteGraphResidual k c (primaryJetEquiv _ _ _ _)) = _
  rw [scalarJet_transport_on _ hU hc u hu, smoothGraphResidual_eq_finiteGraphResidual_on k hU hc hu]

theorem eliminated_vanishes_iff_on {U : Set (GraphDomain k)} (hU : IsOpen U)
    (hc : (fun _ => 1) ∈ U) (u : GraphDomain k → ℝ) (hu : ContDiffOn ℝ ∞ u U) :
    VanishesThrough (k+2) (fun _ => 1) (ModelElimination.eliminatedSmooth u) ↔
      scalarJet (k+4) (fun _ => 1) u ∈ LinearMap.ker (residual k (fun _ => 1)) := by
  rw [ModelElimination.eliminatedSmooth_vanishes_iff_on hU hc u hu, mem_kernel_iff,
    scalarJet_transport_on _ hU hc u hu]

end GenericRigidity.Algebra.PrimaryModelKernel
