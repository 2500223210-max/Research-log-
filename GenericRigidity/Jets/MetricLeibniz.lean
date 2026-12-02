module

public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Data.Fin.Tuple.Basic
public import Mathlib.Data.Nat.Choose.Sum
public import Mathlib.RingTheory.Derivation.Basic
public import Lean.Elab.Tactic.Omega

public section

/-!
# The ordinary-derivative metric jet formula

The coefficient for a split `β + γ = α` is the product of the coordinatewise binomial
coefficients. The nested finite sums in `splitSum` enumerate these splits coordinate by
coordinate. The formula accepts an ordinary derivative array indexed by a multi-index
and a target coordinate. It also applies to coordinate derivations on an algebra.
-/

open scoped BigOperators

namespace GenericRigidity.Jets.Leibniz

/-- The multi-index Leibniz sum, formed by splitting each coordinate order. -/
def splitSum {A : Type*} [AddCommMonoid A] :
    {n : ℕ} → (α : Fin n → ℕ) → ((Fin n → ℕ) → (Fin n → ℕ) → A) → A
  | 0, α, term => term α α
  | n + 1, α, term =>
      ∑ k ∈ Finset.range (α 0 + 1),
        (α 0).choose k •
          splitSum (fun j : Fin n => α j.succ)
            (fun β γ => term (Fin.cons k β) (Fin.cons (α 0 - k) γ))

theorem map_splitSum {A B : Type*} [AddCommMonoid A] [AddCommMonoid B]
    (f : A →+ B) {n : ℕ} (α : Fin n → ℕ) (term : (Fin n → ℕ) → (Fin n → ℕ) → A) :
    f (splitSum α term) = splitSum α (fun β γ => f (term β γ)) := by
  induction n with
  | zero => rfl
  | succ n ih =>
      simp only [splitSum, map_sum, map_nsmul, ih]

/-- The ordinary `α` derivative of the `ij` metric coefficient in jet coordinates. The
input array is indexed by derivative order and target component. -/
def metricJet {A : Type*} [Semiring A] {n q : ℕ}
    (jet : (Fin n → ℕ) → Fin q → A) (α : Fin n → ℕ) (i j : Fin n) : A :=
  ∑ a : Fin q, splitSum α fun β γ =>
    jet (fun k => β k + if k = i then 1 else 0) a *
    jet (fun k => γ k + if k = j then 1 else 0) a

/-- A polynomial in ordinary map-jet coordinates giving one metric-jet coordinate. -/
noncomputable def metricJetPolynomial (R : Type*) [CommSemiring R] {n q : ℕ}
    (α : Fin n → ℕ) (i j : Fin n) : MvPolynomial ((Fin n → ℕ) × Fin q) R :=
  metricJet (fun β a => MvPolynomial.X (β, a)) α i j

theorem eval_metricJetPolynomial {R : Type*} [CommSemiring R] {n q : ℕ}
    (jet : (Fin n → ℕ) → Fin q → R) (α : Fin n → ℕ) (i j : Fin n) :
    MvPolynomial.eval (fun x => jet x.1 x.2) (metricJetPolynomial R (q := q) α i j) =
      metricJet jet α i j := by
  let eval := MvPolynomial.eval (fun x : (Fin n → ℕ) × Fin q => jet x.1 x.2)
  change eval (metricJetPolynomial R α i j) = metricJet jet α i j
  unfold metricJetPolynomial metricJet
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro a _
  change eval.toAddMonoidHom (splitSum α _) = _
  rw [map_splitSum]
  apply congrArg (splitSum α)
  funext β γ
  change eval (MvPolynomial.X _ * MvPolynomial.X _) = _
  simp [eval]

section Derivations

variable {R A : Type*} [CommSemiring R] [CommSemiring A] [Algebra R A]

private def derivationPower (D : Derivation R A A) : ℕ → A →+ A
  | 0 => AddMonoidHom.id A
  | m + 1 => D.toLinearMap.toAddMonoidHom.comp (derivationPower D m)

private theorem derivationPower_succ (D : Derivation R A A) (m : ℕ) (a : A) :
    derivationPower D (m + 1) a = D (derivationPower D m a) :=
  rfl

private theorem derivationPower_mul (D : Derivation R A A) (m : ℕ) (a b : A) :
    derivationPower D m (a * b) =
      ∑ k ∈ Finset.range (m + 1),
        m.choose k • (derivationPower D k a * derivationPower D (m - k) b) := by
  induction m with
  | zero => simp [derivationPower]
  | succ m ih =>
      rw [derivationPower_succ, ih, map_sum]
      simp only [map_nsmul, D.leibniz, smul_eq_mul, nsmul_add, Finset.sum_add_distrib]
      rw [Finset.sum_choose_succ_nsmul
        (fun k l => derivationPower D k a * derivationPower D l b) m]
      congr 1
      · apply Finset.sum_congr rfl
        intro k hk
        have hk' := Finset.mem_range.mp hk
        rw [show m + 1 - k = m - k + 1 by omega, derivationPower_succ]
      · apply Finset.sum_congr rfl
        intro k _
        rw [derivationPower_succ, mul_comm]

/-- Apply each coordinate derivation as many times as specified by the multi-index.
Coordinates are applied in increasing order. -/
def coordinateDerivatives :
    {n : ℕ} → (Fin n → Derivation R A A) → (Fin n → ℕ) → A →+ A
  | 0, _, _ => AddMonoidHom.id A
  | n + 1, D, α =>
      (coordinateDerivatives (fun j : Fin n => D j.succ) (fun j => α j.succ)).comp
        (derivationPower (D 0) (α 0))

private theorem coordinateDerivatives_succ {n : ℕ} (D : Fin (n + 1) → Derivation R A A)
    (α : Fin (n + 1) → ℕ) (a : A) :
    coordinateDerivatives D α a =
      coordinateDerivatives (fun j : Fin n => D j.succ) (fun j => α j.succ)
        (derivationPower (D 0) (α 0) a) :=
  rfl

/-- Iterated Leibniz for iterated coordinate derivations. -/
theorem coordinateDerivatives_mul {n : ℕ} (D : Fin n → Derivation R A A)
    (α : Fin n → ℕ) (a b : A) :
    coordinateDerivatives D α (a * b) =
      splitSum α (fun β γ => coordinateDerivatives D β a * coordinateDerivatives D γ b) := by
  induction n generalizing a b with
  | zero => rfl
  | succ n ih =>
      rw [coordinateDerivatives_succ, derivationPower_mul]
      simp only [map_sum, map_nsmul, ih, splitSum, coordinateDerivatives_succ,
        Fin.cons_zero, Fin.cons_succ]

/-- The metric coefficient for two coordinate directions, differentiated by `α`.
The two families supply the first partial derivatives of the map in those directions. -/
theorem coordinateDerivatives_metric_eq {n q : ℕ} (D : Fin n → Derivation R A A)
    (α : Fin n → ℕ) (first second : Fin q → A) :
    coordinateDerivatives D α (∑ a : Fin q, first a * second a) =
      ∑ a : Fin q, splitSum α
        (fun β γ => coordinateDerivatives D β (first a) * coordinateDerivatives D γ (second a)) := by
  simp only [map_sum, coordinateDerivatives_mul]

/-- Identify the algebraic metric calculation with the metric polynomial once the ordinary
derivatives of the first-partial families are read from the same map-jet array. -/
theorem coordinateDerivatives_inducedMetric_eq {n q : ℕ} (D : Fin n → Derivation R A A)
    (α : Fin n → ℕ) (f : Fin q → A) (jet : (Fin n → ℕ) → Fin q → A)
    (hjet : ∀ (β : Fin n → ℕ) (i : Fin n) (a : Fin q),
      coordinateDerivatives D β (D i (f a)) =
        jet (fun k => β k + if k = i then 1 else 0) a)
    (i j : Fin n) :
    coordinateDerivatives D α (∑ a : Fin q, D i (f a) * D j (f a)) =
      metricJet jet α i j := by
  rw [coordinateDerivatives_metric_eq (first := fun a => D i (f a))
    (second := fun a => D j (f a))]
  simp only [hjet, metricJet]

end Derivations

end GenericRigidity.Jets.Leibniz
