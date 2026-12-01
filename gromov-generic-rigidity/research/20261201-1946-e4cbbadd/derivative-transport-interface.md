# Affine-germ derivative transport

In namespace GenericRigidity.Gluing, for maps f : E → F, g : E → G, Q : F →L[ℝ] G, b : G, let h : g =ᶠ[𝓝 x] fun y => Q (f y) + b. Export fderiv_of_eventually_affine (hf : DifferentiableAt ℝ f x) h as equality of linear maps fderiv ℝ g x = Q.comp (fderiv ℝ f x). Export secondFDeriv_apply_of_eventually_affine (hf : ContDiffAt ℝ 2 f x) h v w as equality of directional second derivatives. Export contDiffAt_firstColumn and contDiffAt_secondColumn with (hf : ContDiffAt ℝ 3 f x) and fixed directions. The pointwise formulation applies on open chart domains.
