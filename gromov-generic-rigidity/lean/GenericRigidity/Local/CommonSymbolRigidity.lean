module

public import GenericRigidity.Local.CommonSymbolRows
public import GenericRigidity.Local.MetricSymbolLocus
public import GenericRigidity.Local.ProlongedKernelMembership

/-! # Genuine local motion from the common metric symbol and the finite kernel chart -/

@[expose] public noncomputable section

open Set Filter MvPolynomial GenericRigidity.Jets
open scoped ContDiff Topology Manifold

namespace GenericRigidity.LocalRigidity.GraphRows

local notation "E[" n "]" => EuclideanSpace ℝ (Fin n)

variable {k K : ℕ} {f g : E[k+2] → E[modelTarget k]} {U : Set E[k+2]}
  {P : MvPolynomial (MetricVariable (k+2) K) ℝ}

/-- The actual common-symbol conditions force all comparison component jets into
the concrete scalar operator. The cleared residual needs no chosen inverse on U. -/
theorem scalarChart_kernel_of_common_symbol_on
    (hP : aeval (metricJetFamily (modelTarget k) K) P = 0)
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
    (hi : ∀ y ∈ U, Function.Injective (fderiv ℝ f y))
    (hm : ∀ a b, EqOn (coordinateGram f a b) (coordinateGram g a b) U)
    (htop : ∀ x ∈ U, ∃ d : Sym2 (Fin (k+2)), ∃ α : JetIndex (k+2) K,
      order α.val = K ∧ eval (euclideanMetricJet K f x) (pderiv (d,α) P) ≠ 0)
    (hpencil : ∀ x ∈ U, HasSeparatingHessianPencils f x) :
    ∀ x ∈ U, ∀ a : Fin (modelTarget k), rawEuclideanJet (k+4) g x a ∈
      (scalarChartOperator k (rawEuclideanJet (k+4) f x)).ker := by
  let c := euclideanTuple (k+2)
  let b := euclideanTuple (modelTarget k)
  let F := b ∘ f ∘ c.symm
  let G := b ∘ g ∘ c.symm
  let V := c.symm ⁻¹' U
  have hV : IsOpen V := hU.preimage c.symm.continuous
  have hF : ContDiffOn ℝ ∞ F V :=
    (hf.comp c.symm.contDiff.contDiffOn fun _ hy => hy).continuousLinearMap_comp
      b.toContinuousLinearMap
  have hG : ContDiffOn ℝ ∞ G V :=
    (hg.comp c.symm.contDiff.contDiffOn fun _ hy => hy).continuousLinearMap_comp
      b.toContinuousLinearMap
  have hz := rowResidualNumerator_eq_zero_of_common_symbol_on hP hU hf hg hi hm htop
    hpencil (by decide : 2 ≤ 2) (scalarKernelChart k).partition
  intro x hx a
  have hzero : EqOn (fun y => clearedCoordinateResidual (scalarKernelChart k).partition
      (jetAt 2 F y) (jetAt 2 G y a)) 0 V := by
    intro y hy
    simpa only [clearedCoordinateResidual, rawEuclideanJet, F, G, c, b,
      ContinuousLinearEquiv.apply_symm_apply, Pi.zero_apply] using hz (c.symm y) hy a
  have hxV : c x ∈ V := by simpa only [V, mem_preimage, ContinuousLinearEquiv.symm_apply_apply]
  exact component_mem_primaryProlongation_ker_of_cleared_eqOn (scalarKernelChart k).partition
    (k+2) hV hF hG hxV a hzero

/-- At a regular finite-kernel-chart center, actual same-metric maps satisfying
the common-symbol conditions differ by one Euclidean motion near that point. -/
theorem exists_local_motion_of_common_symbol
    (hP : aeval (metricJetFamily (modelTarget k) K) P = 0)
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
    (hi : ∀ y ∈ U, Function.Injective (fderiv ℝ f y))
    (hm : ∀ a b, EqOn (coordinateGram f a b) (coordinateGram g a b) U)
    (htop : ∀ x ∈ U, ∃ d : Sym2 (Fin (k+2)), ∃ α : JetIndex (k+2) K,
      order α.val = K ∧ eval (euclideanMetricJet K f x) (pderiv (d,α) P) ≠ 0)
    (hpencil : ∀ x ∈ U, HasSeparatingHessianPencils f x)
    {x : E[k+2]} (hx : x ∈ U)
    (hchart : eval (Function.uncurry (rawEuclideanJet (k+4) f x))
      (scalarKernelChart k).polynomial ≠ 0) :
    ∃ Q : E[modelTarget k] ≃ₗᵢ[ℝ] E[modelTarget k], ∃ v : E[modelTarget k],
      g =ᶠ[𝓝 x] fun y => Q (f y) + v := by
  apply exists_local_motion_of_scalarChart_kernel (euclideanTuple (k+2))
    (euclideanTuple (modelTarget k)) hU hf hg hx hchart
    (scalarChart_kernel_of_common_symbol_on hP hU hf hg hi hm htop hpencil)
  intro y hy i j
  exact (hm ((euclideanTuple (k+2)).symm (Pi.single i 1))
    ((euclideanTuple (k+2)).symm (Pi.single j 1)) hy).symm

/-- A fixed nonzero ordinary-jet symbol condition can be used throughout the
patch, while the concrete scalar-kernel polynomial is needed only at the mark. -/
theorem exists_local_motion_of_metricSymbolCondition
    (hP : aeval (metricJetFamily (modelTarget k) K) P = 0)
    (v : MetricVariable (k+2) K) (hv : order v.2.val = K)
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
    (hi : ∀ y ∈ U, Function.Injective (fderiv ℝ f y))
    (hm : ∀ a b, EqOn (coordinateGram f a b) (coordinateGram g a b) U)
    (hcondition : ∀ x ∈ U, eval (Function.uncurry (rawEuclideanJet (K+1) f x))
      (metricSymbolCondition (modelTarget k) P v) ≠ 0)
    (hpencil : ∀ x ∈ U, HasSeparatingHessianPencils f x)
    {x : E[k+2]} (hx : x ∈ U)
    (hchart : eval (Function.uncurry (rawEuclideanJet (k+4) f x))
      (scalarKernelChart k).polynomial ≠ 0) :
    ∃ Q : E[modelTarget k] ≃ₗᵢ[ℝ] E[modelTarget k], ∃ b : E[modelTarget k],
      g =ᶠ[𝓝 x] fun y => Q (f y) + b := by
  apply exists_local_motion_of_common_symbol hP hU hf hg hi hm ?_ hpencil hx hchart
  intro y hy
  exact ⟨v.1, v.2, hv, (eval_metricSymbolCondition_on P v hU hf hy).symm.trans_ne
    (hcondition y hy)⟩

end GenericRigidity.LocalRigidity.GraphRows
