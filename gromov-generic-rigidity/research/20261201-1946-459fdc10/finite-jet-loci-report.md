# Simultaneous finite-order jet conditions

The checked module `lean/GenericRigidity/Local/FiniteJetLoci.lean` has Git blob `7a24865fe56acf23ddfb9268088bb23eba7815c5` and SHA-256 `2ef26c8ac3b5eb3e0dceadd5f7b48c39d0748f0a1595d2e65f480e5e982d7ac8`. It was built in the actual shared checkout after merge `5a283de27f68bc9d7a198c6d4be0f814e38da655`. The proof uses the published primary truncation blob `95ebcc64f6ec7be5eadf7f570b49946ad04d8340`, Whitney Taylor-translation blob `78233f9fb803837854336b751761a1775a15a19e`, and the previously verified same-space polynomial product argument `50fc0eb62bef92cc1b66e4dea4c7faa190289666`. No foreign file was modified.

Each lifted polynomial is nonzero because the variable inclusion is injective: a derivative coordinate keeps both its target component and its exact derivative multi-index. The common product in the real polynomial ring is nonzero whenever each original factor is nonzero. Evaluation after renaming composes the jet assignment with that coordinate inclusion. At a marked map jet this is exactly truncation, so the common product equals the product of the individual lower-order evaluations without assuming regularity of the map.

The shared polynomial function extensionality argument finds a single algebraic ordinary jet avoiding all lifted zero sets. Taylor translation realizes this jet at the prescribed mark by the inverse translation of its Taylor coefficients. Every component of the resulting map is a globally smooth ordinary polynomial. For the separate-witness endpoint, each factor may be sampled at its own function and point. The proof only uses these data to establish that factor's formal nonvanishing. It imposes all restrictions on the final Taylor realization simultaneously.

The named single-threaded build `lake build GenericRigidity.Local.FiniteJetLoci` completed successfully, 4919 jobs, without diagnostics. The public module import audit at `finite-jet-loci-audit-459fdc10.lean` checked all six signatures and their axioms. Every declaration uses only `propext`, `Classical.choice`, and `Quot.sound`. The final `lake env lean -j1` run exited zero without diagnostics. The audit instantiated these edge cases:

- With no factors and zero source/target dimensions at order zero, the product is one.
- With orders zero and one, use the value variable for the first polynomial and that variable minus one for the second. The constant one map at zero and the zero map at seven give separate witnesses. The theorem yields a single smooth Taylor polynomial satisfying both conditions at any chosen real mark.

The first implementation emitted an unused-variable warning for a private one-factor lemma. Its section now explicitly omits finiteness of the family for that one-factor proof. No placeholder or extra axiom is present.

This proves the finite product step in Section 3. The hypotheses that the particular immersion, symbol, pencil, pivot and kernel factors are nonzero remain individual geometric obligations. Combined realization at one marked point gives no mapping-space density, and its use with a fixed map on a manifold requires the chartwise good-jet and avoidance arguments elsewhere.
