# Graph derivative columns

Namespace GenericRigidity.Graph. Use unordered pairs (Selection k 2, equivalently i<j), with vertical label Vertical k := Selection k 2 ⊕ (Fin k ⊕ Fin k). Coordinate labels are Var k ⊕ Vertical k. Define verticalPolynomial using coefficient-one monomials of graphExponent, coordinatePolynomial using X in horizontal directions and verticalPolynomial in vertical ones. Targets are
```lean
hessian (p : Poly k) (i j : Var k) : ℝ := eval (fun _ => 1) (pderiv i (pderiv j p))
theorem verticalHessian_linearIndependent (k : ℕ) :
  LinearIndependent ℝ (fun v : Vertical k => hessian (verticalPolynomial v))
```
and linear independence of the combined first/second derivative columns of all graph coordinates at one. Rows of the symmetric Hessian can be evaluated on any ordered pair, so including both symmetric entries does not affect column independence. Planned elimination uses first the ordinary mixed pairs, then A-i, then B-i, with the horizontal X columns detected by gradients. Later target: identify the same span using diagonal and weighted constraints.
