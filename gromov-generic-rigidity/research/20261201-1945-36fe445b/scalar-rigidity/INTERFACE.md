# Scalar target, regular locus and global motion

Namespace GenericRigidity. E is a real normed space; M a boundaryless smooth manifold modeled on E. For f : C∞(M,ℝ), hspan is the exact FrameFields hypothesis ∀ p, span ℝ (range (fun d : E ⊕ E × E => directionalColumn d ((f : M→ℝ) ∘ (chartAt E p).symm) (chartAt E p p))) = ⊤.

* dense_scalar_regular_of_spanning_derivatives (f) (hspan) : Dense {x : M | mvfderiv 𝓘(ℝ,E) f x ≠ 0}. No connectedness or compactness requirement.
* scalar_motion_of_spanning_derivatives [PreconnectedSpace M] (f g : C∞(M,ℝ)) (hfg : pullbackMetric f = pullbackMetric g) (hspan) : ∃ (Q : ℝ ≃ₗᵢ[ℝ] ℝ) (b : ℝ), ∀ x, g x = Q (f x) + b.

The local motion dependency agreed with its owner is Local.ScalarManifold.local_signed_motion f g hfg x hx, returning ε,b, ε=1 ∨ ε=−1, and eventual affine equality. Apply the dense and spanning derivative theorem from the frozen FrameFields. No Nonempty or CompactSpace assumption. The spanning condition remains an explicit hypothesis and the target is ℝ alone.
