# Polynomial determination at one point

GenericRigidity.Jets.PolynomialDetermination, namespace GenericRigidity.Jets. For an arbitrary finite type ι the following public signatures use real coefficients. Derivatives act successively from the head of the list.

```lean
noncomputable def derivativeWord {ι : Type*} (P : MvPolynomial ι ℝ) :
    List ι → MvPolynomial ι ℝ
theorem polynomial_eq_zero_of_derivativeWord {ι : Type*} [Fintype ι]
    (P : MvPolynomial ι ℝ) (x : ι → ℝ) (d : ℕ) (hP : P.totalDegree ≤ d)
    (h : ∀ l : List ι, l.length ≤ d → MvPolynomial.eval x (derivativeWord P l) = 0) :
    P = 0
```
