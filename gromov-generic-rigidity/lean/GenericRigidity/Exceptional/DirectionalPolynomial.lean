module

public import GenericRigidity.Exceptional.TotalDerivative
public import GenericRigidity.Exceptional.TriangularLevelCover
public import Mathlib.RingTheory.MvPolynomial.EulerIdentity

/-! # Constant directional derivatives of polynomials -/

@[expose] public noncomputable section
namespace GenericRigidity.Exceptional
open MvPolynomial Set

variable {ι : Type*} [Fintype ι]

/-- The constant directional derivative as a linear endomorphism of the
real coordinate polynomial ring. -/
def directionalDeriv (v : ι → ℝ) : Module.End ℝ (MvPolynomial ι ℝ) :=
  ∑ i, v i • (pderiv i).toLinearMap

theorem directionalDeriv_apply (v : ι → ℝ) (P : MvPolynomial ι ℝ) :
    directionalDeriv v P = ∑ i, v i • pderiv i P := by
  simp [directionalDeriv, LinearMap.sum_apply]

theorem fderiv_eval_directional (v x : ι → ℝ) (P : MvPolynomial ι ℝ) :
    fderiv ℝ (fun y => eval y P) x v = eval x (directionalDeriv v P) := by
  rw [fderiv_eval_apply, directionalDeriv_apply, map_sum]
  simp [smul_eq_C_mul, mul_comm]

theorem directionalDeriv_C (v : ι → ℝ) (c : ℝ) :
    directionalDeriv v (C c) = 0 := by simp [directionalDeriv_apply]

theorem directionalDeriv_commute (v w : ι → ℝ) :
    Commute (directionalDeriv v) (directionalDeriv w) := by
  change directionalDeriv v * directionalDeriv w = directionalDeriv w * directionalDeriv v
  apply LinearMap.ext
  intro P
  change directionalDeriv v (directionalDeriv w P) = directionalDeriv w (directionalDeriv v P)
  simp only [directionalDeriv_apply, map_sum, map_smul,
    Finset.smul_sum, smul_smul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  rw [mul_comm, pderiv_comm]

theorem directionalDeriv_preserves_homogeneity (v : ι → ℝ) {P : MvPolynomial ι ℝ} {d : ℕ}
    (hP : P.IsHomogeneous d) : (directionalDeriv v P).IsHomogeneous (d-1) := by
  rw [directionalDeriv_apply, ← mem_homogeneousSubmodule]
  exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ ((mem_homogeneousSubmodule ..).mpr hP.pderiv)

theorem eval_directionalDeriv_self_of_homogeneous (v : ι → ℝ) {P : MvPolynomial ι ℝ} {d : ℕ}
    (hP : P.IsHomogeneous d) : eval v (directionalDeriv v P) = d * eval v P := by
  have h := congrArg (eval v) hP.sum_X_mul_pderiv
  simpa [directionalDeriv_apply, smul_eq_C_mul, nsmul_eq_mul] using h

/-- Differentiating a homogeneous degree-d polynomial d times along v gives
the constant d! times its value at v. -/
theorem directionalDeriv_pow_of_homogeneous (v : ι → ℝ) {d : ℕ} {P : MvPolynomial ι ℝ}
    (hP : P.IsHomogeneous d) :
    (directionalDeriv v ^ d) P = C ((d.factorial : ℝ) * eval v P) := by
  induction d generalizing P with
  | zero =>
    have h := totalDegree_eq_zero_iff_eq_C.mp ((totalDegree_zero_iff_isHomogeneous ι).mpr hP)
    rw [h]
    simp
  | succ d ih =>
    rw [pow_succ, mul_apply_eq_comp, ih (by simpa using directionalDeriv_preserves_homogeneity v hP),
      eval_directionalDeriv_self_of_homogeneous v hP, Nat.factorial_succ, Nat.cast_mul, Nat.cast_add_one]
    ring_nf

/-- A direction that vanishes on every retained coordinate annihilates
polynomials pulled back from the smaller coordinate space. -/
theorem directionalDeriv_rename_eq_zero {κ : Type*} (e : κ → ι) (v : ι → ℝ)
    (hv : ∀ i, v (e i) = 0) (P : MvPolynomial κ ℝ) :
    directionalDeriv v (rename e P) = 0 := by
  classical
  rw [directionalDeriv_apply]
  apply Finset.sum_eq_zero
  intro j _
  by_cases hj : j ∈ (rename e P).vars
  · obtain ⟨i, _, rfl⟩ := mem_vars_rename e P hj
    simp [hv]
  · simp [pderiv_eq_zero_of_notMem_vars hj]

/-- Repeated derivatives past the degree of a homogeneous polynomial vanish. -/
theorem directionalDeriv_pow_of_lt (v : ι → ℝ) {P : MvPolynomial ι ℝ} {b d : ℕ}
    (hP : P.IsHomogeneous b) (hbd : b < d) : (directionalDeriv v ^ d) P = 0 := by
  obtain ⟨r, hr⟩ := Nat.exists_eq_add_of_le (Nat.succ_le_of_lt hbd)
  rw [hr, Nat.add_comm, pow_add, mul_apply_eq_comp, pow_succ', mul_apply_eq_comp,
    directionalDeriv_pow_of_homogeneous v hP, directionalDeriv_C, map_zero]

/-- For an arbitrary polynomial of degree at most d, the d-th derivative
along v is the constant d! times its degree-d homogeneous part evaluated at v. -/
theorem directionalDeriv_pow_eq_top (v : ι → ℝ) {P : MvPolynomial ι ℝ} {d : ℕ}
    (hP : P.totalDegree ≤ d) :
    (directionalDeriv v ^ d) P = C ((d.factorial : ℝ) * eval v (homogeneousComponent d P)) := by
  classical
  by_cases he : P.totalDegree = d
  · conv_lhs => rw [← sum_homogeneousComponent P]
    rw [map_sum, Finset.sum_eq_single d]
    · exact directionalDeriv_pow_of_homogeneous v ((mem_homogeneousSubmodule ..).mp (homogeneousComponent_mem d P))
    · intro b hb hbd
      apply directionalDeriv_pow_of_lt v ((mem_homogeneousSubmodule ..).mp (homogeneousComponent_mem b P))
      have := Finset.mem_range.mp hb
      omega
    · simp [he]
  · have hlt : P.totalDegree < d := lt_of_le_of_ne hP he
    rw [homogeneousComponent_eq_zero _ _ hlt, map_zero, mul_zero, map_zero]
    conv_lhs => rw [← sum_homogeneousComponent P]
    rw [map_sum]
    apply Finset.sum_eq_zero
    intro b hb
    apply directionalDeriv_pow_of_lt v ((mem_homogeneousSubmodule ..).mp (homogeneousComponent_mem b P))
    have := Finset.mem_range.mp hb
    omega

/-- A family of triangular polynomial equations of bounded degree admits
countably many differentiable parametrizations in the expected codimension.
Only the original polynomials and the top homogeneous evaluations enter
the hypotheses. -/
theorem exists_countable_cover_of_triangular_polynomials {κ : Type} [Fintype κ] {k d : ℕ}
    (P : Fin k → MvPolynomial κ ℝ) (v : Fin k → κ → ℝ) (hd : 0 < d)
    (hdegree : ∀ i, (P i).totalDegree ≤ d)
    (htop : ∀ i, eval (v i) (homogeneousComponent d (P i)) ≠ 0)
    (htri : ∀ i j : Fin k, i < j → directionalDeriv (v j) (P i) = 0) :
    ∃ (V : Submodule ℝ (κ → ℝ)) (I : Type) (_ : Countable I)
      (U : I → Set V) (φ : I → V → (κ → ℝ)),
      Module.finrank ℝ V + k = Module.finrank ℝ (κ → ℝ) ∧
      (∀ i, IsOpen (U i)) ∧ (∀ i, DifferentiableOn ℝ (φ i) (U i)) ∧
      {z | ∀ i, eval z (P i) = 0} ⊆ ⋃ i, φ i '' U i := by
  classical
  let L := (Fintype.linearCombination ℝ v).toContinuousLinearMap
  have hL (i : Fin k) : L (Pi.single i 1) = v i := by
    change Fintype.linearCombination ℝ v (Pi.single i 1) = v i
    simp
  let F (i : Fin k) (r : ℕ) (z : κ → ℝ) := eval z ((directionalDeriv (v i) ^ r) (P i))
  apply exists_countable_cover_of_directional_zeros L F hd
  · intro i r
    exact (contDiff_eval_coordinates (fun j => contDiff_apply ℝ (fun _ : κ => ℝ) j) _).of_le (by simp)
  · intro i r z
    rw [hL, show F i r = (fun y => eval y ((directionalDeriv (v i) ^ r.val) (P i))) from rfl,
      fderiv_eval_directional]
    simp [F, pow_succ', mul_apply_eq_comp]
  · intro i j hij r z
    rw [hL, show F i r = (fun y => eval y ((directionalDeriv (v i) ^ r.val) (P i))) from rfl,
      fderiv_eval_directional]
    have hc := ((directionalDeriv_commute (v j) (v i)).pow_right r.val).eq
    have heq := congrArg (fun f : Module.End ℝ (MvPolynomial κ ℝ) => f (P i)) hc
    simp only [mul_apply_eq_comp] at heq
    rw [heq, htri i j hij, map_zero, map_zero]
  · intro i z
    dsimp only [F]
    rw [directionalDeriv_pow_eq_top _ (hdegree i), eval_C]
    exact mul_ne_zero (by exact_mod_cast Nat.factorial_ne_zero d) (htop i)

end GenericRigidity.Exceptional
