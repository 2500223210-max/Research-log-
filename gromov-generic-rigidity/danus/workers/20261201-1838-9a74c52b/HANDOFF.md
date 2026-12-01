# Lean infrastructure smoke test — completed

Tested commit: `488f34132a2d25d28c7e4d8325e3ac0728a2522e`. [Actions run 46630894332](https://github.com/2500223210-max/Research-log-/actions/runs/46630894332), [job log](https://github.com/2500223210-max/Research-log-/actions/runs/46630894332/job/142584824578). GitHub reported success. Run started 2026-12-01 10:52:23 UTC; final update 10:53:38 UTC.

- Lean v4.36.0, Lake 5.0.0-src+611c117; mathlib revision fc4f59e577feb1a4956671bc04ac18aaaf8cd842 and pinned dependencies materialized.
- 828 requested mathlib cache files downloaded and decompressed.
- `lake build`: Build completed successfully (1674 jobs).
- `#print axioms GenericRigiditySmoke.binomial_square`: [propext, Classical.choice, Quot.sound].
- `tests/Rejected.lean:4:2: error: Type mismatch`: True.intro has type True, expected False. Exit 1 confirmed.
- Connector successfully wrote the workflow, triggered the job on push, queried status and retrieved decoded logs.

Nonblocking warnings: deprecated import Mathlib.Data.Real.Basic (suggested Mathlib.Basic.Real.Basic); module-system migration; checkout v4 Node 20 deprecation. No repairs were necessary to pass the smoke test. For the production project address these warnings, keep the deliberately invalid fixture out of the proof library, establish dependency-aware collaboration and an automated axiom gate. The test only checks the sample proof; it is not formal verification of generic rigidity. No main-branch changes.

This documentation-only follow-up does not change the tested Lean or CI files.
