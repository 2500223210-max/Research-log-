module

public import GenericRigidity.Local.JetPivot
public import GenericRigidity.Local.MetricPencil

/-! Polynomial dependence of the pivot Hessian pencil on the ordinary map jet. -/

@[expose] public section

namespace GenericRigidity.Local.MetricSymbol

open GenericRigidity.Jets MvPolynomial
open scoped Matrix

noncomputable section

variable {n q K m r : ℕ}

abbrev ParameterRing (n q K : ℕ) := MvPolynomial (JetVariable n q (K+1)) ℝ

/-- Formal variable for a first derivative in an ordinary map jet. -/
def firstEntryPolynomial (a : Fin q) (i : Fin n) : ParameterRing n q K :=
  X (a, ⟨Finsupp.single i 1, by
    change Finsupp.degree (Finsupp.single i 1) ≤ K+1
    rw [Finsupp.degree_single]
    omega⟩)

/-- Formal variable for a symmetric second derivative in an ordinary map jet. -/
def secondEntryPolynomial (hK : 1 ≤ K) (a : Fin q) (i j : Fin n) :
    ParameterRing n q K :=
  X (a, ⟨Finsupp.single i 1 + Finsupp.single j 1, by
    change Finsupp.degree (Finsupp.single i 1 + Finsupp.single j 1) ≤ K+1
    rw [map_add, Finsupp.degree_single, Finsupp.degree_single]
    omega⟩)

@[simp] theorem eval_firstEntryPolynomial (u : OrdinaryJet n q (K+1))
    (a : Fin q) (i : Fin n) :
    eval (Function.uncurry u) (firstEntryPolynomial a i) = firstEntry u a i := by
  simp [firstEntryPolynomial, firstEntry]

@[simp] theorem eval_secondEntryPolynomial (u : OrdinaryJet n q (K+1))
    (hK : 1 ≤ K) (a : Fin q) (i j : Fin n) :
    eval (Function.uncurry u) (secondEntryPolynomial hK a i j) = secondEntry u hK a i j := by
  simp [secondEntryPolynomial, secondEntry]

theorem secondEntryPolynomial_symm (hK : 1 ≤ K) (a : Fin q) (i j : Fin n) :
    secondEntryPolynomial hK a i j = secondEntryPolynomial hK a j i := by
  unfold secondEntryPolynomial
  congr 2
  exact Subtype.ext (add_comm _ _)

/-- The pivot matrix with independent derivative variables as entries. -/
def firstPivotMatrixPolynomial (pivot : Fin n → Fin q) :
    Matrix (Fin n) (Fin n) (ParameterRing n q K) :=
  fun i j => firstEntryPolynomial (pivot j) i

theorem eval_firstPivotMatrixPolynomial (u : OrdinaryJet n q (K+1))
    (pivot : Fin n → Fin q) :
    (eval (Function.uncurry u)).mapMatrix (firstPivotMatrixPolynomial pivot) =
      firstPivotMatrix u pivot := by
  ext i j
  simp [RingHom.mapMatrix_apply, firstPivotMatrixPolynomial, firstPivotMatrix]

@[simp] theorem eval_firstPivotMatrixPolynomial_det (u : OrdinaryJet n q (K+1))
    (pivot : Fin n → Fin q) :
    eval (Function.uncurry u) (firstPivotMatrixPolynomial pivot).det =
      (firstPivotMatrix u pivot).det := by
  rw [RingHom.map_det, eval_firstPivotMatrixPolynomial]

/-- Polynomial coefficient vector before division by the pivot determinant. -/
def pivotCorrectionNumeratorPolynomial (pivot : Fin n → Fin q) (b : Fin q)
    (a : Fin q) : ParameterRing n q K :=
  ∑ j, if pivot j = a then
    ((firstPivotMatrixPolynomial pivot).adjugate *ᵥ (fun i => firstEntryPolynomial b i)) j else 0

theorem eval_pivotCorrectionNumeratorPolynomial (u : OrdinaryJet n q (K+1))
    (pivot : Fin n → Fin q) (b a : Fin q) :
    eval (Function.uncurry u) (pivotCorrectionNumeratorPolynomial pivot b a) =
      pivotCorrectionNumerator u pivot (fun i => firstEntry u b i) a := by
  simp only [pivotCorrectionNumeratorPolynomial, map_sum, pivotCorrectionNumerator, includePivot]
  apply Finset.sum_congr rfl
  intro j _
  split
  · let ev := eval (Function.uncurry u)
    let M := (firstPivotMatrixPolynomial (K := K) pivot).adjugate
    let x := fun i : Fin n => firstEntryPolynomial (K := K) b i
    calc
      _ = (ev.mapMatrix M *ᵥ (ev ∘ x)) j := RingHom.map_mulVec ev M x j
      _ = _ := by
        dsimp only [M, x, Function.comp_def]
        rw [RingHom.map_adjugate, eval_firstPivotMatrixPolynomial]
        simp only [ev, eval_firstEntryPolynomial]
  · rw [map_zero]

/-- Polynomial corrected Hessian of a reference component with pivot denominator
cleared. It remains defined on the entire ordinary input jet space. -/
def pivotHessianNumeratorPolynomial (hK : 1 ≤ K) (pivot : Fin n → Fin q) (b : Fin q) :
    Sym2 (Fin n) → ParameterRing n q K :=
  Sym2.lift ⟨fun i j => (firstPivotMatrixPolynomial pivot).det * secondEntryPolynomial hK b i j -
    ∑ a, pivotCorrectionNumeratorPolynomial pivot b a * secondEntryPolynomial hK a i j,
    fun i j => by dsimp only; simp only [secondEntryPolynomial_symm _ _ j i]⟩

theorem eval_pivotHessianNumeratorPolynomial (u : OrdinaryJet n q (K+1))
    (hK : 1 ≤ K) (pivot : Fin n → Fin q) (b : Fin q) (p : Sym2 (Fin n)) :
    eval (Function.uncurry u) (pivotHessianNumeratorPolynomial hK pivot b p) =
      pivotHessianNumerator u u hK pivot b p := by
  refine Sym2.inductionOn p (fun i j => ?_)
  simp only [pivotHessianNumeratorPolynomial, pivotHessianNumerator, Sym2.lift_mk, map_sub,
    map_mul, map_sum, eval_firstPivotMatrixPolynomial_det, eval_secondEntryPolynomial,
    eval_pivotCorrectionNumeratorPolynomial]

/-- The full Hessian pencil with polynomial jet parameters as coefficients
and covector coordinates as its outer polynomial variables. -/
def pivotMetricPencilPolynomial (hK : 1 ≤ K) (pivot : Fin n → Fin q)
    (selected : Fin r → Fin q) (rows : Fin m ≃ Fin r ⊕ Fin n)
    (columns : Fin (m+1) ≃ Sym2 (Fin n)) :
    Fin m → Fin (m+1) → MvPolynomial (Fin n) (ParameterRing n q K) :=
  fun i j => Sum.elim
    (fun k => C (pivotHessianNumeratorPolynomial hK pivot (selected k) (columns j)))
    (fun k => MvPolynomial.map C (covectorProductPolynomial (Pi.single k 1) (columns j)))
    (rows i)

theorem map_pivotMetricPencilPolynomial (u : OrdinaryJet n q (K+1))
    (hK : 1 ≤ K) (pivot : Fin n → Fin q) (selected : Fin r → Fin q)
    (rows : Fin m ≃ Fin r ⊕ Fin n) (columns : Fin (m+1) ≃ Sym2 (Fin n)) :
    (fun i j => MvPolynomial.map (eval (Function.uncurry u))
      (pivotMetricPencilPolynomial hK pivot selected rows columns i j)) =
      metricPencilRows rows columns (fun k => pivotHessianNumerator u u hK pivot (selected k)) := by
  classical
  have hC : (eval (Function.uncurry u)).comp C = RingHom.id ℝ := by
    ext t
    simp
  funext i j
  cases hi : rows i with
  | inl k =>
    simp only [pivotMetricPencilPolynomial, hi, Sum.elim_inl, map_C,
      eval_pivotHessianNumeratorPolynomial, metricPencilRows]
  | inr k =>
    simp only [pivotMetricPencilPolynomial, hi, Sum.elim_inr,
      metricPencilRows, MvPolynomial.map_map, hC, MvPolynomial.map_id]

theorem hessianPencilAt_pivotMetricPencilPolynomial (u : OrdinaryJet n q (K+1))
    (hK : 1 ≤ K) (pivot : Fin n → Fin q) (selected : Fin r → Fin q)
    (rows : Fin m ≃ Fin r ⊕ Fin n) (columns : Fin (m+1) ≃ Sym2 (Fin n)) :
    hessianPencilAt (pivotMetricPencilPolynomial hK pivot selected rows columns)
      (Function.uncurry u) =
      metricPencilRows rows columns (fun k => pivotHessianNumerator u u hK pivot (selected k)) := by
  exact map_pivotMetricPencilPolynomial u hK pivot selected rows columns

private theorem finrank_pencil_specialization
    (A : Fin m → Fin (m+1) → MvPolynomial (Fin n) (ParameterRing n q K))
    (y : JetVariable n q (K+1) → ℝ) :
    Module.finrank ℝ (hessianPencilCoefficientMatrix (hessianPencilAt A y)).mulVecLin.range =
      Module.finrank ℝ (hessianPencilCoefficientMatrixAt A y).mulVecLin.range := by
  let U := (hessianPencilCoefficientMatrix (hessianPencilAt A y)).mulVecLin
  let V := (hessianPencilCoefficientMatrixAt A y).mulVecLin
  have hk : U.ker = V.ker := by
    ext b
    rw [LinearMap.mem_ker, LinearMap.mem_ker]
    exact (hessianPencilCoefficientMatrix_mulVec_eq_zero_iff (hessianPencilAt A y) b).trans
      (hessianPencilCoefficientMatrixAt_mulVec_eq_zero_iff A y b).symm
  have hu := U.finrank_range_add_finrank_ker
  have hv := V.finrank_range_add_finrank_ker
  rw [hk] at hu
  change Module.finrank ℝ U.range = Module.finrank ℝ V.range
  omega

/-- A model with the expected coefficient kernel and one nonzero determinant
produces a nonzero jet polynomial certifying all pivot pencil recovery conditions. -/
theorem exists_pivotMetricPencilChart_of_model
    (u₀ : OrdinaryJet n q (K+1)) (hK : 1 ≤ K)
    (pivot : Fin n → Fin q) (selected : Fin r → Fin q)
    (rows : Fin m ≃ Fin r ⊕ Fin n) (columns : Fin (m+1) ≃ Sym2 (Fin n))
    (hpivot : (firstPivotMatrix u₀ pivot).det ≠ 0)
    (H₀ : Submodule ℝ (Fin (m+1) → ℝ))
    (hmodel : ∀ b, hessianPencilDeterminant (metricPencilRows rows columns
      (fun k => pivotHessianNumerator u₀ u₀ hK pivot (selected k))) b = 0 ↔ b ∈ H₀)
    (hcodim : Module.finrank ℝ H₀ + (n+1) = m+1)
    (d : Fin (m+1) → ℝ) (ξ₀ : Fin n → ℝ)
    (hd : eval ξ₀ (hessianPencilDeterminant (metricPencilRows rows columns
      (fun k => pivotHessianNumerator u₀ u₀ hK pivot (selected k))) d) ≠ 0) :
    ∃ R : ParameterRing n q K, eval (Function.uncurry u₀) R ≠ 0 ∧
      ∀ u : OrdinaryJet n q (K+1), eval (Function.uncurry u) R ≠ 0 →
        let A := metricPencilRows rows columns (fun k => pivotHessianNumerator u u hK pivot (selected k))
        (firstPivotMatrix u pivot).det ≠ 0 ∧ hessianPencilDeterminant A d ≠ 0 ∧
          n+1 ≤ Module.finrank ℝ (hessianPencilCoefficientMatrix A).mulVecLin.range := by
  let A := pivotMetricPencilPolynomial hK pivot selected rows columns
  let y₀ := Function.uncurry u₀
  let M₀ := (hessianPencilCoefficientMatrixAt A y₀).mulVecLin
  have hs (u : OrdinaryJet n q (K+1)) : hessianPencilAt A (Function.uncurry u) =
      metricPencilRows rows columns (fun k => pivotHessianNumerator u u hK pivot (selected k)) :=
    hessianPencilAt_pivotMetricPencilPolynomial u hK pivot selected rows columns
  have hk : M₀.ker = H₀ := by
    ext b
    rw [LinearMap.mem_ker]
    change (hessianPencilCoefficientMatrixAt A y₀) *ᵥ b = 0 ↔ _
    rw [hessianPencilCoefficientMatrixAt_mulVec_eq_zero_iff, hs u₀]
    exact hmodel b
  have hdim := M₀.finrank_range_add_finrank_ker
  rw [hk, Module.finrank_fintype_fun_eq_card, Fintype.card_fin] at hdim
  have hr : (hessianPencilCoefficientMatrixAt A y₀).rank = n+1 := by
    change Module.finrank ℝ M₀.range = n+1
    omega
  obtain ⟨minorRows, minorCols, hminor⟩ :=
    exists_hessianPencilCoefficientMinor_of_rank A y₀ hr
  let minor := hessianPencilCoefficientMinor A minorRows minorCols
  let witness := hessianPencilWitness A d ξ₀
  refine ⟨(firstPivotMatrixPolynomial pivot).det * (minor * witness), ?_, ?_⟩
  · rw [map_mul, map_mul, eval_firstPivotMatrixPolynomial_det, mul_ne_zero_iff, mul_ne_zero_iff]
    refine ⟨hpivot, hminor, ?_⟩
    change eval y₀ (hessianPencilWitness A d ξ₀) ≠ 0
    rwa [eval_hessianPencilWitness, hs u₀]
  · intro u hu
    rw [map_mul, map_mul, eval_firstPivotMatrixPolynomial_det, mul_ne_zero_iff, mul_ne_zero_iff]
      at hu
    refine ⟨hu.1, ?_, ?_⟩
    · have hw := hu.2.2
      change eval (Function.uncurry u) (hessianPencilWitness A d ξ₀) ≠ 0 at hw
      rw [eval_hessianPencilWitness, hs u] at hw
      intro hd₀
      exact hw (by rw [hd₀, map_zero])
    · have hrank := hessianPencilCoefficientMatrixAt_rank_of_eval_minor_ne_zero A
        minorRows minorCols (Function.uncurry u) hu.2.1
      change n+1 ≤ Module.finrank ℝ
        (hessianPencilCoefficientMatrixAt A (Function.uncurry u)).mulVecLin.range at hrank
      rwa [← hs u, finrank_pencil_specialization]

end
end GenericRigidity.Local.MetricSymbol
