# Highest-coordinate calculation for blueprint lem:bad

Worker in session `20261201-1946-e4cbbadd`. Source paper commit `98f2a08cd9771f65dffec2af562e912dc3ec6385`, TeX blob `00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1`, section “One motion on the whole source”, paragraph “Making the good points dense”. Branch base `b52eb4c8b694dd35e5acd546be7b85e9e52b7b56`. Lean 4.36.0, mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`.

## Scope and proof

The six public declarations in `GenericRigidity.Exceptional.PolynomialSymbol` use a field K and finite type ι. One can take K = ℝ and ι = Fin n for every source dimension n. No ambient target dimension, source manifold, map regularity, genericity, topology, comparison map, or motion occurs in this fiber calculation. The paper applies it for one component and N = n(n+1)/2 − 1. It holds for t = 0 and does not rely on a positive order, characteristic zero, or an immersion.

For A ≠ 0, polynomial multiplication by A is an injective linear operator M. Choose a linear left inverse L on the polynomial space via mathlib. Given prescribed changes yᵢ, let l(p) be the sum of yᵢ times the coefficient of zᵢ in p. Evaluate φ = l ∘ L on each monomial of coefficient 1 to obtain the coordinate array v. Expanding A zᵢ in monomials verifies that the i-th component of the contraction is φ(A zᵢ) = l(zᵢ) = yᵢ. For homogeneous support of degree t, projecting v to the degree-(t+1) block leaves each of those finitely many evaluations unchanged. A second proof cancels A and reads off the degree-one coefficients to prove injectivity in the coefficients of the linear form.

The full array, the array supported only in degree t+1 and the surjective map defined on the exact-degree subtype are all represented explicitly. No codimension, rank, or surjectivity hypothesis enters their proofs.

## Reproduction

From the project lean directory, with the pinned binaries on PATH, run `lake build GenericRigidity.Exceptional.PolynomialSymbol`. Final run succeeded without warnings (2737 jobs). Import the module in `lake env lean --stdin` and run `#print axioms` on each name in namespace `GenericRigidity.Exceptional`:

- `symbolContraction`
- `symbol_mul_linearForm_injective`
- `symbolContraction_surjective`
- `exists_order_succ_variation`
- `orderSymbolContraction`
- `orderSymbolContraction_surjective`

All six print precisely `[propext, Classical.choice, Quot.sound]`. SHA-256 of the checked source: `9958d9a6f56c99cad96d8a32cd12a376e51215df1543be0f60d8da4fe7665d10`. This is author-checked Lean evidence, pending independent statement review.

## Failed attempts and next entry

A blanket simp after expanding A rewrote the finite monomial sum back to A and left scalar factors trapped under multiplication. The proof now transports `A.as_sum` by multiplication, invokes `Finset.sum_mul`, then proves each summand equality with `smul_monomial` and `monomial_add_single`. Lean initially left the scalar endomorphism of a zero-extension map metavariable unresolved. Giving that map its explicit K-linear type fixed the problem.

Next, in the shared ordinary-jet interface of session `20261201-1941-58c705c4`, derive the total derivative change formula from the jet calculus. At a regular point of the chosen chain set A's coefficient at β to the value of ∂R_j/∂u_β for |β|=t and zero elsewhere. Use the selected nonzero coefficient to get A ≠ 0. Identify the top-order differential block with `orderSymbolContraction A (t + 1)` and show these variations preserve R_j. This gives the n total-derivative directions. The remaining R_j direction must come from a lower coordinate. The smooth regular-level-set theorem, the closure/dimension and stratification results for semialgebraic sets, the rank-deficient locus, the avoidance chain, and the global topology/transversality arguments require separate formalization. No claim of completing lem:bad or generic metric rigidity follows from this module.

For ι = Fin n, a finite number n of equations is involved. Since the degree-(t+1) block maps onto Kⁿ, its image has dimension n and its kernel has codimension n by the first isomorphism theorem. These are linear-algebra consequences of the checked surjectivity; finrank formulas have not been exported here. Once the jet calculus identifies the full differential and the lower coordinate giving dR_j ≠ 0, its combined image contains {0} × Kⁿ and a vector with nonzero first component. The combined differential then has rank n+1. Passing from this pointwise rank to dimension statements for a level set and its closure is a separate argument.
