# Smooth scalar jets and the model equations

Module GenericRigidity.ScalarSmoothJet. Use the explicit variable enumeration e : ScalarModel.Var k ≃ Fin (k+2) so the existing smooth coordinate-derivative API applies. A polynomial P in the model's variables represents the actual smooth function z ↦ eval (z ∘ e) P on the standard real coordinate space.

```lean
namespace GenericRigidity.Jets
theorem exists_polynomial_matchThrough_on {n : ℕ} {f : (Fin n → ℝ) → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hf : ContDiffOn ℝ ∞ f U) (d : ℕ) :
    ∃ P : MvPolynomial (Fin n) ℝ, P.totalDegree ≤ d ∧
      MatchThrough d f (fun z => MvPolynomial.eval z P) x x
end GenericRigidity.Jets
```

For e as above, the diagonal smooth equations are coordDeriv (e i) (coordDeriv (e i) f); the other smooth equation is the signed sum of double Euler derivatives with coefficients z (e i). The target equivalence relates their order-(k+2) vanishing at x to existence of P ∈ graphSpace k matching f through k+4 at x. It is local in the source and uses no rank assumptions or unproved identification with E_F.

The implementation uses the general form e : Var k ≃ Fin n; such an equivalence fixes n=k+2. It consumes Graph.weighted and Graph.eval_operator from the established GraphConstraints module. The actual scalar operator is defined directly with the weighted ordinary Hessian, using the Euler expression only through the existing polynomial identity.

```lean
ScalarModel.smooth_prolonged_scalar_equations_iff (e : Var k ≃ Fin n)
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    {f : (Fin n → ℝ) → ℝ} (hf : ContDiffOn ℝ ∞ f U) :
    ((∀ i, VanishesToOrder (k+2) (smoothHessian e f i i) x) ∧
      VanishesToOrder (k+2) (smoothOperator e f) x) ↔
      ∃ P ∈ graphSpace k, MatchThrough (k+4) f (chartEval e P) x x
```
