# Normal projection and recovery of ordinary derivatives

New owned module `GenericRigidity.Jets.NormalHessian` depending on frozen GramHessian. For J with q rows and n columns, let N=I−J(JᵀJ)⁻¹Jᵀ. Prove Nᵀ=N, NJ=0, JᵀN=0, and N²=N when det(JᵀJ)≠0. At x let H_F be the span, in functions on Sym2(Fin n), of the q residual Hessian arrays from GramHessian for the components of F. Exact target:
```lean
theorem exists_ordinary_matching_of_residual_mem {F : (Fin n → ℝ) → Fin q → ℝ}
    {u : (Fin n → ℝ) → ℝ} {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    {x : Fin n → ℝ} (hx : x ∈ U) (hF : ContDiffOn ℝ ∞ F U) (hu : ContDiffOn ℝ ∞ u U)
    (hinj : Function.Injective (fderiv ℝ F x))
    (hmem : scalarResidual F u x ∈ componentHessianSpan F x) :
    ∃ a : Fin q → ℝ, (∀ i, coordDeriv i u x = (coordinateJacobian F x).col i ⬝ᵥ a) ∧
      (∀ i j, coordDeriv j (coordDeriv i u) x = secondDerivativeVector F x i j ⬝ᵥ a)
```
The desired coefficient is the canonical tangent gradient lift plus the projection of coefficients expressing the residual in H_F. The subspace rank is ≤q−n by the n-dimensional tangent image in the kernel of the coefficient contraction. No full Levi-Civita library or global assumptions.
