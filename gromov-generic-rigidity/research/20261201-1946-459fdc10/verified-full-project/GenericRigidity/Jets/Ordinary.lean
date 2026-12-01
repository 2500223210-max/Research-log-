module

public import Mathlib.Algebra.MvPolynomial.Degrees
public import Mathlib.Analysis.Calculus.Deriv.Shift
public import Mathlib.Algebra.MvPolynomial.PDeriv
public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.Analysis.Calculus.Deriv.Add
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Data.Sym.Card
public import Mathlib.Data.Finsupp.Multiset
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Nat.Factorial.Basic
public import Mathlib.LinearAlgebra.Dimension.Constructions

/-! Ordinary finite coordinate jets and their factorial-normalized Taylor polynomials. -/

@[expose] public section

namespace GenericRigidity.Jets.Ordinary

open scoped BigOperators ContDiff

/-- Mixed partials are indexed once, by their multiplicities. -/
def MultiIndex (n s : ℕ) := {α : Fin n → ℕ // ∑ i, α i ≤ s}

variable {n q s : ℕ}

def boundedCoordinates (α : MultiIndex n s) (i : Fin n) : Fin (s + 1) :=
  ⟨α.val i, Nat.lt_succ_of_le ((Finset.single_le_sum
    (fun j (_ : j ∈ Finset.univ) => Nat.zero_le (α.val j)) (Finset.mem_univ i)).trans α.property)⟩

noncomputable instance : Fintype (MultiIndex n s) :=
  Fintype.ofInjective boundedCoordinates (fun _ _ h => Subtype.ext (funext fun i =>
    congrArg Fin.val (congrFun h i)))

/-- Coordinates are ordinary derivative values, including order zero. -/
abbrev OrdinaryJet (n q s : ℕ) := Fin q → MultiIndex n s → ℝ

/-- Exponent vector in the finite-support representation of multivariate polynomials. -/
noncomputable def exponent (α : MultiIndex n s) : Fin n →₀ ℕ :=
  Finsupp.equivFunOnFinite.symm α.val

theorem exponent_injective : Function.Injective (exponent (n := n) (s := s)) :=
  fun _ _ h => Subtype.ext (Finsupp.equivFunOnFinite.symm.injective h)

/-- Product of the coordinate factorials. -/
def multiFactorial (α : MultiIndex n s) : ℕ := ∏ i, (α.val i).factorial

theorem multiFactorial_ne_zero (α : MultiIndex n s) : multiFactorial α ≠ 0 :=
  Finset.prod_ne_zero_iff.mpr (fun i _ => Nat.factorial_ne_zero (α.val i))

/-- Taylor polynomial in displacement coordinates centered at the marked point. -/
noncomputable def taylorPolynomial (J : OrdinaryJet n q s) (a : Fin q) :
    MvPolynomial (Fin n) ℝ :=
  ∑ α : MultiIndex n s, MvPolynomial.monomial (exponent α) (J a α / (multiFactorial α : ℝ))

theorem totalDegree_taylorPolynomial_le (J : OrdinaryJet n q s) (a : Fin q) :
    (taylorPolynomial J a).totalDegree ≤ s := by
  apply MvPolynomial.totalDegree_finsetSum_le
  intro α _
  apply (MvPolynomial.totalDegree_monomial_le _ _).trans
  simpa [Finsupp.sum_fintype, exponent] using α.property

theorem coeff_taylorPolynomial (J : OrdinaryJet n q s) (a : Fin q) (α : MultiIndex n s) :
    (taylorPolynomial J a).coeff (exponent α) = J a α / (multiFactorial α : ℝ) := by
  classical
  simp [taylorPolynomial, MvPolynomial.coeff_monomial,
    exponent_injective.eq_iff]

theorem recover_ordinary_coordinate (J : OrdinaryJet n q s) (a : Fin q) (α : MultiIndex n s) :
    (taylorPolynomial J a).coeff (exponent α) * (multiFactorial α : ℝ) = J a α := by
  rw [coeff_taylorPolynomial, div_mul_cancel₀ _ (Nat.cast_ne_zero.mpr (multiFactorial_ne_zero α))]

theorem taylorPolynomial_injective :
    Function.Injective (taylorPolynomial (n := n) (q := q) (s := s)) := by
  intro J K h
  funext a α
  rw [← recover_ordinary_coordinate J a α, ← recover_ordinary_coordinate K a α, h]

/-- One slack coordinate turns the total-degree bound into an equality. -/
def slackEquiv (n s : ℕ) :
    MultiIndex n s ≃ {β : Fin (n + 1) → ℕ // ∑ i, β i = s} where
  toFun α := ⟨Fin.cons (s - ∑ i, α.val i) α.val, by
    simpa [Fin.sum_univ_succ] using Nat.sub_add_cancel α.property⟩
  invFun β := ⟨fun i => β.val i.succ, by
    have h := β.property
    rw [Fin.sum_univ_succ] at h
    change (∑ i : Fin n, β.val i.succ) ≤ s
    omega⟩
  left_inv α := by apply Subtype.ext; funext i; simp
  right_inv β := by
    apply Subtype.ext
    funext i
    refine Fin.cases ?_ (fun j => ?_) i
    · have h := β.property
      rw [Fin.sum_univ_succ] at h
      simp
      omega
    · simp

/-- Stars and bars, including dimension zero and order zero. -/
theorem card_multiIndex (n s : ℕ) : Fintype.card (MultiIndex n s) = (n + s).choose n := by
  let e := (slackEquiv n s).trans (Sym.equivNatSumOfFintype (Fin (n + 1)) s).symm
  rw [Fintype.card_congr e, Sym.card_sym_eq_choose, Fintype.card_fin]
  rw [show n + 1 + s - 1 = n + s by omega, Nat.choose_symm_add]

theorem finrank_ordinaryJet (n q s : ℕ) :
    Module.finrank ℝ (OrdinaryJet n q s) = q * (n + s).choose n := by
  simp [OrdinaryJet, Module.finrank_pi_fintype, card_multiIndex]

/-- Actual univariate differentiation on the coordinate line through a point. -/
noncomputable def coordinatePartial (i : Fin n) (f : (Fin n → ℝ) → ℝ) (x : Fin n → ℝ) : ℝ :=
  deriv (fun t => f (Function.update x i t)) (x i)

open MvPolynomial in
theorem hasDerivAt_eval_update (p : MvPolynomial (Fin n) ℝ) (i : Fin n) (x : Fin n → ℝ) :
    HasDerivAt (fun t => eval (Function.update x i t) p) (eval x (pderiv i p)) (x i) := by
  induction p using MvPolynomial.induction_on with
  | C r => simpa using (hasDerivAt_const (x i) r)
  | add p q hp hq => simpa [← Pi.add_def] using hp.add hq
  | mul_X p j hp =>
    by_cases h : j = i
    · subst j
      simpa [pderiv_mul, Pi.mul_def, id_def, mul_comm, add_comm] using hp.mul (hasDerivAt_id (x i))
    · simpa [pderiv_mul, h, Function.update_of_ne, Pi.mul_def, mul_comm] using hp.mul (hasDerivAt_const (x i) (x j))

theorem coordinatePartial_eval (i : Fin n) (p : MvPolynomial (Fin n) ℝ) :
    coordinatePartial i (fun x => MvPolynomial.eval x p) =
      fun x => MvPolynomial.eval x (MvPolynomial.pderiv i p) := by
  funext x
  exact (hasDerivAt_eval_update p i x).deriv

/-- Ordinary coordinate derivatives in the order specified by a word of directions. -/
noncomputable def partialWord : List (Fin n) → ((Fin n → ℝ) → ℝ) → ((Fin n → ℝ) → ℝ)
  | [], f => f
  | i :: w, f => partialWord w (coordinatePartial i f)

noncomputable def wordExponent (w : List (Fin n)) : Fin n →₀ ℕ :=
  Finsupp.equivFunOnFinite.symm (fun i => w.count i)

theorem wordExponent_cons (i : Fin n) (w : List (Fin n)) :
    wordExponent (i :: w) = wordExponent w + Finsupp.single i 1 := by
  ext j
  by_cases h : i = j <;> simp [wordExponent, List.count_cons, h]

theorem prod_factorial_cons (i : Fin n) (w : List (Fin n)) :
    (∏ j : Fin n, ((i :: w).count j).factorial) =
      (w.count i + 1) * ∏ j : Fin n, (w.count j).factorial := by
  classical
  have h (j : Fin n) : ((i :: w).count j).factorial =
      (if i = j then w.count i + 1 else 1) * (w.count j).factorial := by
    by_cases e : i = j <;> simp [e, Nat.factorial_succ]
  simp_rw [h, Finset.prod_mul_distrib]
  simp

/-- The mixed derivative of an evaluated polynomial at the origin extracts its
coefficient with the ordinary derivative factorial multiplier. -/
theorem partialWord_eval_zero (w : List (Fin n)) (p : MvPolynomial (Fin n) ℝ) :
    partialWord w (fun x => MvPolynomial.eval x p) 0 =
      p.coeff (wordExponent w) * ((∏ i : Fin n, (w.count i).factorial : ℕ) : ℝ) := by
  induction w generalizing p with
  | nil =>
    have he : wordExponent ([] : List (Fin n)) = 0 := by ext i; simp [wordExponent]
    simp [partialWord, he, MvPolynomial.eval_zero, MvPolynomial.constantCoeff_eq]
  | cons i w ih =>
    rw [partialWord, coordinatePartial_eval, ih, MvPolynomial.coeff_pderiv,
      wordExponent_cons, prod_factorial_cons]
    simp [wordExponent, mul_assoc]

/-- Every ordering of the coordinate partials with multiplicity α recovers the
prescribed jet coordinate of the Taylor polynomial. -/
theorem partialWord_taylorPolynomial (J : OrdinaryJet n q s) (a : Fin q)
    (α : MultiIndex n s) (w : List (Fin n)) (hw : ∀ i, w.count i = α.val i) :
    partialWord w (fun x => MvPolynomial.eval x (taylorPolynomial J a)) 0 = J a α := by
  have he : wordExponent w = exponent α := by
    ext i
    exact hw i
  simpa [partialWord_eval_zero, he, hw, multiFactorial] using recover_ordinary_coordinate J a α

/-- An explicit ordering for each ordinary multi-index, chosen from its multiset. -/
noncomputable def directions (α : MultiIndex n s) : List (Fin n) :=
  (exponent α).toMultiset.toList

@[simp] theorem count_directions (α : MultiIndex n s) (i : Fin n) :
    (directions α).count i = α.val i := by
  unfold directions
  rw [← Multiset.coe_count]
  rw [Multiset.coe_toList, Finsupp.count_toMultiset]
  rfl

/-- Evaluation of every real coordinate polynomial is smooth. -/
theorem contDiff_eval (p : MvPolynomial (Fin n) ℝ) :
    ContDiff ℝ ∞ (fun x : Fin n → ℝ => MvPolynomial.eval x p) := by
  induction p using MvPolynomial.induction_on with
  | C r => simpa using (contDiff_const (c := r) : ContDiff ℝ ∞ (fun _ : Fin n → ℝ => r))
  | add p q hp hq => simpa [Pi.add_def] using hp.add hq
  | mul_X p j hp => simpa [Pi.mul_def] using hp.mul (contDiff_apply ℝ (fun _ : Fin n => ℝ) j)

/-- Simultaneous smooth realization of the whole jet in centered Euclidean coordinates. -/
theorem exists_contDiff_realizing_jet (J : OrdinaryJet n q s) :
    ∃ f : (Fin n → ℝ) → Fin q → ℝ, ContDiff ℝ ∞ f ∧
      ∀ (a : Fin q) (α : MultiIndex n s),
        partialWord (directions α) (fun x => f x a) 0 = J a α := by
  refine ⟨fun x a => MvPolynomial.eval x (taylorPolynomial J a),
    contDiff_pi.mpr (fun a => contDiff_eval (taylorPolynomial J a)), ?_⟩
  exact fun a α => partialWord_taylorPolynomial J a α _ (count_directions α)

theorem coordinatePartial_translate (i : Fin n) (f : (Fin n → ℝ) → ℝ) (c : Fin n → ℝ) :
    coordinatePartial i (fun x => f (x - c)) = fun x => coordinatePartial i f (x - c) := by
  funext x
  have hu (t : ℝ) : Function.update x i t - c =
      Function.update (x - c) i (t - c i) := by
    funext j
    by_cases h : j = i <;> simp [h, Function.update_of_ne]
  simp only [coordinatePartial, hu, Pi.sub_apply]
  exact deriv_comp_sub_const (fun u => f (Function.update (x - c) i u)) (c i) (x i)

theorem partialWord_translate (w : List (Fin n)) (f : (Fin n → ℝ) → ℝ) (c : Fin n → ℝ) :
    partialWord w (fun x => f (x - c)) = fun x => partialWord w f (x - c) := by
  induction w generalizing f with
  | nil => rfl
  | cons i w ih => simp only [partialWord, coordinatePartial_translate, ih]

/-- Taylor realization at an arbitrary marked point on the fixed coordinate space. -/
theorem exists_contDiff_realizing_jet_at (J : OrdinaryJet n q s) (c : Fin n → ℝ) :
    ∃ f : (Fin n → ℝ) → Fin q → ℝ, ContDiff ℝ ∞ f ∧
      ∀ (a : Fin q) (α : MultiIndex n s) (w : List (Fin n)),
        (∀ i, w.count i = α.val i) → partialWord w (fun x => f x a) c = J a α := by
  let f := fun (x : Fin n → ℝ) (a : Fin q) => MvPolynomial.eval x (taylorPolynomial J a)
  have hf : ContDiff ℝ ∞ f := contDiff_pi.mpr (fun a => contDiff_eval (taylorPolynomial J a))
  refine ⟨fun x => f (x - c), hf.comp (contDiff_id.sub contDiff_const), ?_⟩
  intro a α w hw
  simp only [partialWord_translate w (fun x => f x a), sub_self]
  exact partialWord_taylorPolynomial J a α w hw

end GenericRigidity.Jets.Ordinary
