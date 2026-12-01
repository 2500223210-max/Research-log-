# Fixed-graph elimination, signature freeze v1

Namespace GenericRigidity.Algebra.ModelElimination. This is a specialized paper endpoint for the explicit graph in the existing Algebra.GraphGeometry / Jets.Ordinary types. The coordinator has assigned the general-jet pipeline to 58c. No new generic jet representation or alternative rank theorem is proposed.

Write W k := Component k → ℝ, R k := (Var k ⊕ Unit) → ℝ, the outputs indexed diagonals v and AB. Let z : Var k → ℝ, c : GraphDomain k. Matrix field and vanishing notation come from the staged MatrixVanishing module.
```lean
def splitRows (k : ℕ) : GraphGeometry.Data k ≃ₗ[ℝ] W k × R k
def selected (z : Var k → ℝ) : W k →ₗ[ℝ] W k
def remaining (z : Var k → ℝ) : W k →ₗ[ℝ] R k
def selectedEquiv (z : Var k → ℝ) (hz : ∀ i, z i ≠ 0) : W k ≃ₗ[ℝ] W k
def eliminated (z : Var k → ℝ) : GraphGeometry.Data k →ₗ[ℝ] R k
def raw (z : Var k → ℝ) : GraphGeometry.Data k →ₗ[ℝ] R k
```
splitRows selects all first derivatives plus ij, Bi and Ai Hessian rows. On the nonzero coordinate locus eliminated z is exactly RowElimination.eliminate (selectedEquiv z hz) (remaining z) composed with splitRows; use zero outside that locus to obtain a total function without assigning it geometric meaning there.
```lean
theorem raw_eq_scaled_eliminated (z : Var k → ℝ) (hz : ∀ i, z i ≠ 0) (t : GraphGeometry.Data k) :
    raw z t = Sum.elim (fun i => eliminated z t (.inl i)) (fun _ => (z A*z B)*eliminated z t (.inr ()))
def eliminatedPolynomial (p : Poly k) (c : GraphDomain k) : R k :=
    eliminated (c ∘ graphCoordinates k) (packedDerivativeAt (c ∘ graphCoordinates k) p)
theorem eliminatedJetKernel_eq (k : ℕ) :
    {J | VanishesThrough (k+2) (fun _ => 1)
      (eliminatedPolynomial (graphJetRepresentative k (k+4) (fun _ => 1) J))} =
    (LinearMap.ker (finiteGraphResidual k (fun _ => 1)) : Set (OrdinaryJet (k+2) 1 (k+4)))
```
A possible generalization to an arbitrary center with all coordinates nonzero is compatible with this all-ones specialization. The derivative rows of any polynomial are the genuine graph-coordinate partial derivatives by the frozen GraphGeometry comparison. The analytic factor is a variable diagonal matrix with weights 1 for pure rows and 1/(AB) for the last row; smoothness only near the marked point is needed. No inference equating transformed raw arrays coefficientwise.

## Additive endpoint after actual analytic bridge
Expose eliminatedJetKernel as the submodule with carrier the canonical representative's prolonged E_F vanishing. Use Submodule.copy with the proved carrier equality, so its elements are definitionally the real eliminated-row solutions and its vector operations are inherited from ordinary jets. Prove equality with LinearMap.ker of finiteGraphResidual and hence finrank n(n+1)/2. Also prove eliminatedSmooth_vanishes_iff_on for any scalar u smooth on an open neighborhood of ones by actual graph-coordinate derivatives and the same invertible row change. No additional hypotheses on selected-block differentiability.
