# Derivative frames interface

Namespace `GenericRigidity.Gluing`. Real normed spaces. For fixed continuous linear maps F : P →L[ℝ] E and G : P →L[ℝ] H, define `frameMap F G : E →L[ℝ] H := G.comp F.inverse`. The hypothesis F.IsInvertible identifies the selected derivative columns with a basis, and gives the identity (frameMap F G).comp F = G and uniqueness for any linear operator with these columns. On varying frames, `contDiffAt_frameMap` takes ContDiffAt of F,G and pointwise invertibility at the basepoint, with P complete. Overlap and norm identities follow from equalities on a dense good set, using continuous fields and good-point frame equations. The paper supplies basis charts from full rank and supplies column equations by differentiating local motions. Neither fact is silently assumed to hold away from the good set.

## Implemented strongest interface

`exists_frameMap_of_spanning_on` takes an arbitrary index type ι, a real charted source M modelled by I, real finite-dimensional normed targets E,H, an open U containing x, families f : ι → M → E and g : ι → M → H of class Cⁿ on U, and span ℝ (range (i ↦ f i x)) = ⊤. It returns an operator field A : M → E →L[ℝ] H such that at every y in some neighborhood of x both assertions hold:

1. A is Cⁿ at y.
2. For every continuous linear Q : E →L[ℝ] H, if ∀ i, Q (f i y) = g i y, then A y = Q.

The selected finite independent subfamily and preservation of its invertibility on the neighborhood are proved internally. The global-domain specialization `exists_frameMap_of_spanning` drops U and its hypotheses. The Cⁿ order ranges over `WithTop ℕ∞`, including C¹. The local uniqueness conclusion remains usable when a local Euclidean motion exists only on a dense subset.

Additional declarations (all in GenericRigidity.Gluing):
* `frameMap_comp`, `frameMap_eq_of_comp`, `frameMap_eq_of_columns`: invertible-column reconstruction and uniqueness, also available for maps between different real normed spaces.
* `contDiffAt_frameMap`, `contMDiffAt_frameMap`: varying invertible frames with complete parameter space P, Euclidean and manifold sources respectively.
* `contMDiffAt_constrL`: Cⁿ assembly of operators from Cⁿ columns indexed by a finite basis.
* `frameMap_overlap`: continuous fields reconstructed from two frames on an overlap coincide when each dense good point admits one common intertwiner. The basis domains may differ.
* `comp_eq_of_dense`: the equation Q(x) ∘ A(x) = B(x) propagates from a dense set for three continuous operator fields.
* `norm_eq_of_dense`, `orthogonalOfDense`, `orthogonalOfDense_apply`: continuous norm-preserving-on-good fields preserve norms everywhere, and a finite-dimensional endomorphism thus becomes a linear isometric equivalence with the original pointwise action.
