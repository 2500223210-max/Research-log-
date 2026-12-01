module

public import GenericRigidity.Local.ProlongedElimination
public import GenericRigidity.Local.OrdinaryRigidity
import all GenericRigidity.Local.OrdinaryToWord
import Mathlib.LinearAlgebra.Matrix.ToLin

@[expose] public section
noncomputable section
namespace GenericRigidity.Local

open Set GenericRigidity.Jets GenericRigidity.LocalRigidity
open scoped ContDiff Topology Matrix Manifold

variable {n q : ℕ} {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

private theorem jetWord (t : F ≃L[ℝ] (Fin q → ℝ)) {f : (Fin n → ℝ) → F}
    {U : Set (Fin n → ℝ)} (ho : IsOpen U) (hf : ContDiffOn ℝ ∞ f U)
    {x : Fin n → ℝ} (hx : x ∈ U) (a : Fin q) (k : Fin 3) (w : Fin k.val → Fin n) :
    jetAt 2 (t ∘ f) x a (indexOfBasisWord k w) =
      t (iteratedFDeriv ℝ k.val f x (fun i => Pi.single (w i) 1)) a := by
  have ht : ContDiffOn ℝ ∞ (t ∘ f) U := t.contDiff.comp_contDiffOn hf
  have h := congrFun (congrFun (ordinaryToWord_jetAt_on (D := 2) ho ht hx a) k) w
  let L := (ContinuousLinearMap.proj a : (Fin q → ℝ) →L[ℝ] ℝ).comp t.toContinuousLinearMap
  change _ = iteratedFDeriv ℝ k.val (L ∘ f) x (fun i => Pi.basisFun ℝ (Fin n) (w i)) at h
  rw [L.iteratedFDeriv_comp_left (hf.contDiffAt (ho.mem_nhds hx)) (by simp)] at h
  simp only [Pi.basisFun_apply] at h
  change jetAt 2 (t ∘ f) x a (indexOfBasisWord k w) =
    L ((iteratedFDeriv ℝ k.val f x) (fun i => Pi.single (w i) 1)) at h
  exact h

private theorem derivativeMatrix_row_actual (t : F ≃L[ℝ] (Fin q → ℝ)) {f : (Fin n → ℝ) → F}
    {U : Set (Fin n → ℝ)} (ho : IsOpen U) (hf : ContDiffOn ℝ ∞ f U)
    {x : Fin n → ℝ} (hx : x ∈ U) (r : DerivativeRow n) :
    ∃ j, (derivativeMatrix (by decide) (jetAt 2 (t ∘ f) x)).row r =
      t (Globalization.derivativeColumn (fun i : Fin n => Pi.single i (1:ℝ)) f x j) := by
  cases r with
  | inl i =>
    refine ⟨.inl i, funext fun a => ?_⟩
    have h := jetWord t ho hf hx a (1 : Fin 3) ![i]
    simpa [derivativeMatrix, Matrix.row, rowIndex, rowExponent, indexOfBasisWord,
      List.ofFn_succ, iteratedFDeriv_one_apply, Globalization.derivativeColumn] using h
  | inr p =>
    induction p using Sym2.inductionOn with
    | _ i j =>
      refine ⟨.inr (i,j), funext fun a => ?_⟩
      have h := jetWord t ho hf hx a (2 : Fin 3) ![i,j]
      have he : (([i,j] : List (Fin n)) : Multiset (Fin n)).toFinsupp =
          Finsupp.single i 1 + Finsupp.single j 1 := by
        change (({i} : Multiset (Fin n)) + {j}).toFinsupp = _
        rw [map_add, Multiset.toFinsupp_singleton, Multiset.toFinsupp_singleton]
      have hw : (fun s : Fin 2 => Pi.single (![i,j] s) (1:ℝ)) =
          ![Pi.single i 1,Pi.single j 1] := by funext s; fin_cases s <;> rfl
      simpa [derivativeMatrix, Matrix.row, rowIndex, rowExponent, indexOfBasisWord,
        List.ofFn_succ, he, hw, Globalization.derivativeColumn] using h

theorem derivativeColumn_span_of_selectedDet (I : Fin q ↪ DerivativeRow n)
    (t : F ≃L[ℝ] (Fin q → ℝ)) {f : (Fin n → ℝ) → F} {U : Set (Fin n → ℝ)}
    (ho : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hdet : selectedDet I (t ∘ f) x ≠ 0) :
    Submodule.span ℝ (range (Globalization.derivativeColumn
      (fun i : Fin n => Pi.single i (1:ℝ)) f x)) = ⊤ := by
  let A := (derivativeMatrix (by decide) (jetAt 2 (t ∘ f) x)).submatrix I id
  have hspan : Submodule.span ℝ (range A.row) = ⊤ := by
    rw [← range_vecMulLinear, LinearMap.range_eq_top]
    exact Matrix.vecMul_surjective_iff_isUnit.mpr <|
      (Matrix.isUnit_iff_isUnit_det A).mpr (isUnit_iff_ne_zero.mpr hdet)
  let C := Globalization.derivativeColumn (fun i : Fin n => Pi.single i (1:ℝ)) f x
  have hsub : Submodule.span ℝ (range A.row) ≤
      (Submodule.span ℝ (range C)).comap t.symm.toLinearMap := by
    apply Submodule.span_le.mpr
    rintro _ ⟨i,rfl⟩
    obtain ⟨j,hj⟩ := derivativeMatrix_row_actual t ho hf hx (I i)
    apply Submodule.mem_comap.mpr
    change t.symm ((derivativeMatrix (by decide) (jetAt 2 (t ∘ f) x)).row (I i)) ∈
      Submodule.span ℝ (range C)
    rw [hj, t.symm_apply_apply]
    exact Submodule.subset_span ⟨j,rfl⟩
  apply top_unique
  intro v _
  have hv : t v ∈ Submodule.span ℝ (range A.row) := hspan ▸ Submodule.mem_top
  have hv' := Submodule.mem_comap.mp (hsub hv)
  change t.symm (t v) ∈ Submodule.span ℝ (range C) at hv'
  simpa only [t.symm_apply_apply] using hv'

/-- Transport the selected-row frame back to arbitrary real linear source coordinates. -/
theorem derivativeColumn_span_of_selectedDet_in_coordinates {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] (I : Fin q ↪ DerivativeRow n) (c : E ≃L[ℝ] (Fin n → ℝ))
    (t : F ≃L[ℝ] (Fin q → ℝ)) {f : E → F} {U : Set E}
    (ho : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) {x : E} (hx : x ∈ U)
    (hdet : selectedDet I (t ∘ f ∘ c.symm) (c x) ≠ 0) :
    Submodule.span ℝ (range (Globalization.derivativeColumn
      (fun i : Fin n => c.symm (Pi.single i (1:ℝ))) f x)) = ⊤ := by
  have h := derivativeColumn_span_of_selectedDet I t (ho.preimage c.symm.continuous)
    (hf.comp_continuousLinearMap c.symm.toContinuousLinearMap) (x := c x) (by simpa using hx) hdet
  have hcol : Globalization.derivativeColumn (fun i : Fin n => c.symm (Pi.single i (1:ℝ))) f x =
      Globalization.derivativeColumn (fun i : Fin n => Pi.single i (1:ℝ)) (f ∘ c.symm) (c x) := by
    funext v
    rcases v with i | ⟨i,j⟩
    · simp [Globalization.derivativeColumn, c.symm.comp_right_fderiv]
    · have h₂ := c.symm.iteratedFDerivWithin_comp_right f (s := univ) uniqueDiffOn_univ
        (x := c x) (mem_univ _) 2
      have h₂' := congrArg (fun M => M ![Pi.single i (1:ℝ), Pi.single j 1]) h₂
      have hw : (fun s : Fin 2 => c.symm (![Pi.single i (1:ℝ),Pi.single j 1] s)) =
          ![c.symm (Pi.single i 1), c.symm (Pi.single j 1)] := by funext s; fin_cases s <;> rfl
      simpa [Globalization.derivativeColumn, iteratedFDerivWithin_univ, hw] using h₂'.symm
  rwa [hcol]

/-- The ordinary-jet local motion criterion needs only the actual selected
determinant as its derivative spanning certificate. -/
theorem exists_local_motion_of_selectedDet_and_ordinary_jet_span {E H : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup H]
    [InnerProductSpace ℝ H] [FiniteDimensional ℝ H]
    (I : Fin q ↪ DerivativeRow n) (c : E ≃L[ℝ] (Fin n → ℝ))
    (t : H ≃L[ℝ] (Fin q → ℝ)) {D : ℕ} (hD : 3 ≤ D)
    {f g : E → H} {U : Set E} (ho : IsOpen U) (hf : ContDiffOn ℝ ∞ f U)
    (hg : ContDiffOn ℝ ∞ g U) {x : E} (hx : x ∈ U)
    (hdet : selectedDet I (t ∘ f ∘ c.symm) (c x) ≠ 0)
    (hjets : ∀ y ∈ U, ∀ j, jetAt D (t ∘ g ∘ c.symm) (c y) j ∈
      Submodule.span ℝ (insert (jetAt D (fun _ => fun _ : Fin 1 => (1:ℝ)) (c y) 0)
        (range (jetAt D (t ∘ f ∘ c.symm) (c y)))))
    (hmetric : ∀ y ∈ U, ∀ i j : Fin n,
      inner ℝ (fderiv ℝ g y (c.symm (Pi.single i 1))) (fderiv ℝ g y (c.symm (Pi.single j 1))) =
      inner ℝ (fderiv ℝ f y (c.symm (Pi.single i 1))) (fderiv ℝ f y (c.symm (Pi.single j 1)))) :
    ∃ Q : H ≃ₗᵢ[ℝ] H, ∃ b : H, g =ᶠ[𝓝 x] fun y => Q (f y) + b :=
  exists_local_motion_of_ordinary_jet_span _ c t hD ho hx hf hg
    (derivativeColumn_span_of_selectedDet_in_coordinates I c t ho hf hx hdet) hjets hmetric

/-- Chart-level local motion from the standard equality of pullback metrics, the
explicit selected determinant, and the actual component jet spans on the chart. -/
theorem exists_local_motion_of_selectedDet_and_ordinary_jet_span_chart {E H M : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup H]
    [InnerProductSpace ℝ H] [FiniteDimensional ℝ H] [TopologicalSpace M] [ChartedSpace E M]
    (I : Fin q ↪ DerivativeRow n) (c : E ≃L[ℝ] (Fin n → ℝ)) (t : H ≃L[ℝ] (Fin q → ℝ))
    {D : ℕ} (hD : 3 ≤ D) (f g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, H), H⟯)
    (hm : pullbackMetric g = pullbackMetric f) (e : OpenPartialHomeomorph M E)
    {x : M} (hx : x ∈ e.source) (he : ContMDiffOn 𝓘(ℝ,E) 𝓘(ℝ,E) ∞ e.symm e.target)
    {U : Set E} (ho : IsOpen U) (hxU : e x ∈ U) (hUt : U ⊆ e.target)
    (hdet : selectedDet I (t ∘ (f ∘ e.symm) ∘ c.symm) (c (e x)) ≠ 0)
    (hjets : ∀ y ∈ U, ∀ j, jetAt D (t ∘ (g ∘ e.symm) ∘ c.symm) (c y) j ∈
      Submodule.span ℝ (insert (jetAt D (fun _ => fun _ : Fin 1 => (1:ℝ)) (c y) 0)
        (range (jetAt D (t ∘ (f ∘ e.symm) ∘ c.symm) (c y))))) :
    ∃ Q : H ≃ₗᵢ[ℝ] H, ∃ b : H, (g : M → H) =ᶠ[𝓝 x] fun y => Q (f y) + b := by
  apply exists_local_motion_of_ordinary_jet_span_chart
    (fun i : Fin n => c.symm (Pi.single i (1:ℝ))) c t hD f g hm e hx he ho hxU hUt _ hjets
  exact derivativeColumn_span_of_selectedDet_in_coordinates I c t ho
    ((f.contMDiff.comp_contMDiffOn he).contDiffOn.mono hUt) hxU hdet

end GenericRigidity.Local
