module

public import GenericRigidity.Exceptional.TotalDerivative
public import GenericRigidity.Jets.PolynomialDetermination
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.RingTheory.MvPolynomial.EulerIdentity
public import GenericRigidity.Exceptional.HighContactCover
public import GenericRigidity.Exceptional.PolynomialDescent

/-! # Polynomial directions supported above a prescribed jet order -/

@[expose] public section

open Set MvPolynomial
open scoped ContDiff

namespace GenericRigidity.Exceptional

open Jets

variable {n q s : ℕ}

/-- The jet at an arbitrary center consists of the factorial-weighted coefficients
of the polynomial shifted to that center. No bound on polynomial degree is needed. -/
theorem jetAt_eval_polynomial (P : Fin q → MvPolynomial (Fin n) ℝ)
    (x : Fin n → ℝ) (s : ℕ) (a : Fin q) (α : JetIndex n s) :
    jetAt s (fun y i => eval y (P i)) x a α = polynomialCoordinate (shift x (P a)) α.val := by
  classical
  let l := α.val.toMultiset.toList
  change coordinatePartials (fun y => eval y (P a)) l x = _
  rw [coordinatePartials_eq_eval_derivativeWord]
  dsimp only
  rw [← eval_zero_shift x, ← derivativeWord_shift,
    eval_zero_derivativeWord]
  have he : (l : Multiset (Fin n)).toFinsupp = α.val :=
    Multiset.toFinsupp_eq_iff.mpr (Multiset.coe_toList _)
  rw [he]
  rfl

private theorem coeff_eq_zero_of_dvd_X_pow {i : Fin n} {L : ℕ} {P : MvPolynomial (Fin n) ℝ}
    (h : X i ^ L ∣ P) {α : MultiIndex n} (hα : order α < L) : P.coeff α = 0 := by
  classical
  obtain ⟨Q,rfl⟩ := h
  have hnot : ¬ Finsupp.single i L ≤ α := by
    intro hl
    have h₁ : L ≤ α i := by simpa using hl i
    have h₂ : α i ≤ order α := Finsupp.le_degree i α
    omega
  simp [X_pow_eq_monomial, coeff_monomial_mul', hnot]

/-- A polynomial with a zero of order L at 0 and equal to 1 through order s at 1. -/
noncomputable def polynomialCutoff (i : Fin n) (L s : ℕ) : MvPolynomial (Fin n) ℝ :=
  1 - (1 - X i ^ L) ^ (s + 1)

theorem dvd_polynomialCutoff (i : Fin n) (L s : ℕ) :
    (X i : MvPolynomial (Fin n) ℝ) ^ L ∣ polynomialCutoff i L s := by
  have h := sub_dvd_pow_sub_pow (1 : MvPolynomial (Fin n) ℝ) (1-X i ^ L) (s+1)
  rw [show (1 : MvPolynomial (Fin n) ℝ) - (1-X i ^ L) = X i ^ L by ring, one_pow] at h
  exact h

theorem dvd_shift_polynomialCutoff_sub_one (i : Fin n) (L s : ℕ) :
    (X i : MvPolynomial (Fin n) ℝ) ^ (s+1) ∣ shift (Pi.single i 1) (polynomialCutoff i L s) - 1 := by
  have h : (X i : MvPolynomial (Fin n) ℝ) ∣ 1 - (X i + 1) ^ L := by
    have h := sub_dvd_pow_sub_pow (1 : MvPolynomial (Fin n) ℝ) (X i + 1) L
    rw [show (1 : MvPolynomial (Fin n) ℝ) - (X i + 1) = -X i by ring, one_pow, neg_dvd] at h
    exact h
  simpa [polynomialCutoff, sub_sub_cancel] using dvd_neg.mpr (pow_dvd_pow_of_dvd h (s+1))

/-- Prescribe an arbitrary order-s jet at the i-th unit vector and make the order-K
jet zero at the origin. There is no constraint on the target dimension. -/
theorem exists_polynomial_two_point_jets (i : Fin n) (K : ℕ) (v : OrdinaryJet n q s) :
    ∃ P : Fin q → MvPolynomial (Fin n) ℝ,
      jetAt K (fun y a => eval y (P a)) 0 = 0 ∧
      jetAt s (fun y a => eval y (P a)) (Pi.single i 1) = v := by
  let e : Fin n → ℝ := Pi.single i 1
  let χ := polynomialCutoff i (K+1) s
  let Q (a : Fin q) := shift (-e) (taylorPolynomial v a)
  refine ⟨fun a => χ * Q a, ?_, ?_⟩
  · funext a α
    rw [jetAt_eval_polynomial]
    have hz : shift (0 : Fin n → ℝ) (χ * Q a) = χ * Q a := by
      induction χ * Q a using MvPolynomial.induction_on with
      | C c => simp
      | add P T hP hT => simp [hP,hT]
      | mul_X P j hP => simp [hP]
    rw [hz, polynomialCoordinate, coeff_eq_zero_of_dvd_X_pow
      (dvd_mul_of_dvd_left (dvd_polynomialCutoff i (K+1) s) _) (Nat.lt_succ_of_le α.prop), mul_zero]
    rfl
  · funext a α
    rw [jetAt_eval_polynomial]
    have he : shift e (Q a) = taylorPolynomial v a := by
      simpa only [neg_neg] using shift_neg_shift (-e) (taylorPolynomial v a)
    rw [map_mul, he]
    have hd : X i ^ (s+1) ∣ shift e χ * taylorPolynomial v a - taylorPolynomial v a := by
      rw [← sub_one_mul]
      exact dvd_mul_of_dvd_left (dvd_shift_polynomialCutoff_sub_one i (K+1) s) _
    have hz := coeff_eq_zero_of_dvd_X_pow hd (Nat.lt_succ_of_le α.prop)
    change ((shift e χ * taylorPolynomial v a).coeff α.val - (taylorPolynomial v a).coeff α.val) = 0 at hz
    rw [sub_eq_zero] at hz
    change (multiFactorial α.val : ℝ) * (shift e χ * taylorPolynomial v a).coeff α.val = _
    rw [hz]
    exact polynomialCoordinate_taylorPolynomial v a α

/-- Substituting formal polynomial jet coordinates produces a source polynomial. -/
noncomputable def polynomialJetSubstitution (P : Fin q → MvPolynomial (Fin n) ℝ)
    (R : MvPolynomial (Fin q × JetIndex n s) ℝ) : MvPolynomial (Fin n) ℝ :=
  aeval (fun z : Fin q × JetIndex n s => derivativeWord (P z.1) z.2.val.toMultiset.toList) R

theorem eval_polynomialJetSubstitution (P : Fin q → MvPolynomial (Fin n) ℝ)
    (R : MvPolynomial (Fin q × JetIndex n s) ℝ) (x : Fin n → ℝ) :
    eval x (polynomialJetSubstitution P R) = eval (Function.uncurry (jetAt s (fun y a => eval y (P a)) x)) R := by
  induction R using MvPolynomial.induction_on with
  | C c => simp [polynomialJetSubstitution]
  | add T U hT hU => simpa [polynomialJetSubstitution] using congrArg₂ (· + ·) hT hU
  | mul_X T z hT =>
    simp only [polynomialJetSubstitution, map_mul, aeval_X, eval_X] at hT ⊢
    rw [hT]
    congr 1
    change _ = coordinatePartials _ _ x
    rw [coordinatePartials_eq_eval_derivativeWord]

private theorem exists_pure_coeff_of_eval_single_ne_zero (i : Fin n) (P : MvPolynomial (Fin n) ℝ)
    (hP : eval (Pi.single i 1) P ≠ 0) : ∃ j, P.coeff (Finsupp.single i j) ≠ 0 := by
  classical
  have hs := hP
  conv at hs => lhs; rw [P.as_sum, map_sum]
  obtain ⟨α,hα,hn⟩ := Finset.exists_ne_zero_of_sum_ne_zero hs
  have eq : Finsupp.single i (α i) = α := by
    ext j
    by_cases hj : j = i
    · subst j; simp
    · rw [Finsupp.single_eq_of_ne hj]
      by_contra h
      have hj' : j ∈ α.support := Finsupp.mem_support_iff.mpr (Ne.symm h)
      apply hn
      rw [eval_monomial, Finsupp.prod, Finset.prod_eq_zero hj', mul_zero]
      simp [Pi.single_eq_of_ne hj, Ne.symm h]
  refine ⟨α i, ?_⟩
  rw [eq]
  exact mem_support_iff.mp hα

/-- A nonzero value on a coordinate axis is detected by an ordinary derivative
at the origin using only that coordinate, even if other variables occur. -/
theorem exists_pure_derivative_of_eval_single_ne_zero (i : Fin n) (P : MvPolynomial (Fin n) ℝ)
    (hP : eval (Pi.single i 1) P ≠ 0) :
    ∃ j, eval 0 (derivativeWord P (List.replicate j i)) ≠ 0 := by
  classical
  obtain ⟨j,hj⟩ := exists_pure_coeff_of_eval_single_ne_zero i P hP
  have he : ((List.replicate j i : List (Fin n)) : Multiset (Fin n)).toFinsupp = Finsupp.single i j := by
    ext a
    by_cases ha : a = i <;> simp [ha, Finsupp.single_eq_of_ne]
  refine ⟨j, ?_⟩
  rw [eval_zero_derivativeWord, he]
  exact mul_ne_zero (Nat.cast_ne_zero.mpr (Finset.prod_ne_zero_iff.mpr
    (fun _ _ => Nat.factorial_ne_zero _))) hj

namespace HighContact

theorem homogeneous_totalDerivative (i : Fin n) {R : MvPolynomial (JetVariable n q s) ℝ} {d : ℕ}
    (hR : R.IsHomogeneous d) : (Jets.totalDerivative i R).IsHomogeneous d := by
  cases d with
  | zero =>
    rw [← totalDegree_zero_iff_isHomogeneous, totalDegree_eq_zero_iff_eq_C] at hR
    rw [hR, Jets.totalDerivative_C]
    exact isHomogeneous_zero _ _ _
  | succ d =>
    apply IsHomogeneous.sum
    intro j _
    exact (hR.pderiv (i := j)).rename_isHomogeneous.mul (isHomogeneous_X _ _)

theorem homogeneousComponent_totalDerivative (i : Fin n) (R : MvPolynomial (JetVariable n q s) ℝ)
    (d : ℕ) : homogeneousComponent d (Jets.totalDerivative i R) =
      Jets.totalDerivative i (homogeneousComponent d R) := by
  classical
  induction R using MvPolynomial.induction_on' with
  | monomial α a =>
    have hh := isHomogeneous_monomial (R := ℝ) a (rfl : α.degree = α.degree)
    rw [homogeneousComponent_of_mem (homogeneous_totalDerivative i hh), homogeneousComponent_of_mem hh]
    split <;> simp [Jets.totalDerivative]
  | add P Q hP hQ => simp [map_add, Jets.totalDerivative_add, hP, hQ]

theorem totalDegree_totalDerivative_le (i : Fin n) (R : MvPolynomial (JetVariable n q s) ℝ) :
    (Jets.totalDerivative i R).totalDegree ≤ R.totalDegree := by
  apply totalDegree_finsetSum_le
  intro j _
  by_cases hz : pderiv j R = 0
  · simp [hz]
  have h := Exceptional.totalDegree_pderiv_lt hz
  apply (totalDegree_mul _ _).trans
  exact (Nat.add_le_add (totalDegree_rename_le _ _) (show (X (shiftJetVariable i j) : MvPolynomial _ ℝ).totalDegree ≤ 1 by simp)).trans (Nat.succ_le_of_lt h)

/-- The top homogeneous part of a nonzero polynomial on real jets is nonzero at some jet. -/
theorem exists_eval_top_ne_zero {R : MvPolynomial (JetVariable n q s) ℝ} (hR : R ≠ 0) :
    ∃ v : OrdinaryJet n q s, eval (Function.uncurry v) (homogeneousComponent R.totalDegree R) ≠ 0 := by
  classical
  obtain ⟨α,hα,hd⟩ := R.support.exists_mem_eq_sup (support_nonempty.mpr hR) Finsupp.degree
  change R.totalDegree = α.degree at hd
  have hn : homogeneousComponent R.totalDegree R ≠ 0 := by
    intro hz
    have h := congrArg (fun P : MvPolynomial (JetVariable n q s) ℝ => P.coeff α) hz
    exact (mem_support_iff.mp hα) (by simpa [coeff_homogeneousComponent, hd] using h)
  by_contra! hall
  apply hn ((homogeneousComponent_isHomogeneous _ _).eq_zero_of_forall_eval_eq_zero _)
  intro z
  exact hall (Function.curry z)

theorem homogeneousComponent_iteratedTotalDerivative (i : Fin n) (R : MvPolynomial (JetVariable n q s) ℝ)
    (d k : ℕ) : homogeneousComponent d (iteratedTotalDerivative i R k) =
      iteratedTotalDerivative i (homogeneousComponent d R) k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [iteratedTotalDerivative_succ, homogeneousComponent_totalDerivative, ih]; rfl

theorem totalDegree_iteratedTotalDerivative_le (i : Fin n) (R : MvPolynomial (JetVariable n q s) ℝ)
    (k : ℕ) : (iteratedTotalDerivative i R k).totalDegree ≤ R.totalDegree := by
  induction k with
  | zero => rfl
  | succ k ih => exact (totalDegree_totalDerivative_le i _).trans ih

private theorem derivativeWord_replicate_succ (P : MvPolynomial (Fin n) ℝ) (i : Fin n) (k : ℕ) :
    derivativeWord P (List.replicate (k+1) i) = pderiv i (derivativeWord P (List.replicate k i)) := by
  induction k generalizing P with
  | zero => rfl
  | succ k ih =>
    simp only [List.replicate_succ, derivativeWord]
    exact ih (pderiv i P)

/-- On a polynomial map, each iterated formal total derivative gives the actual repeated
source-coordinate derivative of the jet evaluation polynomial, at every center. -/
theorem eval_iteratedTotalDerivative_polynomial (i : Fin n) (R : MvPolynomial (JetVariable n q s) ℝ)
    (P : Fin q → MvPolynomial (Fin n) ℝ) (k : ℕ) (x : Fin n → ℝ) :
    eval (Function.uncurry (jetAt (s+k) (fun y a => eval y (P a)) x)) (iteratedTotalDerivative i R k) =
      eval x (derivativeWord (polynomialJetSubstitution P R) (List.replicate k i)) := by
  induction k generalizing x with
  | zero => exact (eval_polynomialJetSubstitution P R x).symm
  | succ k ih =>
    rw [iteratedTotalDerivative_succ, ← totalDerivative_eq_jets]
    calc
      _ = fderiv ℝ (fun y => eval (Function.uncurry (jetAt (s+k) (fun z a => eval z (P a)) y))
            (iteratedTotalDerivative i R k)) x (Pi.single i 1) :=
        (fderiv_eval_jetAt_single (s := s+k) (contDiff_pi.mpr fun a => Jets.contDiff_eval (P a))
          (iteratedTotalDerivative i R k) x i).symm
      _ = _ := by rw [funext ih, Jets.fderiv_eval_single, derivativeWord_replicate_succ]

/-- Above any prescribed previous truncation order, a polynomial perturbation and a pure
source-coordinate prolongation detect the top homogeneous component of the given polynomial. -/
theorem exists_high_contact_direction (i : Fin n) {R : MvPolynomial (JetVariable n q s) ℝ}
    (hR : R ≠ 0) (K : ℕ) :
    ∃ P : Fin q → MvPolynomial (Fin n) ℝ, ∃ j : ℕ,
      jetAt K (fun y a => eval y (P a)) 0 = 0 ∧
      eval (Function.uncurry (jetAt (s+j) (fun y a => eval y (P a)) 0))
        (homogeneousComponent R.totalDegree (iteratedTotalDerivative i R j)) ≠ 0 := by
  let H := homogeneousComponent R.totalDegree R
  obtain ⟨v,hv⟩ := exists_eval_top_ne_zero hR
  obtain ⟨P,hP₀,hP₁⟩ := exists_polynomial_two_point_jets i K v
  have hp : eval (Pi.single i 1) (polynomialJetSubstitution P H) ≠ 0 := by
    rwa [eval_polynomialJetSubstitution, hP₁]
  obtain ⟨j,hj⟩ := exists_pure_derivative_of_eval_single_ne_zero i _ hp
  exact ⟨P,j,hP₀, by rwa [homogeneousComponent_iteratedTotalDerivative,
    eval_iteratedTotalDerivative_polynomial]⟩

/-- Choose finitely many derivative orders and directions, successively enlarging the common ordinary
jet space. Each selected equation has nonzero degree-d part on its own direction, and all
later directions vanish on the entire coordinate truncation that equation reads. -/
theorem exists_triangular_contact_directions (i : Fin n) {R : MvPolynomial (JetVariable n q s) ℝ}
    (hR : R ≠ 0) (m : ℕ) :
    ∃ (S : ℕ) (orders : Fin m → ℕ) (hs : ∀ k, s + orders k ≤ S)
      (v : Fin m → OrdinaryJet n q S),
      (∀ k, (liftedDerivative i R (orders k) (hs k)).totalDegree ≤ R.totalDegree) ∧
      (∀ k, eval (Function.uncurry (v k))
        (homogeneousComponent R.totalDegree (liftedDerivative i R (orders k) (hs k))) ≠ 0) ∧
      ∀ k l : Fin m, k < l → ∀ z : JetVariable n q (s + orders k),
        Function.uncurry (v l) (includeJetVariable (hs k) z) = 0 := by
  classical
  choose P j hz htop using exists_high_contact_direction i hR
  let L : ℕ → ℕ := Nat.rec s fun _ K => max K (s+j K)
  have hstep (k : ℕ) : L (k+1) = max (L k) (s+j (L k)) := rfl
  have hmono : Monotone L := monotone_nat_of_le_succ fun k => hstep k ▸ le_max_left _ _
  have hbound (k l : ℕ) (h : k < l) : s+j (L k) ≤ L l :=
    (hstep k ▸ le_max_right _ _).trans (hmono h)
  let o (k : Fin m) := j (L k)
  let hs (k : Fin m) : s + o k ≤ L m := hbound k m k.isLt
  let f (k : Fin m) (y : Fin n → ℝ) (a : Fin q) := eval y (P (L k) a)
  refine ⟨L m,o,hs,(fun k => jetAt (L m) (f k) 0), ?_, ?_, ?_⟩
  · intro k
    exact (totalDegree_rename_le _ _).trans (totalDegree_iteratedTotalDerivative_le _ _ _)
  · intro k
    rw [liftedDerivative, ← rename_homogeneousComponent, eval_rename, jetAt_includeVariable]
    exact htop (L k)
  · intro k l hkl z
    change (Function.uncurry (jetAt (L m) (f l) 0) ∘ includeJetVariable (hs k)) z = _
    rw [jetAt_includeVariable, ← jetAt_includeVariable (hbound k l hkl)]
    change Function.uncurry (jetAt (L l) (fun y a => eval y (P (L l) a)) 0)
      (includeJetVariable (hbound k l hkl) z) = _
    rw [hz (L l)]
    rfl

/-- For a nonconstant real jet polynomial, there exists one finite-order closed contact
fiber with a differentiable cover of codimension strictly greater than the source dimension. -/
theorem exists_parametrized_highContact_badFiber_of_pos (i : Fin n)
    {R : MvPolynomial (JetVariable n q s) ℝ} (hpos : 0 < R.totalDegree) :
    ∃ (S : ℕ) (orders : Fin (n+1) → ℕ) (h : ∀ k, s + orders k ≤ S)
      (V : Submodule ℝ (JetVariable n q S → ℝ)) (I : Type) (_ : Countable I)
      (U : I → Set V) (φ : I → V → OrdinaryJet n q S),
      n + Module.finrank ℝ V < Module.finrank ℝ (OrdinaryJet n q S) ∧
      (∀ j, IsOpen (U j)) ∧ (∀ j, DifferentiableOn ℝ (φ j) (U j)) ∧
      badFiber i R orders h ⊆ ⋃ j, φ j '' U j := by
  have hR : R ≠ 0 := by rintro rfl; simp at hpos
  obtain ⟨S,o,h,v,hdeg,htop,hvan⟩ := exists_triangular_contact_directions i hR (n+1)
  exact ⟨S,o,h,exists_countable_cover_badFiber_of_truncation i R o h
    (fun k => Function.uncurry (v k)) hpos hdeg htop hvan⟩

/-- The empty cover also treats nonzero constant polynomials, including target dimension zero.
The coordinate i witnesses that the source has positive dimension. The bound is stated
per parameter domain so it is vacuous when the exceptional fiber is empty. -/
theorem exists_parametrized_highContact_badFiber (i : Fin n) {R : MvPolynomial (JetVariable n q s) ℝ}
    (hR : R ≠ 0) :
    ∃ (S : ℕ) (orders : Fin (n+1) → ℕ) (h : ∀ k, s + orders k ≤ S)
      (V : Submodule ℝ (JetVariable n q S → ℝ)) (I : Type) (_ : Countable I)
      (U : I → Set V) (φ : I → V → OrdinaryJet n q S),
      (∀ _ : I, n + Module.finrank ℝ V < Module.finrank ℝ (OrdinaryJet n q S)) ∧
      (∀ j, IsOpen (U j)) ∧ (∀ j, DifferentiableOn ℝ (φ j) (U j)) ∧
      badFiber i R orders h ⊆ ⋃ j, φ j '' U j := by
  by_cases hd : 0 < R.totalDegree
  · obtain ⟨S,o,h,V,I,hI,U,φ,hm,hU,hφ,hc⟩ := exists_parametrized_highContact_badFiber_of_pos i hd
    exact ⟨S,o,h,V,I,hI,U,φ,fun _ => hm,hU,hφ,hc⟩
  · have hconst := totalDegree_eq_zero_iff_eq_C.mp (Nat.eq_zero_of_not_pos hd)
    let V : Submodule ℝ (JetVariable n q s → ℝ) := ⊥
    refine ⟨s,fun _ => 0,fun _ => le_rfl,V,Empty,inferInstance,Empty.elim,Empty.elim,
      (fun j => nomatch j),(fun j => nomatch j),(fun j => nomatch j),?_⟩
    intro u hu
    have he := hu (0 : Fin (n+1))
    change eval (Function.uncurry u) (rename _ (iteratedTotalDerivative i R 0)) = 0 at he
    rw [iteratedTotalDerivative_zero, hconst, rename_C, eval_C] at he
    exact (hR (hconst.trans (by rw [he, C_0]))).elim

end HighContact

end GenericRigidity.Exceptional
