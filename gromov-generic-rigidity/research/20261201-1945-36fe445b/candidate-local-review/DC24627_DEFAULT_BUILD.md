# Exact owner snapshot: default build and native whole-entry axiom audit

At detached source dc246270d876ee35706cf3fa43d4a02ad2c0ceb0 the owner renames the local notation E to SourceModel. This has the same parsing effect as quoting the binder at 59a71cc, with different source bytes. Git object hashing confirmed all 180 tracked files below gromov-generic-rigidity/lean in the isolated snapshot match dc24627, including the lake manifest, default entry and audit script. There are zero source mismatches. No foreign checkout was edited.

In a private /tmp snapshot, using Lean 4.36.0 and dependency packages pinned by the tracked manifest (mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842), the actual default command and independent whole-entry audit both exited 0. A second default build replayed the Lake traces successfully.

| Source | Command | Result |
|---|---|---|
| 59a71ccb plus quoted binder only | lake build | exit 0, 6512 jobs |
| same | python scripts/audit_project.py | exit 0, 2461 declarations in 153 project modules |
| exact dc246270 | lake build | exit 0, 6512 jobs |
| exact dc246270 | python scripts/audit_project.py | exit 0, 2461 declarations in 153 project modules |
| exact dc246270 | lake build, repeated | exit 0, 6512 jobs |

Both audits use Lean environment module ownership and transitive collectAxioms. The permitted set is propext, Classical.choice and Quot.sound. Lake used a private copy of the project build cache and existing pinned dependency packages. The root commands rechecked trace dependencies and generated all stale project outputs. The accompanying manifest covers all 120 project modules recursively imported by the final theorem. It records Git source blob, Lake dependency hash, Lake olean output identifier and exact trace-file SHA256. The normal root entry imports additional modules included in the 153-module audit.

Evidence SHA256: prior patched build log 5cabdb9b0f5714a348f6d310dad040878fa3bc8ab676294abb24b387fc102fc5; prior native audit JSON 861c6ac040e69d905fc9fa8b09a58fa0315ca37eebb12b10693b50a8ea6f9ebe; exact dc24627 build log 91bd9025057c7b06c3b9f5fc0f804e7342ff387118375dd5e8d230a5262f3875; exact native audit JSON 95d66a121ba78dea0a25f65d0f40a7065abdf82892542bb22e6cedf6c7d5bcf1; replay log e76b9fe044eb5337c2a4032559d73ec1061e4d2188e4406bdf5d13b798aad1c1; dependency traces 3d4822e67d419f3dba96ae8ba6ea870bd078c692a7863345bf91d47d1fe13b4e.

These commands validated the candidate's full ordinary root entry locally at exact dc24627. They did not merge primary37, resolve the three public-name collisions across branches, or run remote CI. The initial attempt to copy the project cache on the shared filesystem ran out of space; that incomplete private copy was removed before the successful run on tmpfs.
