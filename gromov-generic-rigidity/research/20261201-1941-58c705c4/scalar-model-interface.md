# Scalar model interface

Namespace `GenericRigidity.ScalarModel`. Index ordinary coordinates by `Fin k` and the distinguished coordinates by `Bool`, using `Var k := Fin k ⊕ Bool`, with false for A and true for B. Let `Poly k := MvPolynomial (Var k) ℝ` and `Exp k := Var k →₀ ℕ`. For a multiaffine exponent, the ordinary degree counts its ordinary variables. The predicates are
```lean
Squarefree (m : Exp k) := ∀ i, m i ≤ 1
Multiaffine (p : Poly k) := ∀ m, p.coeff m ≠ 0 → Squarefree m
GraphMode (m : Exp k) : Prop
operator (p : Poly k) : Poly k
theorem operator_eq_zero_iff (p : Poly k) (hp : Multiaffine p) :
    operator p = 0 ↔ ∀ m, p.coeff m ≠ 0 → GraphMode m
```
GraphMode uses the three (A exponent, B exponent, ordinary degree) cases stated in the paper. The operator uses Euler operators on distinct coordinates, with an ordered-pair sum counting each mixed derivative twice. Core result is the explicit coefficient formula; smooth and prolonged equations are separate.

Final extension: graphExponent : GraphIndex k → Exp k is injective and indexes exactly the allowed exponents. graphSpace k is the real polynomial submodule supported on its range. scalar_equations_iff_mem_graphSpace identifies joint polynomial solutions with its elements. graphSpace_eq_span identifies it with the span of the corresponding coefficient-one monomials. graphSpace_finrank_eq_metric_count gives Module.finrank ℝ (graphSpace k) = (k+2)*(k+3)/2.
