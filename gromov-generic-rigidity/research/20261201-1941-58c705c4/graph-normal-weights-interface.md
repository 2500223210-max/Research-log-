# Fixed Euclidean normals modeling polynomial Hessian rows

Let (e : \operatorname{Var}(k)\simeq\operatorname{Fin}(n)), (τ : (\operatorname{Var}(k)\oplus\operatorname{Vertical}(k))\simeq\operatorname{Fin}(q)), and (ν : \operatorname{Vertical}(k)\simeq\operatorname{Fin}(r)). The following contract is in GenericRigidity.Graph.
```lean
modelNormalWeights (τ : (Var k ⊕ Vertical k) ≃ Fin q) (ν : Vertical k ≃ Fin r)
  (a : Fin r) (j : Fin q) : ℝ

theorem modelPencilBasis_eq_weighted_residual (e : Var k ≃ Fin n)
  (τ : (Var k ⊕ Vertical k) ≃ Fin q) (ν : Vertical k ≃ Fin r) (a : Fin r) :
  modelPencilBasis e ν a =
    ∑ j, modelNormalWeights τ ν a j •
      Jets.scalarResidual (modelMap e τ) (fun z => modelMap e τ z j) 1
```
The weights are coordinate components of the explicit constant ambient normal vector normalParam 1 (Pi.single (ν.symm a) 1). Its row annihilates the genuine model Jacobian at one. Its action on the normal projector therefore equals itself. Pairing with the ordinary Hessian reproduces the modelPencilBasis. Combining this identity with NormalPolynomial gives the parameter polynomial at the numerical graph two-jet (up to multiplication by its nonzero Gram determinant). The modelMap has injective Fréchet derivative at every point because its first n components are the source coordinates.
