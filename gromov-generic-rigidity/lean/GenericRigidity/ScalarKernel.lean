module

public import GenericRigidity.ScalarWeights
public import Mathlib.Data.Finset.Prod
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Int.Cast.Lemmas

public section

namespace GenericRigidity

/-- The eigenvalue of the mixed Euler terms on a monomial with `d` active
`x`-variables and exponents `a,b` on `A,B`. -/
def scalarGraphWeight (d a b : ℤ) : ℤ :=
  d * (d - 1) - a * d + a * b

theorem scalarGraphWeight_eq_zero_iff (d a b : ℤ)
    (ha : a = 0 ∨ a = 1) (hb : b = 0 ∨ b = 1) :
    scalarGraphWeight d a b = 0 ↔
      (a = 0 ∧ (d = 0 ∨ d = 1)) ∨
      (a = 1 ∧ b = 0 ∧ (d = 0 ∨ d = 2)) ∨
      (a = 1 ∧ b = 1 ∧ d = 1) := by
  rcases ha with rfl | rfl
  · simpa [scalarGraphWeight] using weight_zero d
  · rcases hb with rfl | rfl
    · simpa [scalarGraphWeight] using weight_one_zero d
    · simpa [scalarGraphWeight] using weight_one_one d

/-- The monomial `x^S A^a B^b`, with `k = n - 2` and no repeated variables. -/
structure SquarefreeGraphMonomial (k : ℕ) where
  xSupport : Finset (Fin k)
  a : Bool
  b : Bool

theorem SquarefreeGraphMonomial.card_xSupport_le {k : ℕ}
    (m : SquarefreeGraphMonomial k) : m.xSupport.card ≤ k := by
  simpa using Finset.card_le_univ m.xSupport

/-- Exactly the combinations of `d`, `a` and `b` attained by squarefree monomials. -/
theorem squarefreeGraphMonomial_exponents_iff {k d a b : ℕ} :
    (∃ m : SquarefreeGraphMonomial k, m.xSupport.card = d ∧ m.a.toNat = a ∧ m.b.toNat = b) ↔
      d ≤ k ∧ a ≤ 1 ∧ b ≤ 1 := by
  constructor
  · rintro ⟨⟨s, a', b'⟩, rfl, rfl, rfl⟩
    refine ⟨SquarefreeGraphMonomial.card_xSupport_le ⟨s, a', b'⟩, ?_, ?_⟩
    · change a'.toNat ≤ 1
      cases a' <;> decide
    · change b'.toNat ≤ 1
      cases b' <;> decide
  · rintro ⟨hd, ha, hb⟩
    obtain ⟨s, _, hs⟩ := Finset.exists_subset_card_eq
      (s := (Finset.univ : Finset (Fin k))) (by simpa only [Finset.card_fin] using hd)
    refine ⟨⟨s, decide (a = 1), decide (b = 1)⟩, hs, ?_, ?_⟩
    · rcases (show a = 0 ∨ a = 1 by omega) with rfl | rfl <;> rfl
    · rcases (show b = 0 ∨ b = 1 by omega) with rfl | rfl <;> rfl

/-- Count the active ordered distinct pairs of `x`-variables, subtract the
active `Ax_i` pairs and add the active `AB` pair. Each unordered `x_i x_j`
pair accounts for two ordered pairs. -/
def scalarMonomialWeight {k : ℕ} (m : SquarefreeGraphMonomial k) : ℤ :=
  (m.xSupport.offDiag.card : ℤ) - (m.a.toNat : ℤ) * m.xSupport.card +
    (m.a.toNat : ℤ) * m.b.toNat

theorem scalarMonomialWeight_eq_formula {k : ℕ} (m : SquarefreeGraphMonomial k) :
    scalarMonomialWeight m = scalarGraphWeight m.xSupport.card m.a.toNat m.b.toNat := by
  have h : m.xSupport.card ≤ m.xSupport.card * m.xSupport.card :=
    Nat.le_mul_self _
  unfold scalarMonomialWeight scalarGraphWeight
  rw [Finset.offDiag_card, Nat.cast_sub h, Nat.cast_mul]
  ring

/-- The constant, horizontal coordinates, and vertical coordinates of the
paper's graph, written as predicates on the support of a squarefree monomial. -/
def IsScalarGraphMonomial {k : ℕ} (m : SquarefreeGraphMonomial k) : Prop :=
  (m.a = false ∧
    (m.xSupport = ∅ ∨ ∃ i, m.xSupport = {i})) ∨
  (m.a = true ∧ m.b = false ∧
    (m.xSupport = ∅ ∨ ∃ i j, i ≠ j ∧ m.xSupport = {i, j})) ∨
  (m.a = true ∧ m.b = true ∧ ∃ i, m.xSupport = {i})

theorem scalarMonomialWeight_eq_zero_iff {k : ℕ} (m : SquarefreeGraphMonomial k) :
    scalarMonomialWeight m = 0 ↔ IsScalarGraphMonomial m := by
  obtain ⟨s, a, b⟩ := m
  cases a <;> cases b <;>
    simp only [scalarMonomialWeight_eq_formula, IsScalarGraphMonomial,
      Bool.toNat_false, Bool.toNat_true, Nat.cast_zero, Nat.cast_one,
      scalarGraphWeight, zero_mul, one_mul, sub_zero, add_zero,
      weight_zero, weight_one_zero, weight_one_one, Bool.false_eq_true,
      Bool.true_eq_false, and_false, false_and, true_and, or_false, false_or,
      Finset.card_eq_zero.symm, Finset.card_eq_one.symm, Finset.card_eq_two.symm] <;>
    omega

/-- The coefficient action of the mixed equation on the squarefree basis. -/
def scalarMixedCoefficient {k : ℕ} {R : Type*} [CommRing R]
    (c : SquarefreeGraphMonomial k → R) (m : SquarefreeGraphMonomial k) : R :=
  (scalarMonomialWeight m : R) * c m

/-- On squarefree coefficient arrays the mixed equation vanishes exactly when
all coefficients outside the constant and graph coordinates vanish. -/
theorem scalarMixedCoefficient_kernel {k : ℕ} {R : Type*} [CommRing R] [IsDomain R]
    [CharZero R] (c : SquarefreeGraphMonomial k → R) :
    scalarMixedCoefficient c = 0 ↔ ∀ m, ¬ IsScalarGraphMonomial m → c m = 0 := by
  constructor
  · intro h m hm
    have hz : scalarMixedCoefficient c m = 0 := congrFun h m
    rcases mul_eq_zero.mp hz with hw | hc
    · exact (hm ((scalarMonomialWeight_eq_zero_iff m).mp (Int.cast_eq_zero.mp hw))).elim
    · exact hc
  · intro h
    funext m
    by_cases hm : IsScalarGraphMonomial m
    · simp [scalarMixedCoefficient, (scalarMonomialWeight_eq_zero_iff m).mpr hm]
    · simp [scalarMixedCoefficient, h m hm]

end GenericRigidity
