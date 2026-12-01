# Internal migration review of three scalar modules

Reviewed by the scalar_kernel subagent in session 20261201-1945-36fe445b. I checked the current file hashes, then reversed only the enumerated namespace substitutions on their raw bytes in memory. The resulting SHA256 hashes reproduced exactly the previously compiled source hashes. This review did not write any Lean source, cache, or historical audit file.

| Module in GenericRigidity/Algebra | Migrated SHA256 | Recovered pre-migration SHA256 |
| --- | --- | --- |
| ScalarModel.lean | 40a4986d2de6cc6b8696d514f25380a879b147e719c5f0298a9c74c1991fae48 | 57b22fb40fd7eb0b7d4cd706c987ea5c1919f4174b3754c784cb283780fd63b5 |
| ScalarDimension.lean | a4050fd0cb0c76c77284d592ade65f5148801ed914625820a6217961ca784fa2 | aae91997b4d4ea0b2db7e7256fff4b80af85863326d161607a136390acde0888 |
| FiniteJetKernel.lean | 132afd7529bba0e61438c9ed6dfc43c0f686642636e89bb850eb7c1cc02e3a76 | 13d3ad8b51f1dd463061e7b846e862c7bde45f4b803016ec6a91f4f5231dc0fc |

For the first two files I reversed exactly the opening and closing namespace lines, replacing GenericRigidity.Algebra.ScalarModel with GenericRigidity.ScalarModel on those lines. For the third file I reversed exactly the opening and closing namespace lines from GenericRigidity.Jets.Ordinary to GenericRigidity.Jets, plus the scalar-reference prefix GenericRigidity.Algebra.ScalarModel. to ScalarModel. No import lines were changed by these operations.

I reread the migrated residual definition, coordinate projection identity, kernel equivalence, and finrank theorem. The new full name is GenericRigidity.Jets.Ordinary.finrank_finiteGraphKernel. Its parameters remain (k : ℕ) and (c : Fin (k+2) → ℝ), and its result is Module.finrank ℝ (LinearMap.ker (finiteGraphResidual k c)) = (k+2)*(k+3)/2. The variable c is unrestricted; no condition on k or c has been introduced. The map retains both actual partial-word residual blocks on the unique jet representative, and the equivalence uses the newly qualified scalar solutionSpace. This covers the polynomial graph model at any center; the distinction from arbitrary smooth representative invariance and the generic eliminated-system theorem remains as in the frozen handoff.

Result: the migrated source changes are confined to the specified names. The coordinator owns compilation and axiom audits of the migrated aggregate; this review independently checked the source transformations and mathematical scope.
