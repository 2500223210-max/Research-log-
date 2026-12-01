# Verified default project for generic metric rigidity

The ordinary project at `4b2e22a52b59afe77c7981680db37ac854abbcd5` with the two recorded proof elaboration fixes passed the pinned default `lake build`. It completed all 6510 jobs. The compiled root module is `GenericRigidity`. An independent file importing only that module applied `GenericRigidity.genericMetricRigidity` at the published full signature for arbitrary n, q and M and printed its transitive axioms. It exited zero with exactly `propext`, `Classical.choice`, and `Quot.sound`. The candidate's official `python3 scripts/audit_project.py` also exited zero. It checked all 2448 declarations in the 152 imported project modules owning declarations. Of these, 112 used no axioms. All other reported axioms belong to the same three-name allowlist.

The isolated workspace used for this build was `/workspace/scratch/c0caf1e2736d/polynomial-rank-459fdc10/lake-default-4b2`. I reconstructed all 179 tracked project files, including 161 Lean sources, from the fixed candidate's `gromov-generic-rigidity/lean` subtree. A post-build byte-level comparison against the Git tree found exactly two content differences and zero new files outside Lake's generated build directory. `Exceptional/CriticalJetClosure.lean` changed from `054b6fd901491284346224c3578e5ab10e7066d9` to `fd93b3f1a94cbf35b6ad87452c67a45dd6b70b23`. `GenericRigidityAssembly.lean` changed from `436195c51b81701d8c91f3f68066ca2c5fc70ffe` to `a2efbe287973c4b3ca8c17259ef453049be768f6`. The complete project paths are recorded in `candidate-4b2-default-validation.json`. The actual generic theorem source, statement, ordinary project entry, Lake configuration, manifest, toolchain file and audit script reproduce the original Git blobs. Both patches were applied and their resulting blobs checked.

The Lean toolchain is 4.36.0. All nine dependency checkouts matched their exact pinned manifest revisions, including mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. The cold parts of the project were built from the fixed source. For 149 reused project modules the pinned Lake source hash matched the literal fixed source, and the 745 copied public/private/server olean and IR artifacts matched the cached output fingerprints. Lake then applied its ordinary dependency checks under its default target. A read-only host filesystem namespace protected the original shared cache and dependency packages, with write access only to the isolated proof workspace and a temporary filesystem. This proof gate ran locally. Cloud CI status for a separately published revision is independent.

## Reproduce

Use the verified source snapshot as the Lean project directory. The included `lean-toolchain`, `lake-manifest.json`, and `lakefile.toml` provide the pins. With the pinned dependency checkouts prepared and the mathlib artifacts available, run the following from the project directory.

```sh
lean --version
lake build
python3 scripts/audit_project.py
```

A machine without the mathlib artifacts can first run the project's pinned `python3 scripts/get_mathlib_cache.py`, as the candidate workflow does. For the independent root-only check, run `lake env lean -j1 /path/to/candidate-4b2-default-root-audit.lean` from the same directory. That audit file is saved beside this report. The default build log, both audit outputs, return codes and exact hash manifest are saved with this report. The complete compiler-emitted per-declaration audit is `candidate-4b2-default-project-axioms-raw.log`.
