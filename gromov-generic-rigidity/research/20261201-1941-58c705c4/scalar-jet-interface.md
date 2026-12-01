# Model graph finite-order scalar equations

Namespace GenericRigidity.ScalarModel, module GenericRigidity.ScalarJet.
```lean
def VanishesThrough (p : Poly k) (x : Var k → ℝ) (d : ℕ) : Prop :=
  ∀ l : List (Var k), l.length ≤ d → MvPolynomial.eval x (Jets.derivativeWord p l) = 0
theorem prolonged_scalar_equations_iff (U : Poly k) (x : Var k → ℝ)
    (hU : U.totalDegree ≤ k + 4) :
    ((∀ i, VanishesThrough (pderiv i (pderiv i U)) x (k + 2)) ∧
      VanishesThrough (operator U) x (k + 2)) ↔ U ∈ graphSpace k
```
Uses the ordinary worker’s polynomial_eq_zero_of_derivativeWord on arbitrary finite variable types. This is the Taylor polynomial representative version, with n=k+2 and D=k+4. Reduction of the rational elimination equations to the model equations and the rank transfer to general map jets are outside this statement.

The extension prolonged_scalar_solution_set identifies the entire set of degree-bounded polynomial representatives satisfying those equations with the underlying set of graphSpace k. It also proves that every element of graphSpace meets the degree cutoff.
