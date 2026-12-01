module

public import GenericRigidity.Jets.LocalGerms
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-! # Finite derivative vanishing under a smooth change of residual equations

The row multiplier is a field of operators. Invertibility at the marked point
suffices because the inverse is smooth on a possibly smaller open patch. -/

@[expose] public noncomputable section

open Set Filter
open scoped Topology ContDiff BigOperators

namespace GenericRigidity.Jets.Ordinary

variable {n s : ℕ} {c : Fin n → ℝ} {U : Set (Fin n → ℝ)}
  {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  [NormedAddCommGroup W] [NormedSpace ℝ W]

/-- Every scalar observation of the residual has zero ordinary derivatives up
to the indicated order, including the residual value itself. -/
def VanishesThrough (s : ℕ) (c : Fin n → ℝ) (θ : (Fin n → ℝ) → V) : Prop :=
  ∀ ℓ : V →L[ℝ] ℝ, SameDerivatives s c (fun x ↦ ℓ (θ x)) (fun _ ↦ 0)

theorem vanishesThrough_congr_germ {θ θ' : (Fin n → ℝ) → V} (h : θ =ᶠ[𝓝 c] θ') :
    VanishesThrough s c θ ↔ VanishesThrough s c θ' := by
  have h' (ℓ : V →L[ℝ] ℝ) : SameDerivatives s c (fun x ↦ ℓ (θ x)) (fun x ↦ ℓ (θ' x)) :=
    fun w _ ↦ (partialWord_congr_germ w (h.mono fun _ he ↦ congrArg ℓ he)).self_of_nhds
  exact ⟨fun hz ℓ ↦ (h' ℓ).symm.trans (hz ℓ), fun hz ℓ ↦ (h' ℓ).trans (hz ℓ)⟩

/-- Local product and sum rules for a finite row of smooth variable coefficients. -/
theorem sameDerivatives_rowSum_zero_on {ι : Type*} [Fintype ι]
    (a v : ι → (Fin n → ℝ) → ℝ) (hU : IsOpen U) (hc : c ∈ U)
    (ha : ∀ i, ContDiffOn ℝ ∞ (a i) U) (hv : ∀ i, ContDiffOn ℝ ∞ (v i) U)
    (hz : ∀ i, SameDerivatives s c (v i) (fun _ ↦ 0)) :
    SameDerivatives s c (fun x ↦ ∑ i, a i x * v i x) (fun _ ↦ 0) := by
  classical
  choose A hA hmatchA using fun i ↦ exists_global_smooth_of_contDiffOn hU hc (ha i)
  choose R hR hmatchR using fun i ↦ exists_global_smooth_of_contDiffOn hU hc (hv i)
  have hRz (i : ι) : SameDerivatives s c (R i) (fun _ ↦ 0) := by
    intro w hw
    exact ((partialWord_congr_germ w (hmatchR i)).self_of_nhds).trans (hz i w hw)
  have hprod (i : ι) : SameDerivatives s c (fun x ↦ A i x * R i x) (fun _ ↦ 0) := by
    simpa using (hRz i).mul_left (hR i) contDiff_const (hA i)
  have hsum : SameDerivatives s c (fun x ↦ ∑ i, A i x * R i x) (fun _ ↦ 0) := by
    simpa using SameDerivatives.sum Finset.univ (fun i _ ↦ hprod i)
      (fun i _ ↦ (hA i).mul (hR i)) (fun _ _ ↦ contDiff_const)
  have he : (fun x ↦ ∑ i, a i x * v i x) =ᶠ[𝓝 c] (fun x ↦ ∑ i, A i x * R i x) := by
    filter_upwards [Filter.eventually_all.mpr hmatchA, Filter.eventually_all.mpr hmatchR] with x hx hy
    simp [hx, hy]
  intro w hw
  exact (partialWord_congr_germ w he).self_of_nhds.trans (hsum w hw)

variable {θ : (Fin n → ℝ) → V} {A : (Fin n → ℝ) → V →L[ℝ] W}

private theorem scalar_basis_expansion {ι : Type*} [Fintype ι] (b : Module.Basis ι ℝ V)
    (L : V →L[ℝ] W) (ℓ : W →L[ℝ] ℝ) (v : V) :
    ℓ (L v) = ∑ i, ℓ (L (b i)) * b.repr v i := by
  conv_lhs => rw [← b.sum_repr v]
  simp only [map_sum, map_smul, smul_eq_mul]
  exact Finset.sum_congr rfl fun _ _ ↦ mul_comm _ _

/-- A finite-dimensional row field may be rectangular in the forward direction. -/
theorem vanishesThrough_clm_apply_on [FiniteDimensional ℝ V] (hU : IsOpen U) (hc : c ∈ U)
    (hA : ContDiffOn ℝ ∞ A U) (hθ : ContDiffOn ℝ ∞ θ U) (hz : VanishesThrough s c θ) :
    VanishesThrough s c (fun x ↦ A x (θ x)) := by
  let b := Module.finBasis ℝ V
  intro ℓ
  have he : (fun x ↦ ℓ (A x (θ x))) = fun x ↦ ∑ i, ℓ (A x (b i)) * b.repr (θ x) i :=
    funext fun x ↦ scalar_basis_expansion b (A x) ℓ (θ x)
  rw [he]
  apply sameDerivatives_rowSum_zero_on _ _ hU hc
  · intro i
    exact ℓ.contDiff.comp_contDiffOn (hA.clm_apply contDiffOn_const)
  · intro i
    exact (b.coord i).toContinuousLinearMap.contDiff.comp_contDiffOn hθ
  · intro i
    exact hz (b.coord i).toContinuousLinearMap

/-- The scalar observations can be taken just in one finite basis. -/
theorem vanishesThrough_iff_basis_on [FiniteDimensional ℝ V] {ι : Type*} [Fintype ι]
    (b : Module.Basis ι ℝ V) (hU : IsOpen U) (hc : c ∈ U) (hθ : ContDiffOn ℝ ∞ θ U) :
    VanishesThrough s c θ ↔ ∀ i, SameDerivatives s c (fun x ↦ b.repr (θ x) i) (fun _ ↦ 0) := by
  refine ⟨fun hz i ↦ hz (b.coord i).toContinuousLinearMap, ?_⟩
  intro hz ℓ
  have he (v : V) : ℓ v = ∑ i, ℓ (b i) * b.repr v i :=
    scalar_basis_expansion b (ContinuousLinearMap.id ℝ V) ℓ v
  simp_rw [he (θ _)]
  apply sameDerivatives_rowSum_zero_on _ _ hU hc (fun _ ↦ contDiffOn_const) _ hz
  intro i
  exact (b.coord i).toContinuousLinearMap.contDiff.comp_contDiffOn hθ

theorem vanishesThrough_iff_coordinates_on {ι : Type*} [Fintype ι] {θ : (Fin n → ℝ) → ι → ℝ}
    (hU : IsOpen U) (hc : c ∈ U) (hθ : ContDiffOn ℝ ∞ θ U) :
    VanishesThrough s c θ ↔ ∀ i, SameDerivatives s c (fun x ↦ θ x i) (fun _ ↦ 0) := by
  classical
  simpa using (vanishesThrough_iff_basis_on (s := s) (Pi.basisFun ℝ ι) hU hc hθ)

/-- A smooth point-dependent invertible change of equations preserves vanishing
through every fixed finite order. Both fields only need to be smooth on the patch,
and the multiplier need only be invertible at the marked point. -/
theorem vanishesThrough_clm_apply_iff_on [FiniteDimensional ℝ V] [FiniteDimensional ℝ W]
    (hU : IsOpen U) (hc : c ∈ U) (hA : ContDiffOn ℝ ∞ A U) (hθ : ContDiffOn ℝ ∞ θ U)
    (hi : (A c).IsInvertible) :
    VanishesThrough s c (fun x ↦ A x (θ x)) ↔ VanishesThrough s c θ := by
  refine ⟨?_, vanishesThrough_clm_apply_on hU hc hA hθ⟩
  intro h
  let S := U ∩ {x | (A x).IsInvertible}
  have hS : IsOpen S := hA.continuousOn.isOpen_inter_preimage hU
    ContinuousLinearMap.isOpen_setOfPred_isInvertible
  have hcs : c ∈ S := ⟨hc, hi⟩
  have hinv : ContDiffOn ℝ ∞ (fun x ↦ (A x).inverse) S :=
    fun x hx ↦ hx.2.contDiffAt_map_inverse.comp_contDiffWithinAt x ((hA.mono inter_subset_left) x hx)
  have hz := vanishesThrough_clm_apply_on hS hcs hinv ((hA.clm_apply hθ).mono inter_subset_left) h
  apply (vanishesThrough_congr_germ _).mp hz
  filter_upwards [hS.mem_nhds hcs] with x hx
  exact hx.2.inverse_apply_self (θ x)

/-- Vanishing for arbitrary finite output labels, tested on canonical multi-indices. -/
theorem vanishesThrough_iff_multiIndex_on {ι : Type*} [Fintype ι] {θ : (Fin n → ℝ) → ι → ℝ}
    (hU : IsOpen U) (hc : c ∈ U) (hθ : ContDiffOn ℝ ∞ θ U) :
    VanishesThrough s c θ ↔ ∀ i (α : MultiIndex n s),
      partialWord (directions α) (fun x ↦ θ x i) c = 0 := by
  rw [vanishesThrough_iff_coordinates_on hU hc hθ]
  constructor
  · intro hz i α
    have h := hz i (directions α) (by simpa [length_directions] using α.property)
    simpa [partialWord_zero] using h
  · intro hz i w hw
    let α := indexOfWord w hw
    have heq : w.Perm (directions α) := List.perm_iff_count.mpr fun j ↦ (count_directions α j).symm
    have hθi : ContDiffOn ℝ ∞ (fun x ↦ θ x i) U :=
      (contDiff_apply ℝ (fun _ : ι ↦ ℝ) i).comp_contDiffOn hθ
    obtain ⟨R, hR, he⟩ := exists_global_smooth_of_contDiffOn hU hc hθi
    rw [← (partialWord_congr_germ w he).self_of_nhds, partialWord_perm heq hR,
      (partialWord_congr_germ (directions α) he).self_of_nhds, hz i α]
    simp [partialWord_zero]

/-- The zero test on an ordinary finite jet agrees with all-word derivative vanishing. -/
theorem vanishesThrough_iff_smoothJetAt_eq_zero_on {q : ℕ} {θ : (Fin n → ℝ) → Fin q → ℝ}
    (hU : IsOpen U) (hc : c ∈ U) (hθ : ContDiffOn ℝ ∞ θ U) :
    VanishesThrough s c θ ↔ smoothJetAt s θ c = 0 := by
  rw [vanishesThrough_iff_multiIndex_on hU hc hθ]
  exact ⟨fun h ↦ funext fun i ↦ funext fun α ↦ h i α,
    fun h i α ↦ congrFun (congrFun h i) α⟩

/-- Transfer to an actual residual agreeing with the changed system as a germ.
The residual itself may have arbitrary values outside that neighborhood. -/
theorem vanishesThrough_iff_of_rowChange_germ [FiniteDimensional ℝ V] [FiniteDimensional ℝ W]
    {ψ : (Fin n → ℝ) → W} (hU : IsOpen U) (hc : c ∈ U)
    (hA : ContDiffOn ℝ ∞ A U) (hθ : ContDiffOn ℝ ∞ θ U) (hi : (A c).IsInvertible)
    (he : ψ =ᶠ[𝓝 c] fun x ↦ A x (θ x)) :
    VanishesThrough s c ψ ↔ VanishesThrough s c θ :=
  (vanishesThrough_congr_germ he).trans (vanishesThrough_clm_apply_iff_on hU hc hA hθ hi)

theorem smoothJetAt_eq_zero_iff_of_rowChange_germ {q r : ℕ}
    {θ : (Fin n → ℝ) → Fin q → ℝ} {ψ : (Fin n → ℝ) → Fin r → ℝ}
    {A : (Fin n → ℝ) → (Fin q → ℝ) →L[ℝ] (Fin r → ℝ)}
    (hU : IsOpen U) (hc : c ∈ U)
    (hA : ContDiffOn ℝ ∞ A U) (hθ : ContDiffOn ℝ ∞ θ U) (hψ : ContDiffOn ℝ ∞ ψ U)
    (hi : (A c).IsInvertible) (he : ψ =ᶠ[𝓝 c] fun x ↦ A x (θ x)) :
    smoothJetAt s ψ c = 0 ↔ smoothJetAt s θ c = 0 :=
  (vanishesThrough_iff_smoothJetAt_eq_zero_on hU hc hψ).symm.trans <|
    (vanishesThrough_iff_of_rowChange_germ hU hc hA hθ hi he).trans
      (vanishesThrough_iff_smoothJetAt_eq_zero_on hU hc hθ)

end GenericRigidity.Jets.Ordinary
