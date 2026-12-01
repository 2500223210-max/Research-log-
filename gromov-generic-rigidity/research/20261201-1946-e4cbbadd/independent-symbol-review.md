# Independent review of the highest-order symbol block

Check type: `analytic_local`. Review target: `GenericRigidity/Exceptional/PolynomialSymbol.lean`, SHA-256 `9958d9a6f56c99cad96d8a32cd12a376e51215df1543be0f60d8da4fe7665d10`, Git blob `3b3e77946ecd422e5e630b3d68fdfe417b679a25`. I independently calculated both hashes, compared the six declarations and the author's interface/report with “Making the good points dense” at paper revision `98f2a08cd9771f65dffec2af562e912dc3ec6385`, TeX blob `00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1`, and ran the pinned module build (2737 jobs, success). An importing Lean process independently printed only `propext`, `Classical.choice`, `Quot.sound` for the exact-block surjectivity theorem.

**Finding.** The coefficient contraction, hypotheses and exact-degree surjectivity correctly implement the linear algebra in the displayed variation formula, conditional on identification of the jet differential with this block. In ordinary coordinates u_β = ∂^β u, differentiating gives ∂ᵢ u_β = u_{β+eᵢ}. Thus the coefficient of v_{β+eᵢ} is exactly ∂R_j/∂u_β with no multiplicity. Under Taylor-coefficient normalization u_β = ∂^β u/β!, a factor βᵢ+1 would appear. The Lean formula sums over the support of A, equivalently all degree-t multi-indices with zero coefficients omitted. The released map has domain functions on the subtype γ.degree = t+1. Its surjectivity quantifies over every output vector and extends inputs by zero away from this subtype. Distinct equations can use the same γ, as they must for symmetric derivatives.

**Proof check.** Nonzero A acts injectively on the entire polynomial vector space over a field because the polynomial ring has no zero divisors. The extension of an inverse from the image to a linear map L on the whole space uses a vector-space complement (choice) and requires no finite-dimensional assumption. The proof never equates the infinite polynomial space with its algebraic dual and never presumes that injectivity implies surjectivity there. For l extracting the degree-one coefficients with weights yᵢ, φ=l∘L satisfies φ(A Xᵢ)=yᵢ. Evaluating φ on monomials and then restricting to the exact degree block is valid since every exponent accessed has degree t+1. No infinite sum or topology is used.

**Edge cases and scope.** For zero variables the output space has dimension zero. A nonzero homogeneous A then necessarily has t=0, and the empty degree-one array suffices. For t=0 and arbitrary n, A is a nonzero scalar and each i-th output is A times its own degree-one coordinate. Over finite as well as infinite fields the argument concerns formal polynomials; injectivity does not rely on evaluation as functions or on analytic differentiation. In positive characteristic the existence of a nonzero partial derivative for every nonconstant input polynomial can fail (for example X^p). That separate step of the manuscript uses real coefficients and is absent from this field-general algebra theorem.

**Rank versus geometry.** For ι = Fin n exact-block surjectivity gives rank n. The equation R_j=0 supplies the (n+1)-st differential direction only after showing its differential is zero on the chosen highest block, and nonzero in a lower coordinate at the point under consideration. Given those facts, subtract a highest-block variation to eliminate the n unwanted derivative components of that lower direction. Turning this combined submersion into codimension n+1 requires a regular-level argument; passing to the closure and genericity requires more. None of these conclusions is contained in the module.

I typechecked the following image-rank corollary independently, using the pinned module and Mathlib.LinearAlgebra.Dimension.Finrank and .Constructions. It only records the linear image dimension and requires no finite instance for the exact-degree index subtype.

```lean
open GenericRigidity.Exceptional
open MvPolynomial
variable {ι K : Type*} [Field K] [Fintype ι] {A : MvPolynomial ι K} {t : ℕ}
example (hA : A ≠ 0) (ht : ∀ β ∈ A.support, β.degree = t) :
    Module.finrank K (LinearMap.range (orderSymbolContraction A (t + 1))) =
      Fintype.card ι := by
  rw [LinearMap.range_eq_top.mpr (orderSymbolContraction_surjective hA ht)]
  simp
```

The reviewed module is unchanged. The claim reviewed is this local algebraic block alone. The manuscript's jet differential, semialgebraic dimension arguments, global gluing and final general-rigidity statement are outside this review.
