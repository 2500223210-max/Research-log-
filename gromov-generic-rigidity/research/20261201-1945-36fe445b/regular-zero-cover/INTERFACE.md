# Finite regular-piece cover of a polynomial zero set

After reading the complete GenericRigidity.Jets.PolynomialDescent and Exceptional.PolynomialDescent modules, use the latter's published exists_polynomial_descent, applied with constant component and level, because it already handles arbitrary variable universes and records membership of the actual chosen variable in the preceding polynomial's support. No new induction on degree is needed.

Namespace GenericRigidity.Exceptional.RegularZeroCover, A=MvPolynomial σ ℝ.
* exists_regular_zero_cover (P : A) (hP : P ≠ 0) : ∃ m ≤ P.totalDegree, ∃ (R : ℕ → A) (i : Fin m → σ), R 0 = P ∧ (∃ a : ℝ, a ≠ 0 ∧ R m = C a) ∧ (∀ j : Fin m, i j ∈ (R j).vars ∧ R (j.val+1) = pderiv (i j) (R j)) ∧ {x | eval x P = 0} ⊆ ⋃ j : Fin m, {x | eval x (R j) = 0 ∧ eval x (pderiv (i j) (R j)) ≠ 0}.
* zeroSet_eq_empty_of_isEmpty [IsEmpty σ] (P : A) (hP : P ≠ 0) : {x : σ → ℝ | eval x P = 0} = ∅.

For each zero x use the first nonzero evaluation in its finite descent chain, known to exist by the terminal nonzero constant, and take its predecessor. Directions come from the descent proof. This is coverage by regular pieces of successive polynomials; generally a piece may contain points outside the zero set of the original polynomial. No Hausdorff dimension or closure assertion. No existing path was found in published refs or overlapping registration.
