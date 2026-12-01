# Lean infrastructure smoke test

This is a temporary project on `lean-ci-smoke-20261201`, not a formalization of the generic rigidity theorem. The published English manuscript is unchanged.

- Lean: v4.36.0, matching mathlib commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` (v4.36.0).
- `lake-manifest.json` locks the dependency revisions using the mathlib release manifest. It has not yet been verified by Lake.
- `lake build` should compile `GenericRigiditySmoke.binomial_square` using mathlib.
- `lake env lean tests/Audit.lean` should print its axiom dependencies.
- `lake env lean tests/Rejected.lean` must return a nonzero exit status and report a type mismatch. This file is deliberately invalid and is not imported by the default build target.

From this directory, after installing elan, run `lake exe cache get Mathlib.Data.Real.Basic Mathlib.Tactic.Ring`, then the commands above. Do not use `lake update` casually: changing the pinned revisions would defeat reproducibility.

The smoke test does not verify the mathematical theorem. Do not merge an intentionally invalid fixture into the formal proof library. The CI fixture may remain isolated under tests or be removed after validation.
