module

public import GenericRigidity.Jets.Ordinary
public import GenericRigidity.Algebra.ScalarModel

/-! Finite determination of real polynomials by genuine ordinary coordinate derivatives. -/

@[expose] public noncomputable section

namespace GenericRigidity.Jets.Ordinary

open MvPolynomial
open scoped BigOperators

variable {σ : Type*} {n : ℕ}

/-- Substitution of X + c for X in all coordinate variables. -/
def translatePolynomial (c : σ → ℝ) : MvPolynomial σ ℝ →ₐ[ℝ] MvPolynomial σ ℝ :=
  aeval (fun i => X i + C (c i))

theorem eval_translatePolynomial (p : MvPolynomial σ ℝ) (c x : σ → ℝ) :
    eval x (translatePolynomial c p) = eval (x + c) p := by
  induction p using MvPolynomial.induction_on with
  | C r => simp [translatePolynomial]
  | add p q hp hq => simp [hp, hq]
  | mul_X p i hp =>
    simp only [map_mul, hp]
    simp [translatePolynomial, Pi.add_apply]

theorem translatePolynomial_cancel (p : MvPolynomial σ ℝ) (c : σ → ℝ) :
    translatePolynomial (-c) (translatePolynomial c p) = p := by
  induction p using MvPolynomial.induction_on with
  | C r => simp [translatePolynomial]
  | add p q hp hq => simp [hp, hq]
  | mul_X p i hp =>
    simp only [map_mul, hp]
    simp [translatePolynomial, add_assoc]

theorem totalDegree_translatePolynomial_le (p : MvPolynomial σ ℝ) (c : σ → ℝ) :
    (translatePolynomial c p).totalDegree ≤ p.totalDegree := by
  classical
  have hX (i : σ) : (X i + C (c i) : MvPolynomial σ ℝ).totalDegree ≤ 1 :=
    (totalDegree_add _ _).trans (by simp)
  conv_lhs => rw [p.as_sum, map_sum]
  apply totalDegree_finsetSum_le
  intro m hm
  rw [monomial_eq, map_mul]
  apply (totalDegree_mul _ _).trans
  simp only [translatePolynomial, aeval_C, algebraMap_eq, totalDegree_C, zero_add,
    Finsupp.prod, map_prod, map_pow, aeval_X]
  apply (totalDegree_finsetProd _ _).trans
  apply le_trans _ (le_totalDegree hm)
  apply Finset.sum_le_sum
  intro i _
  exact (totalDegree_pow _ _).trans (by simpa using Nat.mul_le_mul_left (m i) (hX i))

theorem totalDegree_translatePolynomial (p : MvPolynomial σ ℝ) (c : σ → ℝ) :
    (translatePolynomial c p).totalDegree = p.totalDegree := by
  apply le_antisymm (totalDegree_translatePolynomial_le p c)
  simpa [translatePolynomial_cancel] using
    totalDegree_translatePolynomial_le (translatePolynomial c p) (-c)

theorem eq_zero_of_partialWord_zero_origin (p : MvPolynomial (Fin n) ℝ) (s : ℕ)
    (hd : p.totalDegree ≤ s)
    (h : ∀ α : MultiIndex n s, partialWord (directions α) (fun x => eval x p) 0 = 0) :
    p = 0 := by
  classical
  ext m
  by_contra! hn
  have hm : m ∈ p.support := mem_support_iff.mpr (by simpa using hn)
  let α : MultiIndex n s := ⟨fun i => m i, by
    simpa [Finsupp.sum_fintype] using (le_totalDegree hm).trans hd⟩
  have he : wordExponent (directions α) = m := by ext i; exact count_directions α i
  have hz := h α
  rw [partialWord_eval_zero, he] at hz
  apply (mem_support_iff.mp hm) ((mul_eq_zero.mp hz).resolve_right ?_)
  exact Nat.cast_ne_zero.mpr (Finset.prod_ne_zero_iff.mpr fun i _ => Nat.factorial_ne_zero _)

/-- Derivatives at a single marked point, up to the total degree, detect every
nonzero real polynomial. The derivatives are taken along actual coordinate lines. -/
theorem eq_zero_of_partialWord_zero (p : MvPolynomial (Fin n) ℝ) (s : ℕ)
    (c : Fin n → ℝ) (hd : p.totalDegree ≤ s)
    (h : ∀ α : MultiIndex n s, partialWord (directions α) (fun x => eval x p) c = 0) :
    p = 0 := by
  have hz : translatePolynomial c p = 0 := by
    refine eq_zero_of_partialWord_zero_origin _ s (by rwa [totalDegree_translatePolynomial]) ?_
    intro α
    simp only [eval_translatePolynomial, ← sub_neg_eq_add]
    rw [partialWord_translate _ (fun x => eval x p) (-c)]
    simpa using h α
  rw [← translatePolynomial_cancel p c, hz, map_zero]

theorem partialWord_eval_sub (w : List (Fin n)) (p q : MvPolynomial (Fin n) ℝ) (c : Fin n → ℝ) :
    partialWord w (fun x => eval x (p - q)) c =
      partialWord w (fun x => eval x p) c - partialWord w (fun x => eval x q) c := by
  induction w generalizing p q with
  | nil => simp [partialWord]
  | cons i w ih =>
    simp only [partialWord, coordinatePartial_eval]
    rw [(pderiv i).map_sub, ih]

/-- Two arbitrary bounded-degree polynomials coincide whenever all the indicated
ordinary derivatives agree at one point. -/
theorem eq_of_partialWord_eq (p q : MvPolynomial (Fin n) ℝ) (s : ℕ) (c : Fin n → ℝ)
    (hp : p.totalDegree ≤ s) (hq : q.totalDegree ≤ s)
    (h : ∀ α : MultiIndex n s, partialWord (directions α) (fun x => eval x p) c =
      partialWord (directions α) (fun x => eval x q) c) : p = q := by
  apply sub_eq_zero.mp
  apply eq_zero_of_partialWord_zero _ s c ((totalDegree_sub _ _).trans (max_le hp hq))
  intro α
  rw [partialWord_eval_sub, h α, sub_self]

/-- The scalar jet of the evaluation of a polynomial at the marked point. -/
def polynomialJet (p : MvPolynomial (Fin n) ℝ) (s : ℕ) (c : Fin n → ℝ) : OrdinaryJet n 1 s :=
  fun _ α => partialWord (directions α) (fun x => eval x p) c

/-- Substituting displacement coordinates into the factorial-normalized Taylor
polynomial recovers the original polynomial identically through its total degree. -/
theorem reconstruct_polynomial (p : MvPolynomial (Fin n) ℝ) (s : ℕ) (c : Fin n → ℝ)
    (hd : p.totalDegree ≤ s) :
    translatePolynomial (-c) (taylorPolynomial (polynomialJet p s c) 0) = p := by
  let T := taylorPolynomial (polynomialJet p s c) 0
  refine eq_of_partialWord_eq _ p s c ?_ hd ?_
  · rw [totalDegree_translatePolynomial]
    exact totalDegree_taylorPolynomial_le _ _
  intro α
  change partialWord (directions α) (fun x => eval x (translatePolynomial (-c) T)) c = _
  simp only [eval_translatePolynomial, ← sub_eq_add_neg]
  rw [partialWord_translate _ (fun x => eval x T) c]
  simp only [sub_self]
  exact partialWord_taylorPolynomial (polynomialJet p s c) 0 α _ (count_directions α)

/-- Scalar jets at c are exactly the bounded-degree polynomial representatives
in the original coordinates. The inverse reads the actual partial derivatives. -/
def scalarJetEquiv (n s : ℕ) (c : Fin n → ℝ) :
    OrdinaryJet n 1 s ≃ {p : MvPolynomial (Fin n) ℝ // p.totalDegree ≤ s} where
  toFun J := ⟨translatePolynomial (-c) (taylorPolynomial J 0), by
    rw [totalDegree_translatePolynomial]
    exact totalDegree_taylorPolynomial_le _ _⟩
  invFun p := polynomialJet p.val s c
  left_inv J := by
    funext a α
    have ha : a = 0 := Subsingleton.elim _ _
    subst a
    simp only [polynomialJet, eval_translatePolynomial, ← sub_eq_add_neg]
    rw [partialWord_translate _ (fun x => eval x (taylorPolynomial J 0)) c]
    simp only [sub_self]
    exact partialWord_taylorPolynomial J 0 α _ (count_directions α)
  right_inv p := Subtype.ext (reconstruct_polynomial p.val s c p.property)

/-- A polynomial partial derivative loses at least one order from an upper
bound, even if it vanishes identically. -/
theorem totalDegree_pderiv_le_of_le [Fintype σ] (p : MvPolynomial σ ℝ) (i : σ) (s : ℕ)
    (hd : p.totalDegree ≤ s + 1) : (pderiv i p).totalDegree ≤ s := by
  classical
  apply Finset.sup_le
  intro m hm
  have hn := mem_support_iff.mp hm
  rw [coeff_pderiv] at hn
  have hm' : m + Finsupp.single i 1 ∈ p.support :=
    mem_support_iff.mpr (left_ne_zero_of_mul hn)
  have hd' := (le_totalDegree hm').trans hd
  simpa [Finsupp.sum_fintype, Finset.sum_add_distrib, Finsupp.single_apply] using hd'

/-- The graph coordinates are ordered x₁, …, xₖ, A, B. -/
def graphCoordinates (k : ℕ) : GenericRigidity.Algebra.ScalarModel.Var k ≃ Fin (k + 2) :=
  ((Equiv.refl (Fin k)).sumCongr finTwoEquiv.symm).trans finSumFinEquiv

variable {k : ℕ}

/-- Scalar jets realized in the original polynomial variables of the graph. -/
def graphJetEquiv (k s : ℕ) (c : Fin (k + 2) → ℝ) :
    OrdinaryJet (k + 2) 1 s ≃ {p : GenericRigidity.Algebra.ScalarModel.Poly k // p.totalDegree ≤ s} :=
  (scalarJetEquiv _ _ c).trans <| (renameEquiv ℝ (graphCoordinates k).symm).toEquiv.subtypeEquiv
    (fun p => by
      change p.totalDegree ≤ s ↔ (renameEquiv ℝ (graphCoordinates k).symm p).totalDegree ≤ s
      rw [totalDegree_renameEquiv])

/-- All the ordinary derivatives up to a common order vanish at c, using the
displayed coordinate ordering on the scalar graph. -/
def graphResidualVanishes (c : Fin (k + 2) → ℝ) (s : ℕ) (p : GenericRigidity.Algebra.ScalarModel.Poly k) : Prop :=
  ∀ α : MultiIndex (k + 2) s, partialWord (directions α)
    (fun x => eval x (renameEquiv ℝ (graphCoordinates k) p)) c = 0

theorem partialWord_zero (w : List (Fin n)) :
    partialWord w (fun _ => (0 : ℝ)) = fun _ => 0 := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    have hz : coordinatePartial i (fun _ => (0 : ℝ)) = fun _ => 0 := by
      funext x
      exact deriv_const (x i) 0
    simpa only [partialWord, hz] using ih

theorem graphResidualVanishes_iff (c : Fin (k + 2) → ℝ) (s : ℕ) (p : GenericRigidity.Algebra.ScalarModel.Poly k)
    (hd : p.totalDegree ≤ s) : graphResidualVanishes c s p ↔ p = 0 := by
  constructor
  · intro h
    apply (renameEquiv ℝ (graphCoordinates k)).injective
    rw [map_zero]
    exact eq_zero_of_partialWord_zero _ s c (by rwa [totalDegree_renameEquiv]) h
  · rintro rfl α
    simp [partialWord_zero]

theorem totalDegree_le_of_squarefree (p : GenericRigidity.Algebra.ScalarModel.Poly k)
    (h : ∀ m ∈ p.support, GenericRigidity.Algebra.ScalarModel.squarefree m) : p.totalDegree ≤ k + 2 := by
  classical
  apply Finset.sup_le
  intro m hm
  rw [Finsupp.sum_fintype _ _ (fun _ => rfl)]
  calc
    _ ≤ ∑ _ : GenericRigidity.Algebra.ScalarModel.Var k, 1 := Finset.sum_le_sum (fun i _ => h m hm i)
    _ = _ := by simp [GenericRigidity.Algebra.ScalarModel.Var]

theorem totalDegree_graph_L_le (p : GenericRigidity.Algebra.ScalarModel.Poly k) (hd : p.totalDegree ≤ k + 2) :
    (GenericRigidity.Algebra.ScalarModel.L p).totalDegree ≤ k + 2 := by
  have hmix (i j : GenericRigidity.Algebra.ScalarModel.Var k) : (GenericRigidity.Algebra.ScalarModel.mixed i j p).totalDegree ≤ k + 2 := by
    have h₂ := totalDegree_pderiv_le_of_le _ i k (totalDegree_pderiv_le_of_le p j (k+1) hd)
    have hx : (X i * X j : GenericRigidity.Algebra.ScalarModel.Poly k).totalDegree ≤ 2 := by
      simpa using totalDegree_mul (X i : GenericRigidity.Algebra.ScalarModel.Poly k) (X j)
    exact (totalDegree_mul _ _).trans ((Nat.add_le_add hx h₂).trans_eq (Nat.add_comm 2 k))
  apply (totalDegree_add _ _).trans
  apply max_le _ (hmix _ _)
  apply (totalDegree_sub _ _).trans
  exact max_le (totalDegree_finsetSum_le (fun _ _ => totalDegree_finsetSum_le (fun _ _ => hmix _ _)))
    (totalDegree_finsetSum_le (fun _ _ => hmix _ _))

/-- On actual polynomial representatives of D-jets (D = n + 2), the finite
residual tests through D − 2 are equivalent to the full graph system. -/
theorem finite_graph_system_iff (c : Fin (k + 2) → ℝ) (U : GenericRigidity.Algebra.ScalarModel.Poly k)
    (hd : U.totalDegree ≤ k + 4) :
    ((∀ v, graphResidualVanishes c (k + 2) (pderiv v (pderiv v U))) ∧
      graphResidualVanishes c (k + 2) (GenericRigidity.Algebra.ScalarModel.L U)) ↔ U ∈ GenericRigidity.Algebra.ScalarModel.solutionSpace k := by
  rw [GenericRigidity.Algebra.ScalarModel.mem_solutionSpace]
  have hdiag (v : GenericRigidity.Algebra.ScalarModel.Var k) := graphResidualVanishes_iff c (k+2) _
    (totalDegree_pderiv_le_of_le _ v (k+2) (totalDegree_pderiv_le_of_le U v (k+3) hd))
  simp only [hdiag]
  apply and_congr_right
  intro h
  exact graphResidualVanishes_iff _ _ _ (totalDegree_graph_L_le U
    (totalDegree_le_of_squarefree U ((GenericRigidity.Algebra.ScalarModel.diagonal_iff U).mp h)))

/-- Finite model test directly on a D-jet, using its unique representative in the
absolute graph coordinates. -/
theorem finite_graph_jet_iff (c : Fin (k + 2) → ℝ) (J : OrdinaryJet (k + 2) 1 (k + 4)) :
    let U := (graphJetEquiv k (k + 4) c J).val
    ((∀ v, graphResidualVanishes c (k + 2) (pderiv v (pderiv v U))) ∧
      graphResidualVanishes c (k + 2) (GenericRigidity.Algebra.ScalarModel.L U)) ↔ U ∈ GenericRigidity.Algebra.ScalarModel.solutionSpace k :=
  finite_graph_system_iff c _ (graphJetEquiv k (k + 4) c J).property

end GenericRigidity.Jets.Ordinary
