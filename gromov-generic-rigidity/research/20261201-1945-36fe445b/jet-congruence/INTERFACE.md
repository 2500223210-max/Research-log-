# Stage 3 interface, before implementation

Fixed input e31ed878fe9fcc406a344d02ff1ff1c6155f3de1. New source Jets/JetCongruence.lean, namespace GenericRigidity.Jets.Ordinary. Pinned Lean 4.36.0/mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842; fixed paper complete finite-kernel paragraph and product-rule row-equivalence prerequisite read.

`SameDerivatives (s : ℕ) (c : Fin n → ℝ) (f g : (Fin n → ℝ) → ℝ) : Prop := ∀ w : List (Fin n), w.length ≤ s → partialWord w f c = partialWord w g c`.

Expected checked lemmas: reflexivity/symmetry/transitivity, restriction to smaller s, equality at the point, shift under coordinatePartial lowering s by one, and addition, negation/subtraction and multiplication of globally smooth functions. The multiplication conclusion takes two SameDerivatives assumptions; arbitrary variable coefficients follow by taking one pair equal. Smoothness is stated explicitly and is not smuggled into the relation definition.

Prerequisites supplied by the separately owned SmoothCoordinates module: `coordinatePartial_eq_fderiv (i : Fin n) (f : (Fin n → ℝ) → ℝ) (x : Fin n → ℝ) (hf : DifferentiableAt ℝ f x)` and `contDiff_coordinatePartial (i : Fin n) (hf : ContDiff ℝ ∞ f)`. Product/add rules will use genuine mathlib derivative laws. This first interface is for global smooth coordinate functions; a local-germ variant is a further bridge if needed. No imported assertion of residual equality or final rigidity.
