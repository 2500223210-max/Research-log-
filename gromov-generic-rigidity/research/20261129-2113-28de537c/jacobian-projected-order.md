# Improved relation-order count from a top stress in each projected system

Author derivation, pending independent review; base 3384830. Fixed ordinary immersion jets Rⁿ→Rᑫ, n<q=n+r<p, M≥max(n,4). Write d_m=binom(n+m−1,n−1) and C_m=binom(n+m,n). In the projected-identity construction of principal-relations.md every coordinate projection to q+1 metric components admits a nontrivial polynomial relation through order M whenever

    (n−M/n)d_M − d_(M−n) < q(q+1)/2.

The bound is sufficient. It applies to arbitrary r in the stated interval, including projections which could already have much simpler identities. It improves on the unprojected parameter count by allowing an additional kernel in the *selected* metric entries. No such estimate is required for the existence proof.

Normalize on a dense Gram chart based on q independent first and second derivative vectors, including the n first derivatives. Such a chart exists since n+binom(n+1,2)>q; the q specified independent anchors may be realized by prescribing these derivatives. Through order M−1 express all scalar products in the Gram matrix of the anchors and pairings of every remaining vector with those anchors, via the inverse anchor Gram. This takes q(C_(M−1)−1)−q(q−1)/2 scalar parameters. Prescribe the tangential part of the map derivatives of order M by their n d_M pairings with tangent columns. These parameters determine all metric terms of order below M; every remaining parameter acts only on metric order M. This stage leaves the normal degree M coefficients and the tangential degree M+1 coefficients free. Either a fixed orthonormal normal frame or a rational normal frame in the anchor chart works, since its choice makes only an invertible change of the free normal variables.

In the remaining projected order-M affine equation, a triangular change of the tangential order-M+1 variables gives the linear image

    π( sym∂ v_(M+1) + Σ h_a b^a_M ),

where h_a are scalar normal Hessians and subscripts denote homogeneous polynomial degree. Indeed ∂(⟨∂a₂,b_M⟩) absorbs the normal derivative term leaving the Hessian of a₂ paired with b_M, by the product rule of 2000/proof.md §3. A linear source change and tangent normalization may be made for this pointwise rank calculation, transporting the fixed projection as a linear map. The actual rank bound obtained is valid before that change.

Form the (q+1)×q matrix over R[ξ] with constant columns πh_a and linear columns π(ξ⊙e_i). Some nonzero homogeneous polynomial row c(ξ) of degree e≤n annihilates it. To see this, select a maximal rationally independent column subset and a corresponding nonzero square minor, append any unused row, and use the signed maximal minors on these rows as a left syzygy, zero outside them. Each minor has degree exactly the number of chosen linear columns when nonzero, at most n, and annihilation extends to all columns by rational linear dependence. Rank zero allows any constant row. For the factorial pairing this c is a conormal of the projected homogeneous map, and every multiple of c by a homogeneous polynomial of degree M−e is another such conormal. The independent space of these multiples has dimension d_(M−e)≥d_(M−n). Thus the projected top rank is at most (q+1)d_M−d_(M−n).

To count image parameters, on a maximal-rank pivot chart of the top affine matrix one needs only the indicated number of coefficients in the pivot-column span, in addition to the previously prescribed lower parameters. With Gram or graph coordinates this is a rational parameter count; alternatively the smooth rank theorem and characteristic-zero Jacobian criterion yield the same dimension. The rational count on a dense chart suffices since after substituting polynomial raw jets every resulting polynomial identity extends everywhere. Subtracting the target dimension (q+1)C_M gives

    −C_(M−1) + n d_M − d_(M−n) − q(q+1)/2.

Since C_(M−1)=(M/n)d_M this is the stated threshold. In the ternary case at M=7 the first two terms of the displayed criterion (n−M/n)d_M−d_(M−n) equal 24−15=9, below both relevant Gram numbers 10 and 15 for q=4 and 5. Thus the order-seven existence in (3,5) can be obtained without classifying ternary pencil factors, and through this argument all five-coordinate projections in (3,4) also have relations of order at most seven. The separate order-six lower bound in jacobian-ternary-elementary.md concerns the full metric map only for (3,5).
