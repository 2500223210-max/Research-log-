module

public import GenericRigidity.Jets.Taylor
public import Mathlib.Data.Finsupp.Antidiagonal
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Sym.Card
public import Mathlib.RingTheory.MvPolynomial.Homogeneous

/-! # Ordinary metric jet polynomials

The antidiagonal lists each split of the differentiation multi-index once.
Ordinary derivatives give the product of coordinatewise binomial coefficients.
-/

@[expose] public section

namespace GenericRigidity.Jets

open Finset MvPolynomial
noncomputable section

abbrev JetVariable (n q s : ℕ) := Fin q × JetIndex n s

/-- Number of ways to split the derivatives between the two factors. -/
def splitWeight {n : ℕ} (β γ : MultiIndex n) : ℕ :=
  ∏ k, (β k + γ k).choose (β k)

theorem splitWeight_comm {n : ℕ} (β γ : MultiIndex n) :
    splitWeight β γ = splitWeight γ β := by
  apply Finset.prod_congr rfl
  intro k _
  rw [Nat.choose_symm_add, Nat.add_comm]

/-- Both differentiated factors in every summand fit in the input jet. -/
theorem metricSplit_order_le {n s : ℕ} (α : JetIndex n s)
    {β γ : MultiIndex n} (h : β + γ = α.val) (i j : Fin n) :
    order (β + Finsupp.single i 1) ≤ s + 1 ∧
    order (γ + Finsupp.single j 1) ≤ s + 1 := by
  have hs := α.property
  change Finsupp.degree α.val ≤ s at hs
  rw [← h, map_add] at hs
  change Finsupp.degree (β + Finsupp.single i 1) ≤ s + 1 ∧
    Finsupp.degree (γ + Finsupp.single j 1) ≤ s + 1
  simp only [map_add, Finsupp.degree_single]
  omega

/-- Extend a coordinate table by zero to make antidiagonal sums nondependent. -/
def jetCoord {n q s : ℕ} {A : Type*} [Zero A] (v : JetVariable n q s → A)
    (a : Fin q) (β : MultiIndex n) : A :=
  if h : order β ≤ s then v (a, ⟨β, h⟩) else 0

/-- Coordinate polynomial of the order-s metric jet of a formal map jet. -/
def metricJetPoly {n : ℕ} (q s : ℕ) (i j : Fin n) (α : JetIndex n s) :
    MvPolynomial (JetVariable n q (s+1)) ℝ :=
  ∑ a : Fin q, ∑ t ∈ antidiagonal α.val,
    C (splitWeight t.1 t.2 : ℝ) *
      (jetCoord (s := s+1) X a (t.1 + Finsupp.single i 1) *
       jetCoord (s := s+1) X a (t.2 + Finsupp.single j 1))

/-- Numerical multi-index Leibniz formula on an ordinary coordinate jet. -/
def metricJet {n q s : ℕ} (u : OrdinaryJet n q (s+1)) (i j : Fin n)
    (α : JetIndex n s) : ℝ :=
  ∑ a : Fin q, ∑ t ∈ antidiagonal α.val,
    (splitWeight t.1 t.2 : ℝ) *
      (jetCoord (s := s+1) (Function.uncurry u) a (t.1 + Finsupp.single i 1) *
       jetCoord (s := s+1) (Function.uncurry u) a (t.2 + Finsupp.single j 1))

private theorem eval_jetCoord_X {n q s : ℕ} (v : JetVariable n q s → ℝ)
    (a : Fin q) (β : MultiIndex n) :
    eval v (jetCoord X a β) = jetCoord v a β := by
  by_cases h : order β ≤ s <;> simp [jetCoord, h]

theorem eval_metricJetPoly {n q s : ℕ} (u : OrdinaryJet n q (s+1))
    (i j : Fin n) (α : JetIndex n s) :
    eval (Function.uncurry u) (metricJetPoly q s i j α) = metricJet u i j α := by
  simp [metricJetPoly, metricJet, eval_jetCoord_X]

private theorem homogeneous_jetCoord_X {n q s : ℕ} (a : Fin q) (β : MultiIndex n) :
    (jetCoord (s := s) (X (R := ℝ)) a β).IsHomogeneous 1 := by
  unfold jetCoord
  split
  · exact isHomogeneous_X _ _
  · exact isHomogeneous_zero _ _ _

theorem metricJetPoly_isHomogeneous {n : ℕ} (q s : ℕ) (i j : Fin n) (α : JetIndex n s) :
    (metricJetPoly q s i j α).IsHomogeneous 2 := by
  apply IsHomogeneous.sum
  intro a _
  apply IsHomogeneous.sum
  intro t _
  exact ((homogeneous_jetCoord_X a _).mul (homogeneous_jetCoord_X a _)).C_mul _

theorem metricJetPoly_totalDegree_le {n : ℕ} (q s : ℕ) (i j : Fin n) (α : JetIndex n s) :
    (metricJetPoly q s i j α).totalDegree ≤ 2 :=
  (metricJetPoly_isHomogeneous q s i j α).totalDegree_le

theorem metricJetPoly_comm {n : ℕ} (q s : ℕ) (i j : Fin n) (α : JetIndex n s) :
    metricJetPoly q s i j α = metricJetPoly q s j i α := by
  unfold metricJetPoly
  apply Finset.sum_congr rfl
  intro a _
  rw [Finsupp.sum_antidiagonal_swap α.val (fun β γ =>
    C (splitWeight β γ : ℝ) *
      (jetCoord (s := s+1) X a (β + Finsupp.single i 1) *
       jetCoord (s := s+1) X a (γ + Finsupp.single j 1)))]
  apply Finset.sum_congr rfl
  intro t _
  rw [splitWeight_comm t.2 t.1, mul_comm (jetCoord _ _ _) (jetCoord _ _ _)]

theorem metricJet_comm {n q s : ℕ} (u : OrdinaryJet n q (s+1)) (i j : Fin n)
    (α : JetIndex n s) : metricJet u i j α = metricJet u j i α := by
  rw [← eval_metricJetPoly, ← eval_metricJetPoly, metricJetPoly_comm q s i j]

/-- The binomial weight converts the product of divided coefficients back to
ordinary derivative coordinates. -/
theorem splitWeight_mul_multiFactorial {n : ℕ} (β γ : MultiIndex n) :
    splitWeight β γ * multiFactorial β * multiFactorial γ = multiFactorial (β + γ) := by
  unfold splitWeight multiFactorial
  rw [← Finset.prod_mul_distrib, ← Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro k _
  rw [Nat.choose_symm_add]
  exact Nat.add_choose_mul_factorial_mul_factorial _ _

/-- Formal ordinary derivatives at zero obey the full multi-index Leibniz rule. -/
theorem polynomialCoordinate_mul {n : ℕ} (P Q : MvPolynomial (Fin n) ℝ) (α : MultiIndex n) :
    polynomialCoordinate (P * Q) α = ∑ t ∈ antidiagonal α,
      (splitWeight t.1 t.2 : ℝ) * (polynomialCoordinate P t.1 * polynomialCoordinate Q t.2) := by
  classical
  simp only [polynomialCoordinate, coeff_mul, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro t ht
  have h := splitWeight_mul_multiFactorial t.1 t.2
  rw [Finset.mem_antidiagonal.mp ht] at h
  rw [← h]
  push_cast
  ac_rfl

/-- Ordinary jet at zero of a map with polynomial components. -/
def polynomialMapJet {n q : ℕ} (s : ℕ) (f : Fin q → MvPolynomial (Fin n) ℝ) :
    OrdinaryJet n q s :=
  fun a α => polynomialCoordinate (f a) α.val

/-- The Euclidean pullback metric in formal polynomial coordinates. -/
def polynomialMetric {n q : ℕ} (f : Fin q → MvPolynomial (Fin n) ℝ) (i j : Fin n) :
    MvPolynomial (Fin n) ℝ :=
  ∑ a, pderiv i (f a) * pderiv j (f a)

theorem metricJet_polynomialMap {n q s : ℕ} (f : Fin q → MvPolynomial (Fin n) ℝ)
    (i j : Fin n) (α : JetIndex n s) :
    metricJet (polynomialMapJet (s+1) f) i j α =
      polynomialCoordinate (polynomialMetric f i j) α.val := by
  classical
  have hsum : ∀ (g : Fin q → MvPolynomial (Fin n) ℝ),
      polynomialCoordinate (∑ a, g a) α.val = ∑ a, polynomialCoordinate (g a) α.val := by
    intro g
    simp [polynomialCoordinate, Finset.mul_sum]
  rw [polynomialMetric, hsum]
  unfold metricJet
  apply Finset.sum_congr rfl
  intro a _
  rw [polynomialCoordinate_mul]
  apply Finset.sum_congr rfl
  intro t ht
  obtain ⟨h₁, h₂⟩ := metricSplit_order_le α (Finset.mem_antidiagonal.mp ht) i j
  simp [polynomialCoordinate_pderiv, jetCoord, h₁, h₂, polynomialMapJet, Function.uncurry]

/-- Every formal input jet has a polynomial realization whose metric gives
these output coordinates, including the derivatives of order exactly s. -/
theorem metricJet_taylorPolynomial {n q s : ℕ} (u : OrdinaryJet n q (s+1))
    (i j : Fin n) (α : JetIndex n s) :
    metricJet u i j α =
      polynomialCoordinate (polynomialMetric (taylorPolynomial u) i j) α.val := by
  have hu : polynomialMapJet (s+1) (taylorPolynomial u) = u := by
    funext a β
    exact polynomialCoordinate_taylorPolynomial u a β
  rw [← metricJet_polynomialMap, hu]

/-- Independent output variables of a symmetric metric jet, including the diagonal. -/
abbrev MetricVariable (n s : ℕ) := Sym2 (Fin n) × JetIndex n s

/-- The coordinate family indexed by unordered pairs, for use in algebraic dependence. -/
def metricJetFamily {n : ℕ} (q s : ℕ) :
    MetricVariable n s → MvPolynomial (JetVariable n q (s+1)) ℝ :=
  fun z => Sym2.lift ⟨fun i j => metricJetPoly q s i j z.2,
    fun i j => metricJetPoly_comm q s i j z.2⟩ z.1

@[simp] theorem metricJetFamily_mk {n : ℕ} (q s : ℕ) (i j : Fin n) (α : JetIndex n s) :
    metricJetFamily q s (Sym2.mk i j, α) = metricJetPoly q s i j α := rfl

theorem card_metricVariable (n s : ℕ) :
    Fintype.card (MetricVariable n s) = (n+1).choose 2 * (n+s).choose n := by
  simp [MetricVariable, Sym2.card, card_jetIndex]

end
end GenericRigidity.Jets
