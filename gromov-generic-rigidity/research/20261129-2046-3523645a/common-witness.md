# One graph certifies both generic algebraic inputs

Session 20261129-2046-3523645a. This is a refinement of the proof assembly, conditional on the finite scalar-kernel calculation in `nested.md` (blob `6519e491fd8ecf458b2a258b945d3ab54afe9be4`). It gives the rational symbol rank needed for the unchanged §3 at that same example. The elementary finite-covector result in `symbol.md` remains a separate stronger statement about specified samples.

Let n≥3, e=binom(n,2), p=n+e, 1≤r<e and q=n+r. Use the degree-two and degree-three squarefree monomial graph in `nested.md` for any chosen r members of its list. At the all-ones point its Hessian space H consists of zero-diagonal matrices and is annihilated by the edge weights
\[
 w_{1i}=a_i,\qquad w_{ij}=-a_i-a_j\ (2\le i<j\le n),\qquad
 a_2=-1,\quad a_i=1\ (3\le i\le n).
\]
The form of the weights follows by summing on each chosen pair or triple. Each vertex is incident to at least one nonzero weight: the star at vertex 1 has every entry nonzero.

Here is an elementary symbol lemma for any space H of zero-diagonal forms with one annihilating family of edge weights having this incidence property. Let ξ=(ξ_1,…,ξ_n) consist of algebraically independent indeterminates and work over their real rational function field. Use D(ξ)={ξvᵗ+vξᵗ}. The diagonal map on D(ξ) is injective, so the rank of H+D(ξ) is r+n. Suppose a *constant* symmetric matrix b lies in H+D(ξ) over this field. Its diagonal gives v_i=b_{ii}/(2ξ_i). Pairing off-diagonal entries with the annihilating weights yields the Laurent polynomial identity
\[
 2\sum_{i<j}w_{ij}b_{ij}
   =\sum_{i\ne j}w_{ij}b_{ii}\,\xi_j/\xi_i,
\]
where weights are symmetric in their indices. The nonconstant Laurent monomials ξ_j/ξ_i have distinct exponent vectors indexed by ordered pairs i≠j. Thus every w_{ij}b_{ii} vanishes. The incident nonzero weight at each i gives b_{ii}=0 for all i, so v=0. Membership of the constant b in the scalar extension of H implies b∈H over the original field, by resolving in any real basis extended from H. This argument also applies after replacing the real ground field by the complex numbers. Hence every extra constant form outside H increases the rational rank by one.

For completeness the two rank conditions transfer together by polynomial minors, without uniform choices depending on a prospective partner. In a chart take a matrix of r independent columns for the graph Hessians, each a vector in the p-dimensional symmetric-matrix space. Append n columns for D(ξ), obtaining M(ξ). Some q-row minor of M(ξ) has a nonzero polynomial coefficient at the explicit graph. For a column b, collect every coefficient in ξ of all (q+1)-row maximal minors of [M(ξ) | b] into a linear map L from the p-dimensional b-space. Its entries are polynomial in the graph Hessians. The Hessian span is always in its kernel. At the witness, since M has generic rank q, vanishing of all these coefficients means exactly rational membership; the previous paragraph therefore gives rank L=p−r. Nonvanishing of its corresponding minor and of the chosen coefficient for M persists on a nonempty open. Combined with the scalar-operator minor from `nested.md`, their product is nonzero at this very graph. This works in graph coordinates at a marked point; finite inverse projection jets give the same dense open conclusion on immersion charts as in `assembly.md`. Ambient coordinates normal to the tangent at the point and the graph's vertical directions identify by an isomorphism, so they yield the same subspace of scalar forms on that tangent space.

Thus the two algebraic properties needed on either side of the partner-span exclusion have a single witness of polynomial degree at most three. Its graph does not by this calculation certify the exclusion of all transverse partners; that projection and dimension estimate still come from §3 of the fixed proof. In particular the order n+2 is for the scalar kernel only.
