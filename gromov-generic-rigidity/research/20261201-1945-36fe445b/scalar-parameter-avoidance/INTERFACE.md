# Scalar second-order parameter avoidance on an open domain

No same path or scalar parameter-density assignment found in local remote branch registry scans. Generic ParametricAvoidance supplies the dimension comparison for a differentiable image; ScalarCriticalJet supplies the exact selected order-one/two slots. We add only the actual scalar order-two instantiation using an open chart and actual perturbations.

Namespace GenericRigidity.Jets.ScalarParameterAvoidance. Write E=Fin n→ℝ, A=Jets.OrdinaryJet n 1 2, vec f x (_:Fin 1)=f x.
* constantSlot (n : ℕ) : ℝ →ₗ[ℝ] A, supported only on exponent zero.
* range_constantSlot (n) : LinearMap.range (constantSlot n) = ScalarCriticalJet.critical n 2.
* parameterDimension_gt (hn : 2 ≤ n) : n+1 < Module.finrank ℝ A.
* badChart (f : E → ℝ) (p : ℝ × E) : A := Ordinary.solveParameter 2 (vec f) (constantSlot n p.1,p.2).
* badParameters_eq_image (U open) (f smooth on U) : {a | ∃ x∈U, jetAt 2 (vec f + parameterPolynomial a) x ∈ critical n 2} = badChart f '' (Set.univ ×ˢ U).
* dense_nonzero_derivative (hn : 2 ≤ n) (hU : IsOpen U) (f : E → ℝ) (hf : ContDiffOn ℝ ∞ f U) : Dense {a : A | ∀ x∈U, ∃ j : Selected n 2, jetAt 2 (vec f + parameterPolynomial a) x 0 j.val ≠ 0}.

The chart bad family has one scalar value parameter plus n source coordinates; the entire parameter has choose(n+2,n) dimensions. No global smooth extension assumed on a possibly noncompact U. The conclusion concerns the ordinary Euclidean parameter space, not genericity in a Whitney mapping space.
