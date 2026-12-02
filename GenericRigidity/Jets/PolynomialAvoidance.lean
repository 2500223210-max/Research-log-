module

public import GenericRigidity.Jets.TotalDerivative
public import GenericRigidity.Jets.PolynomialDescent
public import GenericRigidity.Exceptional.DenseNonvanishing

@[expose] public section

namespace GenericRigidity.Jets

open MvPolynomial Set
open scoped ContDiff Manifold

variable {n q s : ℕ}

/-- The closed critical jet set of two successive polynomials in the descent.
The surrounding finite-dimensional topology is the ordinary product topology
on real jet coordinates. -/
def closedCriticalJetSet (P Q : MvPolynomial (JetVariable n q s) ℝ) :
    Set (JetVariable n q (s + 1) → ℝ) :=
  closure {u |
    eval (u ∘ includeJetVariable (Nat.le_succ s)) P = 0 ∧
    eval (u ∘ includeJetVariable (Nat.le_succ s)) Q ≠ 0 ∧
    ∀ i : Fin n, eval u (totalDerivative i P) = 0}

theorem isClosed_closedCriticalJetSet (P Q : MvPolynomial (JetVariable n q s) ℝ) :
    IsClosed (closedCriticalJetSet P Q) := isClosed_closure

/-- For an actual smooth map, avoidance of a finite critical chain ending in a
nonzero constant makes the initial polynomial nonzero densely on each open set.
No total-derivative compatibility is left as a hypothesis. -/
theorem subset_closure_nonzero_of_jet_critical_chain
    (R : ℕ → MvPolynomial (JetVariable n q s) ℝ) (m : ℕ) (c : ℝ)
    (hc : c ≠ 0) (hend : R m = C c)
    {f : (Fin n → ℝ) → Fin q → ℝ} (hf : ContDiff ℝ ∞ f)
    {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    (havoid : ∀ j < m, ∀ x ∈ U,
      Function.uncurry (jetAt (s + 1) f x) ∉ closedCriticalJetSet (R j) (R (j + 1))) :
    U ⊆ closure (U ∩ {x | eval (Function.uncurry (jetAt s f x)) (R 0) ≠ 0}) := by
  apply Exceptional.subset_closure_nonzero_of_critical_chain
    (E := Fin n → ℝ) (m := m)
    (r := fun j x => eval (Function.uncurry (jetAt s f x)) (R j)) hU
    (by intro x hx; simpa only [hend, eval_C] using hc)
  intro j hj x hx hz hd
  by_contra hnext
  apply havoid j hj x hx
  apply subset_closure
  refine ⟨?_, ?_, ?_⟩
  · simpa only [jetAt_includeVariable] using hz
  · simpa only [jetAt_includeVariable] using hnext
  · intro i
    rw [totalDerivative_eq_fderiv_jetAt i (R j) hf x]
    rw [mfderiv_eq_fderiv] at hd
    have hv := congrArg (fun L =>
      NormedSpace.fromTangentSpace (𝕜 := ℝ) (eval (Function.uncurry (jetAt s f x)) (R j))
        (L ((NormedSpace.fromTangentSpace (𝕜 := ℝ) x).symm (Pi.single i 1)))) hd
    simpa using hv

/-- Every nonzero ordinary-jet polynomial supplies a finite family of explicitly
closed critical sets whose avoidance forces its nonzero locus to be dense.
This is a statement about each avoiding map, not a generic-avoidance theorem. -/
theorem exists_closed_critical_criterion
    (P : MvPolynomial (JetVariable n q s) ℝ) (hP : P ≠ 0) :
    ∃ (m : ℕ) (Z : Fin m → Set (JetVariable n q (s + 1) → ℝ)),
      m ≤ P.totalDegree ∧ (∀ j, IsClosed (Z j)) ∧
      ∀ (f : (Fin n → ℝ) → Fin q → ℝ), ContDiff ℝ ∞ f →
        ∀ (U : Set (Fin n → ℝ)), IsOpen U →
          (∀ j x, x ∈ U → Function.uncurry (jetAt (s + 1) f x) ∉ Z j) →
          U ⊆ closure (U ∩ {x | eval (Function.uncurry (jetAt s f x)) P ≠ 0}) := by
  obtain ⟨m, R, c, hm, hstart, hc, hend, _⟩ :=
    exists_polynomial_descent (fun v : JetVariable n q s => order v.2.val) P hP
  refine ⟨m, fun j => closedCriticalJetSet (R j) (R (j + 1)), hm,
    fun j => isClosed_closedCriticalJetSet _ _, ?_⟩
  intro f hf U hU havoid
  have h := subset_closure_nonzero_of_jet_critical_chain R m c hc hend hf hU
    (fun j hj x hx => havoid ⟨j, hj⟩ x hx)
  simpa only [hstart] using h

end GenericRigidity.Jets
