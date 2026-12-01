# Symbol kernel and normal Hessian pencils

Owned source `lean/GenericRigidity/Local/SymbolKernel.lean`, namespace `GenericRigidity.LocalRigidity`. This is the linear algebra step immediately after the displayed pencil formula in Section 2 of the pinned article (TeX blob `00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1`). The generic determinant and coefficient-rank construction remains assigned upstream to the primary worker's `Local/PencilPolynomial.lean`. The frozen `GraphPencil.lean` at commit `6b48a4bf22553b5d2850da9a9f2e81b687981bb1` provides the explicit model pencil and its rank.

Throughout, `V` is a finite-dimensional real vector space, `W` is a real vector space, and `ι` indexes covector coordinates. For the manuscript application, take `V` to be independent symmetric entries. The ambient space of all ordered two-index arrays has a larger dimension when the source dimension is at least two. The rank condition below must be computed inside the symmetric space.

1. `pencil_eq_ker_of_symbol H A T hT hd hH hA` has conclusion `H ⊔ LinearMap.range A = LinearMap.ker T`. The inputs are an actual nonzero functional, `finrank ℝ (H ⊔ range A : Submodule ℝ V) + 1 = finrank ℝ V`, and separate annihilation of the elements of `H` and images `A η`.
2. `mem_pencils_on_principalOpen_of_symbol H A T p q hd hT hH hA hb` shows `∀ ξ, eval ξ (p*q) ≠ 0 → b ∈ H ⊔ range (A ξ)`. Pencil rank is needed on `D(p)`, symbol nonvanishing on `D(q)`. The same functional family annihilates `H`, the tangent images and `b`.
3. `mem_hessianSpace_of_polynomial_pencil_symbol H A T p q hp hq hd hT hH hA Δ hΔ hvan hb` proves `b ∈ H`. The polynomial `Δ : V → MvPolynomial ι ℝ` detects the coefficient kernel through `∀ c, Δ c = 0 → c ∈ H`, and `∀ ξ c, c ∈ H ⊔ range (A ξ) → eval ξ (Δ c) = 0`. Nonzero `p,q` suffice even if their originally provided nonvanishing witnesses differ. No coefficient rank transfer or construction of the good-jet locus is asserted here.

Mathlib supplies `Module.Dual.finrank_ker_add_one_of_ne_zero` and `Submodule.eq_of_le_of_finrank_eq`. The composition with the principal opens for the selected direction and with a coefficient-detecting polynomial is specific to this argument.
