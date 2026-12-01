# Independent calculation of the weighted Hessian pencil

Manuscript version 98f2a08cd9771f65dffec2af562e912dc3ec6385, TeX blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1, Section 2 paragraph on normal Hessians at the all-ones point. Session 20261201-1946-459fdc10. Final module `GenericRigidity/Local/HessianPencil.lean` has Git blob 5fe4ff8ac90b47c1d3af9f25130f6fe3ead15bc6 and SHA-256 ed12cd32adbf319a9229d39f235d077754336cdf8bc0bb988f7d25f8879010a4.

Let w be any real symmetric array on a finite index set, with each index incident to a nonzero mixed weight. Define H by zero diagonal and vanishing of the double ordered weighted sum. For symmetric forms in the manuscript this last condition is precisely the unordered weighted equation, since diagonal entries vanish and every mixed pair contributes twice. The Lean theorem allows arbitrary input arrays. If b is symmetric, subtracting a symmetric product preserves symmetry of its witness h.

For a nonzero real multivariate polynomial p the theorem proves that an array b belongs to H if and only if for every ξ satisfying p(ξ) ≠ 0 it is a sum of an element of H and the symmetric product of ξ with some covector η. The latter η and the element of H may both depend on ξ. The reverse implication includes the full polynomial identity argument.

Write dᵢ=bᵢᵢ, S for the ordered weighted sum of b, and rᵢ(ξ)=∑ⱼ wᵢⱼ ξⱼ. From the decomposition at ξ one obtains dᵢ=ξᵢηᵢ and S=∑ᵢ ηᵢrᵢ(ξ), using the symmetry of w. Multiplying by ∏ᵢ ξᵢ gives the polynomial identity

```
S ∏ᵢ Xᵢ = ∑ᵢ dᵢ rᵢ(X) ∏ⱼ≠ᵢ Xⱼ .
```

If q is the difference, p q evaluates to zero at every real tuple: either p vanishes or the decomposition forces q to vanish. Polynomial extensionality over the infinite field ℝ gives p q=0 as a polynomial. Cancellation in the polynomial ring then gives q=0. The proof uses no Zariski-density assumption and divides by no coordinate.

Setting ξᵢ=0 and all other coordinates nonzero leaves only the term indexed by i on the right. Since the other coordinates have nonzero product, a nonzero dᵢ would force rᵢ(ξ)=0 for all such tuples. Choose j≠i with wᵢⱼ≠0. Changing ξⱼ from one to two while leaving every other coordinate except i equal to one changes rᵢ by wᵢⱼ. This contradiction gives dᵢ=0. Evaluation at the all-ones tuple finally gives S=0. This isolates the same coefficient as the Laurent-monomial argument, using coordinate specializations of the cleared identity.

The additional two-index corollary uses weights one on the single mixed pair. For a symmetric b, vanishing of its diagonal and of b₀₁+b₁₀ implies b=0. It covers the n=2 pencil where the manuscript has no vertical coordinates. Establishing that the graph component Hessians generate H at its model jet and transferring this property to arbitrary jets remain separate assertions.

## Scope and kernel checks

The coordinator's a0db9da main refresh reported unpublished graph/Hessian modules belonging to the 58c705c4 group. This is a separate independent derivation of the specified abstract weighted pencil; its originality relative to those unpublished modules is unknown. No graph files or model-identification declarations were changed.

Lean 4.36.0, mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Final `lake build GenericRigidity.Local.HessianPencil` exited 0, with 3045 jobs and 4.8 seconds reported for this module, without warnings. An external module-mode `lake env lean -j1` import probe ran `#print axioms` on the two definitions, the forward theorem, the equivalence, and the two-index corollary. All five reported precisely propext, Classical.choice and Quot.sound, exit 0. During elaboration the Euclidean field's infinitude was supplied directly by injectivity of the natural-number cast, and finite real arithmetic in the two-coordinate specialization was checked by numerical normalization.
