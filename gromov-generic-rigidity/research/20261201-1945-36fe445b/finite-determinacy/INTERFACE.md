# Finite determinacy interface

All new statements use namespace GenericRigidity.Jets. Input Ordinary.lean SHA256 3da70b958f9edbeac16d38dc81af3ce312585c93dc3609f6659648706a793fb7 is frozen.
```lean
def translatePolynomial (c : σ → ℝ) : MvPolynomial σ ℝ →ₐ[ℝ] MvPolynomial σ ℝ
theorem eval_translatePolynomial (p : MvPolynomial σ ℝ) (c x : σ → ℝ) :
  MvPolynomial.eval x (translatePolynomial c p) = MvPolynomial.eval (x + c) p
theorem totalDegree_translatePolynomial (p : MvPolynomial σ ℝ) (c : σ → ℝ) :
  (translatePolynomial c p).totalDegree = p.totalDegree
theorem eq_zero_of_partialWord_zero (p : MvPolynomial (Fin n) ℝ) (s : ℕ)
    (c : Fin n → ℝ) (hd : p.totalDegree ≤ s)
    (h : ∀ α : MultiIndex n s, partialWord (directions α) (fun x => MvPolynomial.eval x p) c = 0) :
    p = 0
```
Use monomial expansion to bound degree after translation, cancellation of translation to get equality, and the factorial-weighted coefficient formula at the origin. Aim also to identify the translated Taylor polynomial with the arbitrary input. No claim about graph operator commuting with translation, smooth nonpolynomial detection, or generic rank transfer.

## Graph specialization v2

Additional prerequisites are the frozen ScalarModel.lean at 57b22fb40fd7eb0b7d4cd706c987ea5c1919f4174b3754c784cb283780fd63b5 and real polynomial basic degree estimates. Use `graphCoordinates k : ScalarModel.Var k ≃ Fin (k+2)` preserving the horizontal indices, then A, B. For a polynomial in these graph variables `graphResidualVanishes c s p` means that the actual function obtained by evaluating its reindexed polynomial has all actual derivatives of order at most s zero at c. The target equivalence, for total degree U ≤ k+4, is
```lean
((∀ v, graphResidualVanishes c (k+2) (pderiv v (pderiv v U))) ∧
 graphResidualVanishes c (k+2) (ScalarModel.L U)) ↔ U ∈ ScalarModel.solutionSpace k
```
Use the bounded-degree determination theorem twice, first on the diagonal residuals, then on L after multiaffinity has reduced the degree of U. Applies at all c including the all-ones point, with U in the original polynomial variables.

The representative bridge is packaged by `scalarJetEquiv (n s) c : OrdinaryJet n 1 s ≃ {p : MvPolynomial (Fin n) ℝ // p.totalDegree ≤ s}` and graph-variable `graphJetEquiv (k s) c`, using actual derivative evaluation for the inverse. These are equivalences of types. Linearity is not part of their public type.
