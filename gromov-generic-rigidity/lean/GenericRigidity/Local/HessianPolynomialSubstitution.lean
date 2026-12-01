module

public import GenericRigidity.Jets.NormalHessianPolynomial

/-! # Clearing the common denominator in polynomials of component Hessians -/

@[expose] public section
noncomputable section
namespace GenericRigidity.Local.HessianSubstitution

open Jets Jets.NormalPolynomial MvPolynomial Set
open scoped ContDiff

variable {n q r s : ℕ}

/-- Substitute a family of polynomial numerators with one common denominator, clearing
the denominator to precisely the total degree of P. -/
def clearDenominator {σ τ : Type*} (D : MvPolynomial τ ℝ) (N : σ → MvPolynomial τ ℝ)
    (P : MvPolynomial σ ℝ) : MvPolynomial τ ℝ :=
  ∑ α ∈ P.support, C (P.coeff α) * D ^ (P.totalDegree - α.degree) *
    ∏ i ∈ α.support, N i ^ α i

theorem eval_clearDenominator {σ τ : Type*} (D : MvPolynomial τ ℝ) (N : σ → MvPolynomial τ ℝ)
    (P : MvPolynomial σ ℝ) (z : τ → ℝ) (h : σ → ℝ)
    (he : ∀ i, eval z (N i) = eval z D * h i) :
    eval z (clearDenominator D N P) = eval z D ^ P.totalDegree * eval h P := by
  classical
  rw [clearDenominator, map_sum, eval_eq h P, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro α hα
  simp only [map_mul, eval_C, map_pow, map_prod, he, mul_pow, Finset.prod_mul_distrib]
  rw [Finset.prod_pow_eq_pow_sum]
  have hle : α.degree ≤ P.totalDegree := le_totalDegree hα
  have hpow : eval z D ^ (P.totalDegree - α.degree) * eval z D ^ α.degree = eval z D ^ P.totalDegree := by
    rw [← pow_add, Nat.sub_add_cancel hle]
  change P.coeff α * _ * (eval z D ^ α.degree * _) = _
  rw [← hpow]
  ring

/-- The covariant Hessian in the independent, unordered coefficient convention.
Symmetrization makes the definition apply to the total derivative operators even at
points where the maps are not twice differentiable. -/
def covariantHessianEntry (f : (Fin n → ℝ) → EuclideanSpace ℝ (Fin q)) (u : (Fin n → ℝ) → ℝ)
    (x : Fin n → ℝ) : Sym2 (Fin n) → ℝ :=
  Sym2.lift ⟨fun i j =>
    (coordinateCovariantHessian f u x (Pi.single i 1) (Pi.single j 1) +
     coordinateCovariantHessian f u x (Pi.single j 1) (Pi.single i 1)) / 2,
    fun i j => by dsimp only; rw [add_comm]⟩

theorem covariantHessianEntry_mk {f : (Fin n → ℝ) → EuclideanSpace ℝ (Fin q)}
    {u : (Fin n → ℝ) → ℝ} {x : Fin n → ℝ} (hf : ContDiffAt ℝ 2 f x) (hu : ContDiffAt ℝ 2 u x)
    (i j : Fin n) :
    covariantHessianEntry f u x (Sym2.mk i j) =
      coordinateCovariantHessian f u x (Pi.single j 1) (Pi.single i 1) := by
  have h (v w : Fin n → ℝ) : coordinateCovariantHessian f u x v w = coordinateCovariantHessian f u x w v := by
    unfold coordinateCovariantHessian inducedConnectionTerm
    rw [hf.isSymmSndFDerivAt (by simp) v w, hu.isSymmSndFDerivAt (by simp) v w]
  simp only [covariantHessianEntry, Sym2.lift_mk]
  rw [h (Pi.single i 1) (Pi.single j 1)]
  ring

/-- The ordinary map-jet polynomial obtained from a test of r selected component Hessians. -/
def substituteComponentHessians (hs : 2 ≤ s) (a : Fin r → Fin q)
    (P : MvPolynomial (Fin r × Sym2 (Fin n)) ℝ) : MvPolynomial (JetVariable n q s) ℝ :=
  clearDenominator (gramDeterminantPolynomial n q s hs) (fun v => componentHessianNumerator n q s hs (a v.1) v.2) P

theorem eval_substituteComponentHessians (hs : 2 ≤ s) (a : Fin r → Fin q)
    (P : MvPolynomial (Fin r × Sym2 (Fin n)) ℝ)
    {f : (Fin n → ℝ) → EuclideanSpace ℝ (Fin q)} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U) (hf : ContDiffOn ℝ ∞ f U)
    (hinj : Function.Injective (fderiv ℝ f x)) :
    let z := Function.uncurry (jetAt s (fun y b => f y b) x)
    eval z (substituteComponentHessians hs a P) = eval z (gramDeterminantPolynomial n q s hs) ^ P.totalDegree *
      eval (fun v => covariantHessianEntry f (fun y => f y (a v.1)) x v.2) P := by
  dsimp only
  apply eval_clearDenominator
  rintro ⟨k,b⟩
  induction b using Sym2.inductionOn with
  | _ i j =>
    have hF := ((hf x hx).contDiffAt (hU.mem_nhds hx)).of_le (m := 2) (by simp)
    let L : EuclideanSpace ℝ (Fin q) →L[ℝ] ℝ := PiLp.proj 2 (fun _ : Fin q => ℝ) (a k)
    have hu : ContDiffAt ℝ 2 (fun y => f y (a k)) x := L.contDiff.contDiffAt.comp x hF
    rw [covariantHessianEntry_mk hF hu]
    exact eval_componentHessianNumerator_eq_covariantHessian hs hU hx hf hinj _ _ _

/-- A nonzero value on the true Hessians of one smooth immersion witnesses that
the transferred ordinary jet polynomial is nonzero. -/
theorem substituteComponentHessians_ne_zero (hs : 2 ≤ s) (a : Fin r → Fin q)
    (P : MvPolynomial (Fin r × Sym2 (Fin n)) ℝ)
    {f : (Fin n → ℝ) → EuclideanSpace ℝ (Fin q)} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U) (hf : ContDiffOn ℝ ∞ f U)
    (hinj : Function.Injective (fderiv ℝ f x))
    (hP : eval (fun v => covariantHessianEntry f (fun y => f y (a v.1)) x v.2) P ≠ 0) :
    substituteComponentHessians hs a P ≠ 0 := by
  have hD := (eval_gramDeterminantPolynomial_ne_zero_iff hs hU hx hf).mpr hinj
  have h := eval_substituteComponentHessians hs a P hU hx hf hinj
  intro hz
  dsimp only at h
  rw [hz, map_zero] at h
  exact (mul_ne_zero (pow_ne_zero _ hD) hP) h.symm

end GenericRigidity.Local.HessianSubstitution
