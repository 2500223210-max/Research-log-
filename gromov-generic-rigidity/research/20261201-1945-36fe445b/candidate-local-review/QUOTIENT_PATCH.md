# Pinned, isolated repair of the localization quotient theorem

The proposed patch applies to candidate aa6ab8886b787f918e81f3fd9cf4bbb1be43c164, file Exceptional/LocalizedJetCoordinates.lean, Git blob 7fa5e11947be92b9cbde93bc9da61c69ce53fcc1, SHA256 d28087023a6c75e24626e5080bde333de412ac52ccd633a50c26a118c256e941. The resulting file's Git blob is c9a72da56ed9c9285e31e0c26e565f6ef51df01f, SHA256 28e6a016a4712fdab0e218d3781b6ba0db7d45e7dc436806c77b225646d1a069. All six original imports, the preceding three theorems, the public theorem name, binders and result remain unchanged. No new assumption or instance is necessary.

The original statement alone elaborates at default settings in a separate diagnostic. The CI timeout points at the declaration as a whole; it does not pinpoint an individual rewrite. A coarse specialization with tactic apply reproduced a WHNF timeout at the default cap. A separate direct proof with a fully typed quotient-map let, fully typed surjectivity and vanishing facts, and explicit target type passed. This supports the diagnosis that unification at the concrete nested quotient is needlessly expensive. It does not establish one unique expensive expression in the old proof.

The smaller published proposal uses the ordinary-jets agent's two-helper version of the same approach. First prove the ring-generation conclusion generically for a surjective map to an abstract algebra killing the original ideal. Separately package the composition of the two quotient maps, its surjectivity and its vanishing on the first ideal over any commutative real algebra. Explicitly rewrite the inner quotient map at I. The final specialization uses the resulting abstract map and the image ideal membership theorem. Both helper declarations are private. Both custom elaborator options were removed.

Verification compiled an isolated file under the full original module name, with Lean 4.36.0 and read-only mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. A second Lean process imported that exact olean, instantiated the original dependent statement for arbitrary V,M,J,P and audited its exported theorem. The equivalent command sequence from the overlay root was:

```sh
lean -j1 -o GenericRigidity/Exceptional/LocalizedJetCoordinates.olean GenericRigidity/Exceptional/LocalizedJetCoordinates.lean
lean -j1 QuotientConsumer.lean
```

Both exited 0. The only compiler warning was the existing deprecated import Mathlib.Data.Real.Basic. The consumer's axiom check returned exactly propext, Classical.choice and Quot.sound. No candidate repository module was edited or built. This proves the patch fixes the documented declaration in isolation. CriticalJetClosure, the final assembly and joint integration with primary still require owner validation.
