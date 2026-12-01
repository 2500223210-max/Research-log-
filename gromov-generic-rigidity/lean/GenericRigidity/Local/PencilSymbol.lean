module

public import GenericRigidity.Local.PencilPolynomial
public import GenericRigidity.Jets.SymbolPolynomial
public import GenericRigidity.Jets.NormalHessian

@[expose] public section
noncomputable section

namespace GenericRigidity.Local

open MvPolynomial GenericRigidity.Jets
open scoped Matrix ContDiff

variable {n q r K : ℕ}

/-- A nonzero linear functional annihilating every column of a square matrix
forces its determinant to vanish. -/
theorem det_eq_zero_of_annihilator {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι ℝ) (L : (ι → ℝ) →ₗ[ℝ] ℝ) (hL : L ≠ 0)
    (hcols : ∀ j, L (A.col j) = 0) : A.det = 0 := by
  by_contra hdet
  have hsurj : Function.Surjective A.mulVec := Matrix.mulVec_surjective_iff_isUnit.mpr
    ((Matrix.isUnit_iff_isUnit_det A).mpr (isUnit_iff_ne_zero.mpr hdet))
  apply hL
  apply LinearMap.ext
  intro v
  obtain ⟨w,rfl⟩ := hsurj v
  have he : A *ᵥ w = ∑ j, w j • A.col j := by
    funext i
    simp [Matrix.mulVec, dotProduct, Matrix.col, Finset.sum_apply, mul_comm]
  rw [he, map_sum]
  simp [hcols]

def reindexFormFunctional (e : PencilIndex r n ≃ Sym2 (Fin n))
    (L : (Sym2 (Fin n) → ℝ) →ₗ[ℝ] ℝ) : (PencilIndex r n → ℝ) →ₗ[ℝ] ℝ :=
  L.comp (show (PencilIndex r n → ℝ) →ₗ[ℝ] (Sym2 (Fin n) → ℝ) from
    { toFun := fun b j => b (e.symm j)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl })

theorem reindexFormFunctional_ne_zero (e : PencilIndex r n ≃ Sym2 (Fin n))
    (L : (Sym2 (Fin n) → ℝ) →ₗ[ℝ] ℝ) (hL : L ≠ 0) :
    reindexFormFunctional e L ≠ 0 := by
  intro hz
  apply hL
  apply LinearMap.ext
  intro b
  have h := congrArg (fun T : (PencilIndex r n → ℝ) →ₗ[ℝ] ℝ => T (fun i => b (e i))) hz
  simpa [reindexFormFunctional] using h

theorem eval_formPencilLinear_eq_zero_of_annihilator
    (e : PencilIndex r n ≃ Sym2 (Fin n)) (B : Fin r → Sym2 (Fin n) → ℝ)
    (b : Sym2 (Fin n) → ℝ) (ξ : Fin n → ℝ)
    (L : (Sym2 (Fin n) → ℝ) →ₗ[ℝ] ℝ) (hL : L ≠ 0)
    (hB : ∀ a, L (B a) = 0)
    (hξ : ∀ i, L (fun c => eval ξ (symmetricPencilColumn i c)) = 0)
    (hb : L b = 0) : eval ξ (formPencilLinear e B b) = 0 := by
  change eval ξ (pencilLinear _ _ _) = 0
  rw [eval_pencilLinear]
  apply det_eq_zero_of_annihilator _ (reindexFormFunctional e L)
    (reindexFormFunctional_ne_zero e L hL)
  intro j
  rcases j with a | (i | u)
  · change L (fun j => B a (e (e.symm j))) = 0
    simpa only [e.apply_symm_apply] using hB a
  · change L (fun j => eval ξ (symmetricPencilColumn i (e (e.symm j)))) = 0
    simpa only [e.apply_symm_apply] using hξ i
  · change L (fun j => b (e (e.symm j))) = 0
    simpa only [e.apply_symm_apply] using hb

/-- The actual principal symbol, packaged as a linear functional in its form. -/
def metricSymbolLinear (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (ξ : Fin n → ℝ) :
    (Sym2 (Fin n) → ℝ) →ₗ[ℝ] ℝ :=
  (aeval ξ).toLinearMap.comp (metricSymbolPolynomial P m)

theorem metricSymbolLinear_apply (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (ξ : Fin n → ℝ) (b : Sym2 (Fin n) → ℝ) :
    metricSymbolLinear P m ξ b = metricPrincipalSymbol P m ξ b :=
  eval_metricSymbolPolynomial P m b ξ

theorem symmetricPencilColumn_eq_symCovectors (ξ : Fin n → ℝ) (i : Fin n) :
    (fun c => eval ξ (symmetricPencilColumn i c)) = symCovectors ξ (Pi.single i 1) := by
  classical
  funext c
  induction c using Sym2.inductionOn with
  | _ j k =>
    rw [eval_symmetricPencilColumn]
    by_cases hj : j = i <;> by_cases hk : k = i <;>
      simp_all [symCovectors, Pi.single_apply, eq_comm]

/-- An actual nonzero common symbol forces the whole determinant polynomial
to vanish. No independence of its first columns is assumed here. -/
theorem formPencilLinear_eq_zero_of_metricSymbol
    (e : PencilIndex r n ≃ Sym2 (Fin n)) (B : Fin r → Sym2 (Fin n) → ℝ)
    (b : Sym2 (Fin n) → ℝ) (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (c : Sym2 (Fin n)) (α : JetIndex n K)
    (hα : order α.val = K) (hc : eval m (pderiv (c,α) P) ≠ 0)
    (hB : ∀ ξ a, metricPrincipalSymbol P m ξ (B a) = 0)
    (hξ : ∀ ξ η, metricPrincipalSymbol P m ξ (symCovectors ξ η) = 0)
    (hb : ∀ ξ, metricPrincipalSymbol P m ξ b = 0) :
    formPencilLinear e B b = 0 := by
  let S := metricSymbolComponent P m c
  have hS : S ≠ 0 := metricSymbolComponent_ne_zero P m c α hα hc
  have hzero (ξ : Fin n → ℝ) (hs : eval ξ S ≠ 0) :
      eval ξ (formPencilLinear e B b) = 0 := by
    let L := metricSymbolLinear P m ξ
    have hL : L ≠ 0 := by
      intro hz
      apply hs
      have h := congrArg (fun T : (Sym2 (Fin n) → ℝ) →ₗ[ℝ] ℝ => T (Pi.single c 1)) hz
      change metricSymbolLinear P m ξ (Pi.single c 1) = 0 at h
      rw [metricSymbolLinear_apply, ← eval_metricSymbolPolynomial,
        metricSymbolPolynomial_single] at h
      exact h
    apply eval_formPencilLinear_eq_zero_of_annihilator e B b ξ L hL
    · intro a
      simpa only [L, metricSymbolLinear_apply] using hB ξ a
    · intro i
      rw [symmetricPencilColumn_eq_symCovectors]
      simpa only [L, metricSymbolLinear_apply] using hξ ξ (Pi.single i 1)
    · simpa only [L, metricSymbolLinear_apply] using hb ξ
  have hprod : S * formPencilLinear e B b = 0 := by
    apply MvPolynomial.funext
    intro ξ
    by_cases hs : eval ξ S = 0 <;> simp [hs, hzero ξ]
  exact (mul_eq_zero.mp hprod).resolve_left hS

/-- For arbitrary G inducing the same metric, its component residual belongs
to the actual polynomial-pencil kernel at every immersion point of F where
the chosen symbol coefficient survives. -/
theorem common_residual_in_pencil_kernel_on
    (e : PencilIndex r n ≃ Sym2 (Fin n)) (sel : Fin r → Fin q)
    {F G : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hF : ContDiffOn ℝ ∞ F U) (hG : ContDiffOn ℝ ∞ G U)
    (hinj : Function.Injective (fderiv ℝ F x))
    (hm : ∀ i j, Set.EqOn (smoothMetric F i j) (smoothMetric G i j) U)
    (P : MvPolynomial (MetricVariable n K) ℝ) (hP : aeval (metricJetFamily q K) P = 0)
    (c : Sym2 (Fin n)) (α : JetIndex n K) (hα : order α.val = K)
    (hc : eval (smoothMetricJet K F x) (pderiv (c,α) P) ≠ 0) (a : Fin q) :
    scalarResidual F (fun y => G y a) x ∈
      LinearMap.ker (formPencilLinear e (fun j => scalarResidual F (fun y => F y (sel j)) x)) := by
  apply formPencilLinear_eq_zero_of_metricSymbol e _ _ P (smoothMetricJet K F x) c α hα hc
  · intro ξ j
    exact metricPrincipalSymbol_hessian_on hU hx hF hF hinj
      (fun _ _ _ _ => rfl) (sel j) ξ P hP
  · intro ξ η
    exact metricPrincipalSymbol_tangent_on hU hx hF hinj ξ η P hP
  · intro ξ
    exact metricPrincipalSymbol_hessian_on hU hx hF hG hinj hm a ξ P hP

end GenericRigidity.Local
