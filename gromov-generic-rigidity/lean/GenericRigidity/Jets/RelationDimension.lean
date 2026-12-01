module

public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.RingTheory.AlgebraicIndependent.TranscendenceBasis
public import Mathlib.Tactic.Ring

public section

/-!
# Polynomial relations from the jet dimension count

For a source with `N` components and a target with `p` components, the target
jet has more coordinates at sufficiently large order. A family of polynomial
coordinates with this size imbalance satisfies an algebraic relation.
-/

namespace GenericRigidity

/-- The order bound from the metric-jet dimension count. The source uses one
additional derivative, while the target has more components. -/
theorem jet_dimension_lt (n N p K : ℕ) (hNp : N < p) (hK : n * N < K + 1) :
    N * (n + K + 1).choose n < p * (n + K).choose n := by
  have hchoose := Nat.choose_mul_succ_eq (n + K) n
  rw [show n + K + 1 - n = K + 1 by omega] at hchoose
  have hpos : 0 < (n + K).choose n := Nat.choose_pos (by omega)
  have hmul : N * (n + K + 1) < p * (K + 1) := by
    calc
      N * (n + K + 1) = N * (K + 1) + n * N := by ring
      _ < (N + 1) * (K + 1) := by
        rw [Nat.add_mul, Nat.one_mul]
        exact Nat.add_lt_add_left hK _
      _ ≤ p * (K + 1) := Nat.mul_le_mul_right _ hNp
  apply Nat.lt_of_mul_lt_mul_right (a := K + 1)
  calc
    (N * (n + K + 1).choose n) * (K + 1)
        = N * ((n + K).choose n * (n + K + 1)) := by
          rw [Nat.mul_assoc, hchoose]
    _ = (n + K).choose n * (N * (n + K + 1)) := by ring
    _ < (n + K).choose n * (p * (K + 1)) := Nat.mul_lt_mul_of_pos_left hmul hpos
    _ = (p * (n + K).choose n) * (K + 1) := by ring

/-- More polynomial coordinates than variables force a nonzero polynomial
relation over the coefficient domain. -/
theorem exists_polynomial_relation {R : Type*} [CommRing R] [IsDomain R]
    {a b : ℕ} (hab : a < b) (f : Fin b → MvPolynomial (Fin a) R) :
    ∃ P : MvPolynomial (Fin b) R, P ≠ 0 ∧ MvPolynomial.aeval f P = 0 := by
  by_contra! hn
  have hind : AlgebraicIndependent R f := (algebraicIndependent_iff).2 (by
    intro P hP
    by_contra hp
    exact hn P hp hP)
  have hcard := hind.lift_cardinalMk_le_trdeg
  rw [MvPolynomial.trdeg_of_isDomain] at hcard
  simp only [Cardinal.mk_fin, Cardinal.lift_natCast, Nat.cast_le] at hcard
  exact (not_le_of_gt hab) hcard

/-- A polynomial map with the dimensions of the metric jet map has a
nonzero relation whenever the order exceeds the dimension threshold. -/
theorem exists_jet_polynomial_relation {R : Type*} [CommRing R] [IsDomain R]
    (n N p K : ℕ) (hNp : N < p) (hK : n * N < K + 1)
    (f : Fin (p * (n + K).choose n) → MvPolynomial (Fin (N * (n + K + 1).choose n)) R) :
    ∃ P : MvPolynomial (Fin (p * (n + K).choose n)) R,
      P ≠ 0 ∧ MvPolynomial.aeval f P = 0 :=
  exists_polynomial_relation (jet_dimension_lt n N p K hNp hK) f

/-- For a sequence of polynomial jet maps, there is a least order at which
the coordinate polynomials satisfy a nonzero relation. -/
theorem exists_least_jet_polynomial_relation {R : Type*} [CommRing R] [IsDomain R]
    (n N p : ℕ) (hNp : N < p)
    (f : ∀ K : ℕ,
      Fin (p * (n + K).choose n) → MvPolynomial (Fin (N * (n + K + 1).choose n)) R) :
    ∃ K : ℕ,
      (∃ P : MvPolynomial (Fin (p * (n + K).choose n)) R,
        P ≠ 0 ∧ MvPolynomial.aeval (f K) P = 0) ∧
      ∀ j < K, ∀ P : MvPolynomial (Fin (p * (n + j).choose n)) R,
        MvPolynomial.aeval (f j) P = 0 → P = 0 := by
  classical
  let hasRelation (K : ℕ) := ∃ P : MvPolynomial (Fin (p * (n + K).choose n)) R,
    P ≠ 0 ∧ MvPolynomial.aeval (f K) P = 0
  have hex : ∃ K, hasRelation K :=
    ⟨n * N, exists_jet_polynomial_relation n N p (n * N) hNp (by omega) (f (n * N))⟩
  refine ⟨Nat.find hex, Nat.find_spec hex, ?_⟩
  intro j hj P hP
  by_contra hp
  exact (Nat.find_min hex hj) ⟨P, hp, hP⟩

end GenericRigidity




