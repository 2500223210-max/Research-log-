module

public import GenericRigidity.Local.MetricJetSymbol
public import GenericRigidity.Local.MetricPencil
public import GenericRigidity.Local.JetPivot
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-! First and second derivatives recovered from the Hessian-pencil constraint. -/

@[expose] public section

namespace GenericRigidity.Local.MetricSymbol

open GenericRigidity.Jets MvPolynomial

noncomputable section

variable {n q K m r : ℕ}

/-- A Hessian in the span of the reference component Hessians admits one
ambient coefficient matching both its ordinary first and second derivatives. -/
theorem exists_first_second_match_of_hessian_span
    (u v : OrdinaryJet n q (K+1)) (hK : 1 ≤ K) (b : Fin q)
    (I : Fin r → Fin q) (A : Fin r → Fin q → ℝ) (A₀ : Fin q → ℝ)
    (hA : ∀ k, tangentCovectorOfJet u (A k) = fun i => firstEntry u (I k) i)
    (hA₀ : tangentCovectorOfJet u A₀ = fun i => firstEntry v b i)
    (hspan : hessianEntriesOfJet u v hK b A₀ ∈
      Submodule.span ℝ (Set.range (fun k => hessianEntriesOfJet u u hK (I k) (A k)))) :
    ∃ B : Fin q → ℝ, tangentCovectorOfJet u B = (fun i => firstEntry v b i) ∧
      ∀ i j, ∑ a, B a * secondEntry u hK a i j = secondEntry v hK b i j := by
  classical
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hspan
  let B : Fin q → ℝ := fun a => A₀ a +
    ∑ k, c k * (Pi.single (M := fun _ => ℝ) (I k) 1 a - A k a)
  have hB (D : Fin q → ℝ) : ∑ a, B a * D a =
      (∑ a, A₀ a * D a) + ∑ k, c k * (D (I k) - ∑ a, A k a * D a) := by
    simp only [B, add_mul, Finset.sum_add_distrib, Finset.sum_mul]
    congr 1
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro k _
    simp only [mul_assoc, ← Finset.mul_sum, sub_mul, Finset.sum_sub_distrib]
    have hp : ∑ a, Pi.single (M := fun _ => ℝ) (I k) 1 a * D a = D (I k) := by
      simp [Pi.single_apply, ite_mul]
    simp only [hp]
  refine ⟨B, ?_, ?_⟩
  · funext i
    change ∑ a, B a * firstEntry u a i = _
    rw [hB]
    have h (k : Fin r) : ∑ a, A k a * firstEntry u a i = firstEntry u (I k) i :=
      congrFun (hA k) i
    simp only [h, sub_self, mul_zero, Finset.sum_const_zero, add_zero]
    exact congrFun hA₀ i
  · intro i j
    rw [hB]
    have h := congrFun hc (Sym2.mk i j)
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, hessianEntriesOfJet, Sym2.lift_mk] at h
    linarith

/-- The symbol and coefficient-rank conditions on an ordinary metric jet
recover both first and second derivatives of each compatible scalar component. -/
theorem exists_first_second_match_of_metricPencil_rank
    (P : MvPolynomial (MetricVariable n K) ℝ) (hP : aeval (metricJetFamily q K) P = 0)
    (u v : OrdinaryJet n q (K+1)) (hK : 1 ≤ K) (b : Fin q)
    (hm : metricJetEntries v = metricJetEntries u)
    (hspan : Function.Surjective (tangentCovectorOfJet u))
    (p : Sym2 (Fin n)) (hsym : symbolPolynomial P (metricJetEntries u) p ≠ 0)
    (rows : Fin m ≃ Fin r ⊕ Fin n) (columns : Fin (m+1) ≃ Sym2 (Fin n))
    (I : Fin r → Fin q) (A : Fin r → Fin q → ℝ)
    (hA : ∀ k, tangentCovectorOfJet u (A k) = fun i => firstEntry u (I k) i)
    (H : Fin r → SymmetricEntries n) (scale : Fin r → ℝ)
    (hH : ∀ k, H k = scale k • hessianEntriesOfJet u u hK (I k) (A k))
    (d : Fin (m+1) → ℝ) (hd : hessianPencilDeterminant (metricPencilRows rows columns H) d ≠ 0)
    (hrank : n+1 ≤ Module.finrank ℝ (hessianPencilCoefficientMatrix
      (metricPencilRows rows columns H)).mulVecLin.range) :
    ∃ B : Fin q → ℝ, tangentCovectorOfJet u B = (fun i => firstEntry v b i) ∧
      ∀ i j, ∑ a, B a * secondEntry u hK a i j = secondEntry v hK b i j := by
  let metric := metricJetEntries u
  let Z := metricPencilRows rows columns H
  let E := tensorCoords columns
  let hc : Fin r → Fin (m+1) → ℝ := fun k j => H k (columns j)
  let S := Submodule.span ℝ (Set.range hc)
  let L := linearization P metric
  have hcodim : Module.finrank ℝ S + (n+1) = m+1 := by
    have hpoint : ∃ ξ : Fin n → ℝ, eval ξ (hessianPencilDeterminant Z d) ≠ 0 := by
      by_contra! hzero
      exact hd (MvPolynomial.funext fun ξ => by simpa only [map_zero] using hzero ξ)
    obtain ⟨ξ, hξ⟩ := hpoint
    have hli := (hessianPencil_specialize Z d d ξ hξ).1
    let e : Fin r → Fin m := fun k => rows.symm (.inl k)
    have he : Function.Injective e := rows.symm.injective.comp Sum.inl_injective
    have hliH : LinearIndependent ℝ hc := by
      have heval : (fun k j => eval ξ (Z (e k) j)) = hc := by
        funext k j
        simp [Z, e, metricPencilRows, hc]
      rw [← heval]
      exact hli.comp e he
    have hdim := finrank_span_eq_card hliH
    rw [Fintype.card_fin] at hdim
    have hrows := Fintype.card_congr rows
    simp only [Fintype.card_fin, Fintype.card_sum] at hrows
    change Module.finrank ℝ (Submodule.span ℝ (Set.range hc)) + (n+1) = m+1
    omega
  have annihilatesH (ξ : Fin n → ℝ) (k : Fin r) : principalSymbol L ξ (H k) = 0 := by
    rw [hH k]
    have hh := principalSymbol_ordinaryJet_hessian_at_base P hP u u hK (I k) rfl hspan
      _ (hA k) ξ
    change symbolLinearMap L ξ (scale k • hessianEntriesOfJet u u hK (I k) (A k)) = 0
    rw [map_smul]
    change scale k • principalSymbol L ξ (hessianEntriesOfJet u u hK (I k) (A k)) = 0
    rw [hh, smul_zero]
  have annihilatesTangent (ξ η : Fin n → ℝ) : principalSymbol L ξ (symProduct ξ η) = 0 :=
    principalSymbol_ordinaryJet_tangent P hP u hspan ξ η
  have hker (ξ : Fin n → ℝ) :
      S ≤ ((symbolLinearMap L ξ).comp E.toLinearMap).ker := by
    rw [Submodule.span_le]
    rintro _ ⟨k, rfl⟩
    apply LinearMap.mem_ker.mpr
    change principalSymbol L ξ (fun p => H k (columns (columns.symm p))) = 0
    simpa only [Equiv.apply_symm_apply] using annihilatesH ξ k
  have hS (x : Fin (m+1) → ℝ) (hx : x ∈ S) : hessianPencilDeterminant Z x = 0 := by
    have hEx : (fun j => E x (columns j)) = x := by
      funext j
      change x (columns.symm (columns j)) = x j
      rw [Equiv.symm_apply_apply]
    rw [← hEx]
    apply metricPencilDeterminant_of_metric_symbol P metric p hsym rows columns H _ d hd
      annihilatesH annihilatesTangent
    intro ξ
    exact LinearMap.mem_ker.mp (hker ξ hx)
  obtain ⟨weights, hA₀, hB⟩ := exists_ordinaryJet_hessian_symbol P hP u v hK b hm hspan
  let A₀ := tangentFrameOfJet u weights
  let B := hessianEntriesOfJet u v hK b A₀
  let x : Fin (m+1) → ℝ := fun j => B (columns j)
  have hx : hessianPencilDeterminant Z x = 0 :=
    metricPencilDeterminant_of_metric_symbol P metric p hsym rows columns H B d hd
      annihilatesH annihilatesTangent hB
  have hxS : x ∈ S :=
    (hessianPencil_common_span_eq_of_rank Z x d S (n+1) hS hcodim hrank hd hsym).mp
      ((hessianPencil_common_span_iff Z x d hd hsym).mp hx)
  have hBspan : B ∈ Submodule.span ℝ (Set.range H) := by
    obtain ⟨c, hcx⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hxS
    refine (Submodule.mem_span_range_iff_exists_fun ℝ).mpr ⟨c, ?_⟩
    funext j
    simpa only [Finset.sum_apply, Pi.smul_apply, hc, x, Equiv.apply_symm_apply] using
      congrFun hcx (columns.symm j)
  apply exists_first_second_match_of_hessian_span u v hK b I A A₀ hA hA₀
  have hle : Submodule.span ℝ (Set.range H) ≤
      Submodule.span ℝ (Set.range (fun k => hessianEntriesOfJet u u hK (I k) (A k))) := by
    rw [Submodule.span_le]
    rintro _ ⟨k, rfl⟩
    rw [hH]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨k, rfl⟩)
  exact hle hBspan

/-- The pivot-numerator pencil recovers ordinary first and second derivatives using
only the pivot minor, a witness determinant, and the coefficient-rank bound. -/
theorem exists_first_second_match_of_pivotPencil_rank
    (P : MvPolynomial (MetricVariable n K) ℝ) (hP : aeval (metricJetFamily q K) P = 0)
    (u v : OrdinaryJet n q (K+1)) (hK : 1 ≤ K) (b : Fin q)
    (hm : metricJetEntries v = metricJetEntries u)
    (pivot : Fin n → Fin q) (hpivot : (firstPivotMatrix u pivot).det ≠ 0)
    (p : Sym2 (Fin n)) (hsym : symbolPolynomial P (metricJetEntries u) p ≠ 0)
    (rows : Fin m ≃ Fin r ⊕ Fin n) (columns : Fin (m+1) ≃ Sym2 (Fin n))
    (I : Fin r → Fin q) (d : Fin (m+1) → ℝ)
    (hd : hessianPencilDeterminant (metricPencilRows rows columns
      (fun k => pivotHessianNumerator u u hK pivot (I k))) d ≠ 0)
    (hrank : n+1 ≤ Module.finrank ℝ (hessianPencilCoefficientMatrix
      (metricPencilRows rows columns (fun k => pivotHessianNumerator u u hK pivot (I k)))).mulVecLin.range) :
    ∃ B : Fin q → ℝ, tangentCovectorOfJet u B = (fun i => firstEntry v b i) ∧
      ∀ i j, ∑ a, B a * secondEntry u hK a i j = secondEntry v hK b i j := by
  apply exists_first_second_match_of_metricPencil_rank P hP u v hK b hm
    (tangentCovectorOfJet_surjective_of_pivot u pivot hpivot) p hsym rows columns I
    (fun k => pivotCorrection u pivot (fun i => firstEntry u (I k) i))
    (fun k => tangentCovectorOfJet_pivotCorrection u pivot hpivot _)
    (fun k => pivotHessianNumerator u u hK pivot (I k))
    (fun _ => (firstPivotMatrix u pivot).det)
    (fun k => pivotHessianNumerator_eq_det_smul u u hK pivot hpivot (I k))
    d hd hrank

end
end GenericRigidity.Local.MetricSymbol
