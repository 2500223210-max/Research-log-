# Generic metric rigidity — Palomar submission

## Target

`GenericRigidity.genericMetricRigidity` is the main theorem of the accompanying
paper. The source is a Hausdorff, second-countable, preconnected smooth manifold
without boundary, of dimension n at least 2, and the target dimension satisfies
1 <= q < n(n+1)/2. In the strong Whitney topology on the smooth mapping space,
an open dense set consists of maps determined by their pullback Euclidean
metric up to one global rigid motion. The comparison map can be any smooth
map with the same pullback. The pullback bilinear forms need not be positive
definite. Gromov's original conjecture concerned generic injectivity of the
metric operator modulo Euclidean motions.

## Proof and submission files

The proof code is the project's previously checked snapshot
`688c607205cb14fa7ff9a5d40628c037b8e13c44` in
[gromov-generic-rigidity/lean](https://github.com/2500223210-max/Research-log-/tree/688c607205cb14fa7ff9a5d40628c037b8e13c44/gromov-generic-rigidity/lean).
It uses Lean 4.36.0 and mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`.
The [original build and axiom audit](https://github.com/2500223210-max/Research-log-/actions/runs/46704770493)
covers the existing proof. The new packaging has not yet been run through Lean
or Comparator.

- `PalomarChallenge.lean` imports only Mathlib and states the same target using
  the project's original definitions. Its deliberate hole is the statement for
  comparison.
- `comparator.json` uses the existing final proof module
  `GenericRigidity.GenericMetricRigidity` directly as the Solution.
- Hanyu Liu is the author and responsible maintainer for the Palomar entry. The Lean submission snapshot is distributed under the MIT License in `LICENSE`.

## Before registering

The original proof has passed the project build and axiom audit. To verify the submission package with Lean and Comparator, run:

```sh
python3 -X utf8 scripts/get_mathlib_cache.py
lake build GenericRigidity PalomarChallenge
python3 -X utf8 scripts/audit_project.py
lake comparator --config comparator.json
```

Publish the Lean project as a public GitHub repository with the files at its
root. In the [Palomar form](https://submit.palomar-registry.org/), enter the
repository, the full Git commit SHA and `comparator.json`. Leave the project
directory blank when the project is at the root. Leave Existing Palomar ID
blank for a first registration. Review the verification and editorial reports
before final registration. Once registered, use the entry link for Hexagon.
