module

public import GenericRigidity.Jets.Basic
public import Mathlib.Algebra.MvPolynomial.PDeriv
public import Mathlib.Algebra.MvPolynomial.Degrees
public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.Analysis.Calculus.FDeriv.Mul

/-! Factorial-normalized Taylor realization using formal polynomial differentiation. -/

@[expose] public section

namespace GenericRigidity.Jets

open MvPolynomial
open scoped ContDiff

variable {n q s : ℕ}

def multiFactorial (α : MultiIndex n) : ℕ := ∏ i, (α i).factorial

theorem multiFactorial_pos (α : MultiIndex n) : 0 < multiFactorial α :=
  Finset.prod_pos fun _ _ => Nat.factorial_pos _

theorem multiFactorial_add_single (α : MultiIndex n) (i : Fin n) :
    multiFactorial (α + Finsupp.single i 1) = multiFactorial α * (α i + 1) := by
  classical
  unfold multiFactorial
  rw [← Finset.mul_prod_erase Finset.univ _ (Finset.mem_univ i),
      ← Finset.mul_prod_erase Finset.univ (fun j => (α j).factorial) (Finset.mem_univ i)]
  have h : ∀ j ∈ Finset.univ.erase i,
      ((α + Finsupp.single i 1 : MultiIndex n) j).factorial = (α j).factorial := by
    intro j hj
    simp [Finsupp.single_eq_of_ne (Finset.ne_of_mem_erase hj)]
  rw [Finset.prod_congr rfl h]
  simp [Nat.factorial_succ, Nat.mul_comm, Nat.mul_assoc]

/-- Ordinary derivative coordinate, in contrast to a divided Taylor coefficient. -/
noncomputable def polynomialCoordinate (P : MvPolynomial (Fin n) ℝ) (α : MultiIndex n) : ℝ :=
  (multiFactorial α : ℝ) * P.coeff α

theorem polynomialCoordinate_pderiv (P : MvPolynomial (Fin n) ℝ) (α : MultiIndex n) (i : Fin n) :
    polynomialCoordinate (pderiv i P) α = polynomialCoordinate P (α + Finsupp.single i 1) := by
  simp [polynomialCoordinate, coeff_pderiv, multiFactorial_add_single, mul_comm,
    mul_assoc]

/-- Apply each formal coordinate derivative in the specified order. -/
noncomputable def partials (P : MvPolynomial (Fin n) ℝ) : List (Fin n) → MvPolynomial (Fin n) ℝ
  | [] => P
  | i :: rest => partials (pderiv i P) rest

theorem partials_at_zero (P : MvPolynomial (Fin n) ℝ) (l : List (Fin n)) :
    eval (0 : Fin n → ℝ) (partials P l) =
      polynomialCoordinate P (l : Multiset (Fin n)).toFinsupp := by
  induction l generalizing P with
  | nil => simp [partials, eval_zero, constantCoeff_eq, polynomialCoordinate, multiFactorial]
  | cons i l ih =>
    rw [partials, ih, polynomialCoordinate_pderiv]
    congr 1
    change _ = (i ::ₘ (l : Multiset (Fin n))).toFinsupp
    rw [← Multiset.singleton_add, map_add, Multiset.toFinsupp_singleton, add_comm]

noncomputable def taylorPolynomial (u : OrdinaryJet n q s) (a : Fin q) :
    MvPolynomial (Fin n) ℝ :=
  ∑ α : JetIndex n s, monomial α.val (u a α / (multiFactorial α.val : ℝ))

theorem totalDegree_taylorPolynomial (u : OrdinaryJet n q s) (a : Fin q) :
    (taylorPolynomial u a).totalDegree ≤ s :=
  totalDegree_finsetSum_le fun α _ => (totalDegree_monomial_le _ _).trans α.property

theorem coeff_taylorPolynomial (u : OrdinaryJet n q s) (a : Fin q) (α : JetIndex n s) :
    (taylorPolynomial u a).coeff α.val = u a α / (multiFactorial α.val : ℝ) := by
  classical
  simp [taylorPolynomial, Subtype.coe_inj]

theorem polynomialCoordinate_taylorPolynomial (u : OrdinaryJet n q s) (a : Fin q)
    (α : JetIndex n s) : polynomialCoordinate (taylorPolynomial u a) α.val = u a α := by
  have h : (multiFactorial α.val : ℝ) ≠ 0 := by
    exact_mod_cast (multiFactorial_pos α.val).ne'
  rw [polynomialCoordinate, coeff_taylorPolynomial, mul_comm, div_mul_cancel₀ _ h]

theorem partials_taylorPolynomial_at_zero (u : OrdinaryJet n q s) (a : Fin q)
    (l : List (Fin n)) (h : order (l : Multiset (Fin n)).toFinsupp ≤ s) :
    eval (0 : Fin n → ℝ) (partials (taylorPolynomial u a) l) =
      u a ⟨(l : Multiset (Fin n)).toFinsupp, h⟩ :=
  (partials_at_zero _ _).trans (polynomialCoordinate_taylorPolynomial _ _ ⟨_, h⟩)


/-- Evaluation of a polynomial in the finite real coordinate space is smooth. -/
theorem contDiff_eval (P : MvPolynomial (Fin n) ℝ) :
    ContDiff ℝ ∞ (fun x : Fin n → ℝ => eval x P) := by
  induction P using MvPolynomial.induction_on with
  | C a => simpa using (contDiff_const (c := a) : ContDiff ℝ ∞ (fun _ : Fin n → ℝ => a))
  | add P Q hp hq => simpa using hp.add hq
  | mul_X P i hp => simpa using hp.mul (contDiff_apply ℝ (fun _ : Fin n => ℝ) i)

/-- Evaluation intertwines formal partial differentiation with the Fréchet derivative
applied to the corresponding coordinate unit vector. -/
theorem fderiv_eval_single (P : MvPolynomial (Fin n) ℝ) (x : Fin n → ℝ) (i : Fin n) :
    fderiv ℝ (fun y => eval y P) x (Pi.single i 1) = eval x (pderiv i P) := by
  induction P using MvPolynomial.induction_on with
  | C a => simp
  | add P Q hp hq =>
    simp only [map_add]
    rw [fderiv_fun_add ((contDiff_eval P).differentiable (by simp) x)
      ((contDiff_eval Q).differentiable (by simp) x)]
    simp [hp, hq]
  | mul_X P j hp =>
    simp only [map_mul, eval_X, pderiv_mul, map_add, pderiv_X]
    rw [fderiv_fun_mul ((contDiff_eval P).differentiable (by simp) x)
      (differentiableAt_apply j x), (hasFDerivAt_apply j x (𝕜 := ℝ)).fderiv]
    by_cases hij : j = i <;> simp [hp, hij, mul_comm, add_comm]

/-- Repeated ordinary partial derivatives of an actual scalar function, in list order. -/
noncomputable def coordinatePartials (f : (Fin n → ℝ) → ℝ) : List (Fin n) → (Fin n → ℝ) → ℝ
  | [] => f
  | i :: rest => coordinatePartials (fun x => fderiv ℝ f x (Pi.single i 1)) rest

theorem coordinatePartials_eval (P : MvPolynomial (Fin n) ℝ) (l : List (Fin n)) :
    coordinatePartials (fun x => eval x P) l = fun x => eval x (partials P l) := by
  induction l generalizing P with
  | nil => rfl
  | cons i l ih => simpa only [coordinatePartials, fderiv_eval_single, partials] using ih (pderiv i P)

/-- Any derivative list is realized by a smooth Taylor polynomial of degree at most s.
The indices are centered at zero in fixed Euclidean source coordinates. -/
theorem coordinatePartials_taylorPolynomial_at_zero (u : OrdinaryJet n q s) (a : Fin q)
    (l : List (Fin n)) (h : order (l : Multiset (Fin n)).toFinsupp ≤ s) :
    coordinatePartials (fun x => eval x (taylorPolynomial u a)) l 0 =
      u a ⟨(l : Multiset (Fin n)).toFinsupp, h⟩ := by
  rw [coordinatePartials_eval]
  exact partials_taylorPolynomial_at_zero _ _ _ h

/-- Extract the coordinates using one ordering of each multiindex. For polynomial
realizations the preceding theorem applies to every ordering. -/
noncomputable def jetAt (s : ℕ) (f : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) :
    OrdinaryJet n q s := fun a α =>
  coordinatePartials (fun y => f y a) α.val.toMultiset.toList x

theorem jetAt_taylorPolynomial (u : OrdinaryJet n q s) :
    jetAt s (fun x a => eval x (taylorPolynomial u a)) 0 = u := by
  funext a α
  unfold jetAt
  have h : ((α.val.toMultiset.toList : Multiset (Fin n))).toFinsupp = α.val :=
    Multiset.toFinsupp_eq_iff.mpr (Multiset.coe_toList _)
  simpa only [h] using coordinatePartials_taylorPolynomial_at_zero u a α.val.toMultiset.toList
    (h.symm ▸ α.property)

/-- Arbitrary vector-valued coordinate data occur as the actual jet of a smooth map. -/
theorem exists_contDiff_jetAt_eq (u : OrdinaryJet n q s) :
    ∃ f : (Fin n → ℝ) → Fin q → ℝ, ContDiff ℝ ∞ f ∧ jetAt s f 0 = u := by
  refine ⟨fun x a => eval x (taylorPolynomial u a), ?_, jetAt_taylorPolynomial u⟩
  exact contDiff_pi.mpr fun a => contDiff_eval (taylorPolynomial u a)

end GenericRigidity.Jets
