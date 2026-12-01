# Weighted Hessian pencil in the model

At the all-ones point of the explicit polynomial graph, use finite coordinate
indices ι, a symmetric real matrix of weights w, and the space of forms whose
diagonal entries and weighted off-diagonal sum vanish. `weightedHessianSpace`
uses the double ordered sum, which counts each unordered pair twice for
symmetric forms with zero diagonal.

`hessianPencilMember w b ξ` is the actual decomposition of the form b as an
element of that space plus the symmetric product of ξ with some covector η.
`weightedHessianSpace_of_pencil_on_principalOpen` assumes membership for every
ξ with p(ξ) ≠ 0 for a single nonzero polynomial p, and that each index occurs
in some nonzero off-diagonal weight. It concludes b belongs to the weighted
Hessian space. This statement allows arbitrary finite index sets, including
the two-coordinate case. The explicit graph's vertical components and the
passing of the model rank to arbitrary jets belong to separate modules.

Coordination update at main a0db9da: the coordinator reports unpublished model graph
and Hessian modules on the 58c705c4 group's branch. This work now serves as an
independent calculation of the abstract weighted intersection in its own module.
It does not claim ownership of model graph geometry, its kernel, or their files.
