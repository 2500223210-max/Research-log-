# Scalar graph interface v1 (before implementation)
Namespace GenericRigidity.ScalarModel. Implicit parameter k : ℕ; Var k = Fin k ⊕ Bool, with x i = Sum.inl i, A = Sum.inr false, B = Sum.inr true. Poly k = MvPolynomial (Var k) ℝ. Exp k = Var k →₀ ℕ.
```lean
def L (p : Poly k) : Poly k
def degreeX (m : Exp k) : ℕ
def squarefree (m : Exp k) : Prop := ∀ v, m v ≤ 1
def weight (m : Exp k) : ℤ :=
  let d : ℤ := degreeX m
  d*(d-1) - (m A : ℤ)*d + (m A : ℤ)*(m B : ℤ)
def graphIndex (m : Exp k) : Prop :=
  (m A = 0 ∧ (degreeX m = 0 ∨ degreeX m = 1)) ∨
  (m A = 1 ∧ m B = 0 ∧ (degreeX m = 0 ∨ degreeX m = 2)) ∨
  (m A = 1 ∧ m B = 1 ∧ degreeX m = 1)
theorem L_monomial (m : Exp k) (r : ℝ) (h : squarefree m) :
  L (MvPolynomial.monomial m r) = MvPolynomial.monomial m ((weight m : ℝ)*r)
theorem weight_eq_zero_iff (m : Exp k) (h : squarefree m) :
  weight m = 0 ↔ graphIndex m
theorem kernel_iff (p : Poly k) (h : ∀ m ∈ p.support, squarefree m) :
  L p = 0 ↔ ∀ m ∈ p.support, graphIndex m
```
Use ordered distinct pairs once, equivalent to twice the unordered sum by commuting formal derivatives. Dependencies Mathlib.Algebra.MvPolynomial.PDeriv, Mathlib.Data.Real.Basic and GenericRigidity.ScalarWeights. No implication to prolonged arbitrary jets is assumed.

## Additive v2 (after v1 compiled)
```lean
theorem diagonal_iff (p : Poly k) :
  (∀ v, pderiv v (pderiv v p) = 0) ↔ ∀ m ∈ p.support, squarefree m
theorem graph_system_iff (p : Poly k) :
  ((∀ v, pderiv v (pderiv v p) = 0) ∧ L p = 0) ↔
    ∀ m ∈ p.support, squarefree m ∧ graphIndex m
```
Coefficients of the twice differentiated polynomial read off the coefficient
of m + single v 1 + single v 1 times two nonzero consecutive integers in ℝ.

## Additive v3 (after v2 compiled)
Let graphExponents : Set (Exp k) be {m | squarefree m ∧ graphIndex m} and
solutionSpace k = MvPolynomial.restrictSupport ℝ graphExponents. Establish
```lean
theorem L_eq_unordered (p : Poly k) :
  L p = 2 * (∑ i : Fin k, ∑ j ∈ Finset.univ.filter (i < ·), mixed (x i) (x j) p) -
    (∑ i : Fin k, mixed A (x i) p) + mixed A B p
theorem mem_solutionSpace (p : Poly k) :
  p ∈ solutionSpace k ↔ (∀ v, pderiv v (pderiv v p) = 0) ∧ L p = 0
theorem solutionSpace_eq_span (k : ℕ) :
  solutionSpace k = Submodule.span ℝ ((fun m => MvPolynomial.monomial m (1 : ℝ)) '' graphExponents)
instance (k : ℕ) : Module.Finite ℝ (solutionSpace k)
```
Reuse the monomial basis of restrictSupport in Mathlib.RingTheory.MvPolynomial.Basic.
