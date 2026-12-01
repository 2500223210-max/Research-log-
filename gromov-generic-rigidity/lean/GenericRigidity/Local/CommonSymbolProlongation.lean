module

public import GenericRigidity.Local.CommonSymbolRows
public import GenericRigidity.Local.MetricSymbolLocus
public import GenericRigidity.Local.ProlongedElimination

/-! # Actual comparison jets in the prolonged selected-row kernel -/

@[expose] public noncomputable section

open Set Filter Matrix MvPolynomial GenericRigidity.Jets
open scoped ContDiff Topology

namespace GenericRigidity.LocalRigidity

variable {n q K : ℕ}

/-- A scalar equation which vanishes on the whole open patch has all its finite
prolongations zero. The matrix here is the published variable-coefficient operator. -/
theorem primary_prolongation_eq_zero_of_eliminated_eqOn
    (I : Fin q ↪ Local.DerivativeRow n) (d : ℕ)
    {F : (Fin n → ℝ) → Fin q → ℝ} {u : (Fin n → ℝ) → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    (hF : ContDiffOn ℝ ∞ F U) (hu : ContDiffOn ℝ ∞ u U)
    (hdet : ∀ y ∈ U, Local.selectedDet I F y ≠ 0)
    (hzero : ∀ r, EqOn (Local.eliminatedOnMaps I F u r) 0 U) :
    ∀ x ∈ U, (Local.evaluatedProlongation I d (jetAt (2+d) F x)) *ᵥ
      (fun β => smoothCoordinate u x β.val) = 0 := by
  intro x hx
  apply (Local.evaluatedProlongation_kernel_iff_on I d hU hx hF hu hdet).mpr
  intro r α _
  have he : Local.eliminatedOnMaps I F u r =ᶠ[𝓝 x] 0 :=
    Filter.eventually_of_mem (hU.mem_nhds hx) fun y hy => hzero r hy
  rw [smoothCoordinate_congr he α, smoothCoordinate]
  change coordinatePartials (fun _ : Fin n → ℝ => (0 : ℝ)) α.toMultiset.toList x = 0
  rw [coordinatePartials_eq_iteratedFDeriv contDiff_const]
  simp

local notation "E[" n "]" => EuclideanSpace ℝ (Fin n)

variable {f g : E[n] → E[q]} {U : Set E[n]}
  {P : MvPolynomial (MetricVariable n K) ℝ}

/-- The same actual common symbol forces every comparison component into the
primary prolonged kernel at every point of the nonsingular open patch. -/
theorem primary_prolongation_eq_zero_of_common_symbol_on
    (hP : aeval (metricJetFamily q K) P = 0)
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
    (hi : ∀ y ∈ U, Function.Injective (fderiv ℝ f y))
    (hm : ∀ a b, EqOn (coordinateGram f a b) (coordinateGram g a b) U)
    (htop : ∀ x ∈ U, ∃ d : Sym2 (Fin n), ∃ α : JetIndex n K, order α.val = K ∧
      eval (euclideanMetricJet K f x) (pderiv (d,α) P) ≠ 0)
    (hpencil : ∀ x ∈ U, HasSeparatingHessianPencils f x)
    (I : Fin q ↪ Local.DerivativeRow n)
    (hI : ∀ x ∈ U, ((Local.derivativeMatrix (by decide : 2 ≤ 2)
      (rawEuclideanJet 2 f x)).submatrix I id).det ≠ 0) (d : ℕ) :
    ∀ x ∈ U, ∀ a : Fin q,
      (Local.evaluatedProlongation I d (rawEuclideanJet (2+d) f x)) *ᵥ
        (rawEuclideanJet (2+d) g x a) = 0 := by
  let c := euclideanTuple n
  let b := euclideanTuple q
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
  have hdet : ∀ y ∈ V, Local.selectedDet I F y ≠ 0 := by
    intro y hy
    simpa only [Local.selectedDet, rawEuclideanJet, c, b, F,
      ContinuousLinearEquiv.apply_symm_apply] using hI (c.symm y) hy
  intro x hx a
  have hzero := eqOn_raw_eliminatedJet_zero_of_common_symbol hP hU hf hg hi hm htop
    hpencil (by decide : 2 ≤ 2) I hI a
  have hr : ∀ r, EqOn (Local.eliminatedOnMaps I F (fun y => G y a) r) 0 V := by
    intro r y hy
    exact congrFun (hzero hy) r
  have hxV : c x ∈ V := by simpa only [V, mem_preimage, ContinuousLinearEquiv.symm_apply_apply]
  exact primary_prolongation_eq_zero_of_eliminated_eqOn I d hV hF
    ((contDiffOn_pi.mp hG) a) hdet hr (c x) hxV

/-- One fixed formally surviving metric partial gives the preceding kernel
conclusion on every open patch where its actual map-jet polynomial is nonzero. -/
theorem primary_prolongation_eq_zero_of_metricSymbolCondition_on
    (hP : aeval (metricJetFamily q K) P = 0)
    (v : MetricVariable n K) (hv : order v.2.val = K)
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
    (hi : ∀ y ∈ U, Function.Injective (fderiv ℝ f y))
    (hm : ∀ a b, EqOn (coordinateGram f a b) (coordinateGram g a b) U)
    (hcondition : ∀ x ∈ U, eval (Function.uncurry (rawEuclideanJet (K+1) f x))
      (metricSymbolCondition q P v) ≠ 0)
    (hpencil : ∀ x ∈ U, HasSeparatingHessianPencils f x)
    (I : Fin q ↪ Local.DerivativeRow n)
    (hI : ∀ x ∈ U, ((Local.derivativeMatrix (by decide : 2 ≤ 2)
      (rawEuclideanJet 2 f x)).submatrix I id).det ≠ 0) (d : ℕ) :
    ∀ x ∈ U, ∀ a : Fin q,
      (Local.evaluatedProlongation I d (rawEuclideanJet (2+d) f x)) *ᵥ
        (rawEuclideanJet (2+d) g x a) = 0 := by
  apply primary_prolongation_eq_zero_of_common_symbol_on hP hU hf hg hi hm ?_ hpencil I hI d
  intro x hx
  exact ⟨v.1, v.2, hv, (eval_metricSymbolCondition_on P v hU hf hx).symm.trans_ne
    (hcondition x hx)⟩

end GenericRigidity.LocalRigidity
