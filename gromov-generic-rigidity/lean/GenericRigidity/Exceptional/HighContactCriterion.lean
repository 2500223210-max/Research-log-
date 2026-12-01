module

public import GenericRigidity.Exceptional.CriticalComparison
public import Mathlib.Topology.Algebra.MvPolynomial

/-!
# Closed finite high-contact fibers

Repeated total derivatives are genuine source derivatives of a jet polynomial.
Consequently avoidance of any finite simultaneous-zero fiber of such derivatives
forces the original polynomial to be nonzero densely. No codimension bound is
asserted here: selection of derivative orders and a small-dimensional covering
of their simultaneous zero set are separate algebraic obligations.
-/

@[expose] public section

namespace GenericRigidity.Exceptional.HighContact

open Set Filter MvPolynomial
open GenericRigidity.Jets
open scoped ContDiff Topology

variable {n q s S : ℕ}

/-- Apply one fixed source-coordinate total derivative repeatedly, retaining
the actual increase of jet order at each step. -/
noncomputable def iteratedTotalDerivative (i : Fin n)
    (P : MvPolynomial (JetVariable n q s) ℝ) :
    (k : ℕ) → MvPolynomial (JetVariable n q (s + k)) ℝ
  | 0 => P
  | k + 1 => Jets.totalDerivative i (iteratedTotalDerivative i P k)

@[simp] theorem iteratedTotalDerivative_zero (i : Fin n)
    (P : MvPolynomial (JetVariable n q s) ℝ) :
    iteratedTotalDerivative i P 0 = P := rfl

@[simp] theorem iteratedTotalDerivative_succ (i : Fin n)
    (P : MvPolynomial (JetVariable n q s) ℝ) (k : ℕ) :
    iteratedTotalDerivative i P (k + 1) =
      Jets.totalDerivative i (iteratedTotalDerivative i P k) := rfl

/-- View one selected repeated derivative at the common ambient jet order. -/
noncomputable def liftedDerivative (i : Fin n)
    (P : MvPolynomial (JetVariable n q s) ℝ) (k : ℕ) (h : s + k ≤ S) :
    MvPolynomial (JetVariable n q S) ℝ :=
  rename (includeJetVariable h) (iteratedTotalDerivative i P k)

theorem eval_liftedDerivative_jetAt (i : Fin n)
    (P : MvPolynomial (JetVariable n q s) ℝ) (k : ℕ) (h : s + k ≤ S)
    (f : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) :
    eval (Function.uncurry (jetAt S f x)) (liftedDerivative i P k h) =
      eval (Function.uncurry (jetAt (s + k) f x)) (iteratedTotalDerivative i P k) := by
  simp only [liftedDerivative, eval_rename, jetAt_includeVariable]

/-- The closed fiber obtained by imposing finitely many selected contact
equations. Its ambient topology is the ordinary finite product topology. -/
noncomputable def badFiber {ι : Type*} (i : Fin n)
    (P : MvPolynomial (JetVariable n q s) ℝ) (orders : ι → ℕ)
    (h : ∀ j, s + orders j ≤ S) : Set (OrdinaryJet n q S) :=
  {u | ∀ j, eval (Function.uncurry u) (liftedDerivative i P (orders j) (h j)) = 0}

theorem isClosed_badFiber {ι : Type*} (i : Fin n)
    (P : MvPolynomial (JetVariable n q s) ℝ) (orders : ι → ℕ)
    (h : ∀ j, s + orders j ≤ S) : IsClosed (badFiber i P orders h) := by
  have hpack : Continuous (Function.uncurry : OrdinaryJet n q S → JetVariable n q S → ℝ) :=
    (packOrdinaryJet n q S).continuous
  change IsClosed {u : OrdinaryJet n q S | ∀ j,
    eval (Function.uncurry u) (liftedDerivative i P (orders j) (h j)) = 0}
  simp only [Set.ofPred_forall]
  exact isClosed_iInter fun j => isClosed_eq
    ((liftedDerivative i P (orders j) (h j)).continuous_eval.comp hpack)
    (continuous_const : Continuous (fun _ : OrdinaryJet n q S => (0 : ℝ)))

/-- Vanishing on an open source set propagates to every selected actual total
derivative. The coordinate representative is smooth only on that open set. -/
theorem eval_iteratedTotalDerivative_eq_zero_on
    (i : Fin n) (P : MvPolynomial (JetVariable n q s) ℝ)
    {f : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U)
    (hzero : ∀ x ∈ U, eval (Function.uncurry (jetAt s f x)) P = 0) :
    ∀ k, ∀ x ∈ U,
      eval (Function.uncurry (jetAt (s + k) f x)) (iteratedTotalDerivative i P k) = 0 := by
  intro k
  induction k with
  | zero => simpa using hzero
  | succ k ih =>
    intro x hx
    have he : (fun y => eval (Function.uncurry (jetAt (s + k) f y))
        (iteratedTotalDerivative i P k)) =ᶠ[𝓝 x] fun _ => (0 : ℝ) := by
      filter_upwards [hU.mem_nhds hx] with y hy
      exact ih y hy
    rw [iteratedTotalDerivative_succ, ← totalDerivative_eq_jets]
    exact (fderiv_eval_jetAt_single_on hU hf (iteratedTotalDerivative i P k) hx i).symm.trans
      (by rw [he.fderiv_eq]; simp)

/-- Avoiding the closed high-contact fiber makes the original jet polynomial
nonzero densely in the open source domain. No closure-stratification theorem
or assumption of global smoothness of a chart representative is used. -/
theorem subset_closure_nonzero_of_avoids_badFiber {ι : Type*}
    (i : Fin n) (P : MvPolynomial (JetVariable n q s) ℝ) (orders : ι → ℕ)
    (h : ∀ j, s + orders j ≤ S)
    {f : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U)
    (havoid : ∀ x ∈ U, jetAt S f x ∉ badFiber i P orders h) :
    U ⊆ closure (U ∩ {x | eval (Function.uncurry (jetAt s f x)) P ≠ 0}) := by
  intro x hx
  by_contra hnot
  let G := U ∩ {x | eval (Function.uncurry (jetAt s f x)) P ≠ 0}
  let V := U ∩ (closure G)ᶜ
  have hV : IsOpen V := hU.inter isClosed_closure.isOpen_compl
  have hxV : x ∈ V := ⟨hx, hnot⟩
  have hzero : ∀ y ∈ V, eval (Function.uncurry (jetAt s f y)) P = 0 := by
    intro y hy
    by_contra hne
    exact hy.2 (subset_closure ⟨hy.1, hne⟩)
  apply havoid x hx
  intro j
  rw [eval_liftedDerivative_jetAt]
  exact eval_iteratedTotalDerivative_eq_zero_on i P hV (hf.mono inter_subset_left)
    hzero (orders j) x hxV

end GenericRigidity.Exceptional.HighContact
