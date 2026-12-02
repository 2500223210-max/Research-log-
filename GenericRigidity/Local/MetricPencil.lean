module

public import GenericRigidity.Local.HessianPencil
public import GenericRigidity.Local.MetricSymbol
public import Mathlib.LinearAlgebra.Dimension.Constructions

/-! Recovering the common pencil intersection on the nonzero locus of the metric symbol. -/

@[expose] public section

namespace GenericRigidity.Local.MetricSymbol

open GenericRigidity.Jets MvPolynomial

noncomputable section

variable {n K m : ℕ}

/-- Polynomial entries of the pencil directions ξ ⊙ η. -/
def covectorProductPolynomial (η : Fin n → ℝ) : Sym2 (Fin n) → SourcePolynomial n :=
  Sym2.lift ⟨fun i j => C (1 / 2) * (X i * C (η j) + X j * C (η i)),
    fun i j => by dsimp only; rw [add_comm]⟩

theorem eval_covectorProductPolynomial (ξ η : Fin n → ℝ) (p : Sym2 (Fin n)) :
    eval ξ (covectorProductPolynomial η p) = symProduct ξ η p := by
  refine Sym2.inductionOn p fun i j => ?_
  simp only [covectorProductPolynomial, symProduct, Sym2.lift_mk, map_mul, eval_C,
    map_add, eval_X]
  ring

/-- A nonzero top coefficient is enough to use the symbol's nonvanishing chart. -/
theorem symbolPolynomial_ne_zero_of_pderiv
    (P : MvPolynomial (MetricVariable n K) ℝ) (metric : MetricJetEntries n K)
    (z : MetricVariable n K) (hz : order z.2.val = K)
    (h : eval metric (pderiv z P) ≠ 0) :
    symbolPolynomial P metric z.1 ≠ 0 := by
  intro hzero
  apply h
  rw [← coeff_symbolPolynomial P metric z.1 z.2 hz, hzero]
  exact map_zero (MvPolynomial.coeffAddMonoidHom (R := ℝ) z.2.val)

/-- For a fixed covector the principal symbol is linear in the tested form. -/
def symbolLinearMap (L : MetricJetEntries n K →ₗ[ℝ] ℝ) (ξ : Fin n → ℝ) :
    SymmetricEntries n →ₗ[ℝ] ℝ where
  toFun := principalSymbol L ξ
  map_add' h j := by
    have hsum : symbolJet (K := K) ξ (h+j) = symbolJet ξ h + symbolJet ξ j := by
      funext z
      simp only [symbolJet, Pi.add_apply]
      split <;> simp [mul_add]
    change L (symbolJet ξ (h+j)) = L (symbolJet ξ h) + L (symbolJet ξ j)
    rw [hsum, map_add]
  map_smul' r h := by
    have hs : symbolJet (K := K) ξ (r • h) = r • symbolJet ξ h := by
      funext z
      simp only [symbolJet, Pi.smul_apply, smul_eq_mul]
      split <;> ring
    change L (symbolJet ξ (r • h)) = (RingHom.id ℝ) r • L (symbolJet ξ h)
    rw [hs, map_smul, RingHom.id_apply]

private theorem mem_span_of_in_kernel
    (L : (Fin (m+1) → ℝ) →ₗ[ℝ] ℝ) (a : Fin m → Fin (m+1) → ℝ)
    (b d : Fin (m+1) → ℝ) (hL : L d ≠ 0) (ha : LinearIndependent ℝ a)
    (hrows : ∀ i, L (a i) = 0) (hb : L b = 0) :
    b ∈ Submodule.span ℝ (Set.range a) := by
  have hle : Submodule.span ℝ (Set.range a) ≤ L.ker := by
    rw [Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    exact LinearMap.mem_ker.mpr (hrows i)
  have honto : L.range = ⊤ := by
    rw [LinearMap.range_eq_top]
    intro y
    refine ⟨(y / L d) • d, ?_⟩
    rw [map_smul, smul_eq_mul, div_mul_cancel₀ _ hL]
  have hdim := L.finrank_range_add_finrank_ker
  rw [honto, finrank_top, Module.finrank_self, Module.finrank_fintype_fun_eq_card,
    Fintype.card_fin] at hdim
  have hspan := finrank_span_eq_card ha
  rw [Fintype.card_fin] at hspan
  have heq : Submodule.span ℝ (Set.range a) = L.ker :=
    Submodule.eq_of_le_of_finrank_le hle (by omega)
  rw [heq, LinearMap.mem_ker]
  exact hb

/-- If the symbol annihilates the pencil rows and a tested form, all determinant
coefficients of the tested form vanish. The proof restricts the covector to the
intersection of the symbol and pencil-witness basic-open sets. -/
theorem hessianPencilDeterminant_of_principalSymbol_zero
    (P : MvPolynomial (MetricVariable n K) ℝ) (metric : MetricJetEntries n K)
    (p : Sym2 (Fin n)) (hsym : symbolPolynomial P metric p ≠ 0)
    (coords : (Fin (m+1) → ℝ) ≃ₗ[ℝ] SymmetricEntries n)
    (a : Fin m → Fin (m+1) → SourcePolynomial n) (b d : Fin (m+1) → ℝ)
    (hd : hessianPencilDeterminant a d ≠ 0)
    (hrows : ∀ ξ i, principalSymbol (linearization P metric) ξ
      (coords (fun j => eval ξ (a i j))) = 0)
    (hb : ∀ ξ, principalSymbol (linearization P metric) ξ (coords b) = 0) :
    hessianPencilDeterminant a b = 0 := by
  classical
  refine (hessianPencil_common_span_iff a b d hd hsym).mpr ?_
  intro ξ hξ hdξ
  let L := (symbolLinearMap (linearization P metric) ξ).comp coords.toLinearMap
  have hnon : L (coords.symm (Pi.single p 1)) ≠ 0 := by
    have hcalc : L (coords.symm (Pi.single p 1)) =
        principalSymbol (linearization P metric) ξ (Pi.single p 1) := by
      simp [L, symbolLinearMap]
    rwa [hcalc, ← eval_symbolPolynomial]
  have hli := (hessianPencil_specialize a b d ξ hdξ).1
  exact mem_span_of_in_kernel L _ b _ hnon hli (hrows ξ) (hb ξ)

/-- Reindex the independent entries of a symmetric tensor in pencil column order. -/
def tensorCoords (columns : Fin (m+1) ≃ Sym2 (Fin n)) :
    (Fin (m+1) → ℝ) ≃ₗ[ℝ] SymmetricEntries n where
  toFun v p := v (columns.symm p)
  invFun h j := h (columns j)
  left_inv v := by funext j; simp
  right_inv h := by funext p; simp
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- The constant Hessian rows and the rows for ξ ⊙ eⁱ, in any fixed row and column order. -/
def metricPencilRows {r : ℕ} (rows : Fin m ≃ Fin r ⊕ Fin n)
    (columns : Fin (m+1) ≃ Sym2 (Fin n)) (H : Fin r → SymmetricEntries n) :
    Fin m → Fin (m+1) → SourcePolynomial n :=
  fun i j => Sum.elim (fun k => C (H k (columns j)))
    (fun k => covectorProductPolynomial (Pi.single k 1) (columns j)) (rows i)

/-- The tangent and Hessian symbol equations imply the formal pencil determinant
constraint on a candidate Hessian. The nonvanishing symbol polynomial selects
the smaller open set on which the specialized spans are tested. -/
theorem metricPencilDeterminant_of_metric_symbol {r : ℕ}
    (P : MvPolynomial (MetricVariable n K) ℝ) (metric : MetricJetEntries n K)
    (p : Sym2 (Fin n)) (hsym : symbolPolynomial P metric p ≠ 0)
    (rows : Fin m ≃ Fin r ⊕ Fin n) (columns : Fin (m+1) ≃ Sym2 (Fin n))
    (H : Fin r → SymmetricEntries n) (B : SymmetricEntries n) (d : Fin (m+1) → ℝ)
    (hd : hessianPencilDeterminant (metricPencilRows rows columns H) d ≠ 0)
    (hH : ∀ ξ i, principalSymbol (linearization P metric) ξ (H i) = 0)
    (htan : ∀ ξ η, principalSymbol (linearization P metric) ξ (symProduct ξ η) = 0)
    (hB : ∀ ξ, principalSymbol (linearization P metric) ξ B = 0) :
    hessianPencilDeterminant (metricPencilRows rows columns H) (fun j => B (columns j)) = 0 := by
  refine hessianPencilDeterminant_of_principalSymbol_zero P metric p hsym
    (tensorCoords columns) _ _ d hd ?_ ?_
  · intro ξ i
    change principalSymbol (linearization P metric) ξ (fun p => eval ξ
      (metricPencilRows rows columns H i (columns.symm p))) = 0
    cases hi : rows i with
    | inl k => simpa [metricPencilRows, hi] using hH ξ k
    | inr k => simpa [metricPencilRows, hi, eval_covectorProductPolynomial]
        using htan ξ (Pi.single k 1)
  · intro ξ
    change principalSymbol (linearization P metric) ξ (fun p => B (columns (columns.symm p))) = 0
    simpa only [Equiv.apply_symm_apply] using hB ξ

end
end GenericRigidity.Local.MetricSymbol
