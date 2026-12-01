module

public import GenericRigidity.Local.CommonSymbolRecovery

/-! # The dimension of the normal-Hessian space at an actual immersion -/

public section

open Set Module
open scoped InnerProductSpace ContDiff

namespace GenericRigidity.LocalRigidity

section Ambient

variable {E F ι : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F]
  {f : E → F} {x : E}

/-- Tangent vectors pair trivially with the actual normal second derivative. -/
theorem range_fderiv_le_ker_normalHessianPairing (hi : Function.Injective (fderiv ℝ f x)) :
    LinearMap.range (fderiv ℝ f x).toLinearMap ≤ LinearMap.ker (normalHessianPairing f x) := by
  rintro _ ⟨a,rfl⟩
  apply LinearMap.mem_ker.mpr
  funext b c
  exact (real_inner_comm _ _).trans (coordinateTangentCorrection_normal hi b c a)

/-- At an immersion the dimension of the normal-Hessian range is at most the codimension. -/
theorem finrank_range_normalHessianPairing_le (hi : Function.Injective (fderiv ℝ f x)) :
    finrank ℝ (LinearMap.range (normalHessianPairing f x)) ≤ finrank ℝ F - finrank ℝ E := by
  have hk := Submodule.finrank_mono (range_fderiv_le_ker_normalHessianPairing hi)
  have hD := LinearMap.finrank_range_of_inj (f := (fderiv ℝ f x).toLinearMap) hi
  have h := (normalHessianPairing f x).finrank_range_add_finrank_ker
  omega

/-- Full span of the first and second derivatives forces the pairing kernel to be
exactly the tangent space. The prescribed directions may be any spanning jet family. -/
theorem ker_normalHessianPairing_eq_range_fderiv (hi : Function.Injective (fderiv ℝ f x))
    (directions : ι → E)
    (hspan : Submodule.span ℝ (Set.range (Globalization.derivativeColumn directions f x)) = ⊤) :
    LinearMap.ker (normalHessianPairing f x) = LinearMap.range (fderiv ℝ f x).toLinearMap := by
  refine le_antisymm ?_ (range_fderiv_le_ker_normalHessianPairing hi)
  intro v hv
  let N := canonicalNormalPart f x v
  have hN : normalHessianPairing f x N = 0 :=
    (normalHessianPairing_canonicalNormalPart hi v).trans hv
  have horth (a : E) : inner ℝ N (fderiv ℝ f x a) = 0 := canonicalNormalPart_normal hi v a
  have hH (a b : E) : inner ℝ N (fderiv ℝ (fderiv ℝ f) x a b) = 0 := by
    have h := congrFun (congrFun hN a) b
    change inner ℝ N (_ - _) = 0 at h
    simpa only [inner_sub_right, horth, sub_zero] using h
  have hL : ((innerSL ℝ) N).toLinearMap = 0 := by
    apply LinearMap.ext_on_range hspan
    rintro (i | ⟨i,j⟩)
    · exact horth _
    · change inner ℝ N (iteratedFDeriv ℝ 2 f x ![directions i, directions j]) = 0
      simpa [iteratedFDeriv_two_apply] using hH (directions i) (directions j)
  have hzero : N = 0 := inner_self_eq_zero.mp (LinearMap.congr_fun hL N)
  change v - metricTangentLift f _ x = 0 at hzero
  rw [sub_eq_zero.mp hzero]
  exact metricTangentLift_mem_range _ _ _

/-- First/second derivative span realizes the full normal dimension. -/
theorem finrank_range_normalHessianPairing_eq (hi : Function.Injective (fderiv ℝ f x))
    (directions : ι → E)
    (hspan : Submodule.span ℝ (Set.range (Globalization.derivativeColumn directions f x)) = ⊤) :
    finrank ℝ (LinearMap.range (normalHessianPairing f x)) = finrank ℝ F - finrank ℝ E := by
  have h := (normalHessianPairing f x).finrank_range_add_finrank_ker
  rw [ker_normalHessianPairing_eq_range_fderiv hi directions hspan,
    LinearMap.finrank_range_of_inj (f := (fderiv ℝ f x).toLinearMap) hi] at h
  omega

end Ambient

local notation "E[" n "]" => EuclideanSpace ℝ (Fin n)

variable {n q : ℕ} {ι : Type*} {f : E[n] → E[q]} {x : E[n]}

/-- Independent basis entries preserve the kernel of the true normal pairing
because its values are symmetric bilinear forms for a twice differentiable map. -/
theorem ker_hessianCoordinateTable_comp_normalHessianPairing (hf : ContDiffAt ℝ 2 f x) :
    LinearMap.ker ((hessianCoordinateTable n).comp (normalHessianPairing f x)) =
      LinearMap.ker (normalHessianPairing f x) := by
  ext v
  constructor
  · intro hv
    change hessianCoordinateTable n (normalHessianPairing f x v) = 0 at hv
    change normalHessianPairing f x v = 0
    rw [normalHessianPairing_eq_covariantHessian hf] at hv ⊢
    let L : E[q] →L[ℝ] ℝ := innerSLFlip ℝ v
    have hu : ContDiffAt ℝ 2 (ambientComponent f v) x := L.contDiff.contDiffAt.comp x hf
    let S := scalarCovariantHessianBilinear f (ambientComponent f v) x
    have hS : S = 0 := symmetric_bilinear_eq_of_hessianCoordinateTable S 0
      (scalarCovariantHessian_symmetric hf hu) (fun _ _ => rfl) hv
    exact funext fun a => funext fun b => congrArg (fun T : E[n] →ₗ[ℝ] E[n] →ₗ[ℝ] ℝ => T a b) hS
  · intro hv
    change normalHessianPairing f x v = 0 at hv
    change hessianCoordinateTable n (normalHessianPairing f x v) = 0
    rw [hv, map_zero]

/-- The independent-entry Hessian space has the same dimension as the full
ambient pairing range. -/
theorem finrank_coordinateNormalHessianSpace_eq_pairing (hf : ContDiffAt ℝ 2 f x) :
    finrank ℝ (coordinateNormalHessianSpace f x) = finrank ℝ (LinearMap.range (normalHessianPairing f x)) := by
  have h := ((hessianCoordinateTable n).comp (normalHessianPairing f x)).finrank_range_add_finrank_ker
  rw [ker_hessianCoordinateTable_comp_normalHessianPairing hf] at h
  exact Nat.add_right_cancel (h.trans (normalHessianPairing f x).finrank_range_add_finrank_ker.symm)

/-- Passing to independent entries cannot increase rank, even before imposing C² symmetry. -/
theorem finrank_coordinateNormalHessianSpace_le (hi : Function.Injective (fderiv ℝ f x)) :
    finrank ℝ (coordinateNormalHessianSpace f x) ≤ q-n := by
  have h := finrank_range_normalHessianPairing_le hi
  have hr := ((hessianCoordinateTable n).comp (normalHessianPairing f x)).finrank_range_add_finrank_ker
  have hfull := (normalHessianPairing f x).finrank_range_add_finrank_ker
  have hker := LinearMap.ker_le_ker_comp (normalHessianPairing f x) (hessianCoordinateTable n)
  have hdim := Submodule.finrank_mono hker
  change finrank ℝ (LinearMap.range ((hessianCoordinateTable n).comp (normalHessianPairing f x))) ≤ _
  simp only [finrank_euclideanSpace_fin] at h hr hfull
  omega

/-- A two-jet with full derivative span has exactly q−n independent normal Hessians. -/
theorem finrank_coordinateNormalHessianSpace_eq (hf : ContDiffAt ℝ 2 f x)
    (hi : Function.Injective (fderiv ℝ f x)) (directions : ι → E[n])
    (hspan : Submodule.span ℝ (Set.range (Globalization.derivativeColumn directions f x)) = ⊤) :
    finrank ℝ (coordinateNormalHessianSpace f x) = q-n := by
  rw [finrank_coordinateNormalHessianSpace_eq_pairing hf,
    finrank_range_normalHessianPairing_eq hi directions hspan, finrank_euclideanSpace_fin, finrank_euclideanSpace_fin]

/-- The actual Hessian pencil has dimension at most q at every covector. -/
theorem finrank_coordinateHessianPencil_le (hi : Function.Injective (fderiv ℝ f x))
    (ξ : Fin n → ℝ) :
    finrank ℝ (coordinateNormalHessianSpace f x ⊔ LinearMap.range (coordinateHessianPencilMap ξ) :
      Submodule ℝ (Sym2 (Fin n) → ℝ)) ≤ q := by
  have hnq := LinearMap.finrank_le_finrank_of_injective (f := (fderiv ℝ f x).toLinearMap) hi
  have hH := finrank_coordinateNormalHessianSpace_le hi
  have hA := (coordinateHessianPencilMap ξ).finrank_range_add_finrank_ker
  have hsum := Submodule.finrank_sup_add_finrank_inf_eq (coordinateNormalHessianSpace f x)
    (LinearMap.range (coordinateHessianPencilMap ξ))
  simp only [finrank_euclideanSpace_fin] at hnq
  simp only [Module.finrank_pi, Fintype.card_fin] at hA
  omega


/-- An immersion between equal-dimensional Euclidean spaces has trivial normal-Hessian space. -/
theorem coordinateNormalHessianSpace_eq_bot_of_equal_dimension {f : E[n] → E[n]} {x : E[n]}
    (hi : Function.Injective (fderiv ℝ f x)) : coordinateNormalHessianSpace f x = ⊥ := by
  apply Submodule.finrank_eq_zero.mp
  exact Nat.le_zero.mp (by simpa using finrank_coordinateNormalHessianSpace_le hi)


/-- In maximal target dimension, q independent members of the actual pencil
prove that it has codimension one in the independent symmetric entries. -/
theorem finrank_coordinateHessianPencil_add_one_of_independent
    (hi : Function.Injective (fderiv ℝ f x)) (hcount : q+1 = Fintype.card (Sym2 (Fin n)))
    (ξ : Fin n → ℝ) (v : Fin q → Sym2 (Fin n) → ℝ) (hli : LinearIndependent ℝ v)
    (hv : ∀ i, v i ∈ coordinateNormalHessianSpace f x ⊔ LinearMap.range (coordinateHessianPencilMap ξ)) :
    finrank ℝ (coordinateNormalHessianSpace f x ⊔ LinearMap.range (coordinateHessianPencilMap ξ) :
      Submodule ℝ (Sym2 (Fin n) → ℝ)) + 1 = finrank ℝ (Sym2 (Fin n) → ℝ) := by
  have hsub : Submodule.span ℝ (Set.range v) ≤
      coordinateNormalHessianSpace f x ⊔ LinearMap.range (coordinateHessianPencilMap ξ) :=
    Submodule.span_le.mpr (fun _ ⟨i, hi⟩ => hi ▸ hv i)
  have hlo := Submodule.finrank_mono hsub
  rw [finrank_span_eq_card hli, Fintype.card_fin] at hlo
  rw [le_antisymm (finrank_coordinateHessianPencil_le hi ξ) hlo, Module.finrank_pi, hcount]

end GenericRigidity.LocalRigidity
