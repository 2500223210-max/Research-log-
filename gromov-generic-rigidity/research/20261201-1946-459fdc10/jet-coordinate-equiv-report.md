# Published coordinate-jet APIs

Session 20261201-1946-459fdc10. The manuscript input is 98f2a08cd9771f65dffec2af562e912dc3ec6385, TeX blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1, Section 1 ordinary jet coordinates and Section 2 use of the degree-bounded Taylor polynomial. Final bridge source `GenericRigidity/Local/JetCoordinateEquiv.lean` has Git blob 7bca50a93f03ada6069cffe5e8b681bb0a281a41 and SHA-256 bdf0aa0c4b99fdccf344c4041a6d5272075ab8e6103fb31ca3805df8214a2237.

| Source | Revision | Git blob | SHA-256 |
| --- | --- | --- | --- |
| Jets/Basic.lean | 87df046f42e62460684752d3eba177b4ca66ab14 | a3f92886e01930d941024dcdd94ed2e1181cb58d | 5ac0e949d951df8ddaca4106d2e6ba0a78734262e4849e5f918c2a936d48c784 |
| Jets/Taylor.lean | 87df046f42e62460684752d3eba177b4ca66ab14 | 9cccd070cd09b31dce4a2196c78b13b85812469a | 4cda605b7e02760300a656421ad946fabe39da91468c813db3735298928fe4c1 |
| Jets/Ordinary.lean | 9d26a4e | 37a7f08d7838531001e02b42a16f01e1d01c742d | 71bb0d7d8a114e13c123da1ac6b02095f4048d5bf44d5854c4599ada148b306a |

Both index types use multiplicities of the finite set of coordinate directions. `ordinaryIndexEquiv` sends an ordinary bounded tuple to its existing finitely supported exponent. The Finsupp sum over support equals the finite sum over all directions, so the bound is preserved in both directions. Inverses follow by pointwise extensionality. `ordinaryJetEquiv` reindexes the derivative arguments contravariantly while fixing each target coordinate. The operation is additive and real linear; evaluation at each pair of output indices is a composition of input evaluation maps, which proves continuity in both directions.

The factorial normalizations agree by reduction, including the convention for the zero multiindex. The two finite sums defining the Taylor polynomials are equal after reindexing their monomials. Applying the published primary Taylor realization theorem then recovers the reindexed data from the alternative polynomial evaluated as a real map. Every declaration allows n=0, q=0 and s=0. No transport of a smooth genericity condition or of an unrelated polynomial differential operator is asserted.

The two published source trees were loaded byte-for-byte into an isolated overlay, retaining the shared Lean 4.36.0 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. The three upstream modules compiled in 4473 jobs. The new named module build completed in 4475 jobs, taking 2.0 seconds for the new module, with no warnings. Direct source elaboration exited 0. An importing module checked all six exported definitions and theorems with `#print axioms`, recording exactly propext, Classical.choice and Quot.sound. It also instantiated the polynomial realization at n=0, q=1 and s=0. These tests exited 0. No upstream source or existing jet type was edited. Full branch integration is coordinated separately.

After the coordinator merged both branches without changing the dependency blobs, the
actual shared checkout at 13559c5 ran the named module build (4475 jobs, 1.5 seconds
for this module), a fresh direct `lake env lean -j1` source check and the six-declaration
`-j1` import audit including the n=0 example. All exited 0, with the same axioms.
