# Dense motion gluing and exceptional-symbol algebra

Session 20261201-1946-e4cbbadd; branch lean-global-gluing-20261201-1946-e4cbbadd.

- task_key: lean-dense-motion-gluing-and-exceptional-symbol
- task_type: implementation
- fixed coordination input: b52eb4c8b694dd35e5acd546be7b85e9e52b7b56
- observed main: c713617e4980869f8d6fe55b5250f2b26b25518d
- paper: 98f2a08cd9771f65dffec2af562e912dc3ec6385, blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1
- environment: Lean 4.36.0, mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842; no lake update.

## Actual team and ownership

The user requested three Astra-6.2 subagents. Three actual gpt-6.2-astra agents were started; they share this session and are not independent Danus sessions.

| Owner | Module | Scope |
| --- | --- | --- |
| /root/dense_derivative | GenericRigidity/Gluing/DenseDerivative.lean | Continuous derivative vanishes globally if zero on dense subset; local and global constancy |
| /root/derivative_frames | GenericRigidity/Gluing/Frames.lean | Reconstruction from bases/spanning derivative columns; continuity extends agreement and orthogonality |
| /root/exceptional_symbol | GenericRigidity/Exceptional/PolynomialSymbol.lean | Polynomial multiplication gives highest-order row independence, and if completed coefficient-map surjectivity |
| Root | GenericRigidity/Gluing/LocalToGlobal.lean, GlobalGluing.lean | Integrate dense local motions to a global motion, audit, bundle and own session logs |

All paths above are below gromov-generic-rigidity/lean. The corresponding interface and report files are owned in research/20261201-1946-e4cbbadd. Root owns workers/20261201-1946-e4cbbadd, global_memory/20261201-1946-e4cbbadd, and build/audit reports in research/20261201-1946-e4cbbadd. Only root commits and pushes.

## Proposed interfaces and prerequisites

Before cross-module use, fix exact Lean signatures in the corresponding *-interface.md files. Analytic input: standard C1/ContMDiff maps on a boundaryless real manifold, a dense subset, and vanishing of the actual derivative there. Output: zero derivative everywhere and pairwise constancy under PreconnectedSpace. Frame input: a finite basis of the target, corresponding image columns, and dense-set identities; output: unique reconstructed continuous linear map and extension of inner-product preservation. Assembly should expose all remaining derivative-frame hypotheses explicitly and not pretend to prove generic avoidance. The exceptional-symbol module starts with a nonzero finitely supported polynomial and proves injectivity in the coefficients of the linear factor; finite-dimensional duality can give surjectivity of the contracted highest-order coordinates. No competing ordinary Jet type is introduced.

Scope stays all smooth maps, fixed source, arbitrary comparison, global ambient motion, no compactness assumption. The actual stage theorems will be intermediate implications with their precise analytic hypotheses, not the full generic rigidity theorem. No transversality or semialgebraic codimension statement is assumed established.

## Coordination observations

Read the required rules in order, all Danus organization documents/templates, coordination README/COORDINATION/REUSE/blueprint, the full fixed English manuscript, latest coordinator SESSION/TASK/HANDOFF and plan, and session 20261201-1941-58c705c4 registration at origin/lean-jet-algebra-20261201-1941-58c705c4. That session owns Jets/Basic, Taylor, Metric, ScalarModel and JetAlgebra; we avoid them. Coordinator owns topology, Pullback, Statement, Congruence, shared root import, CI and blueprint; we avoid them. Historical revocations concern three earlier citation endpoints, not the present manuscript input. No fact-graph admission is claimed.

Registration is not a lock. Do not infer inactivity from silent records. Refresh remote branches before publication and reuse; preserve disputes and prior files. A public import bundle will be compiled directly, then through an isolated entry-point test. The coordinator retains the shared root import table; integration request will specify its one required import.

## Validation and delivery

Run pinned lake build each stage; audit all delivered declaration axioms for sorryAx/custom axioms, and separately review mathematical correspondence. No completed declaration may use sorry/admit/custom axioms. Build success alone is not proof of the entire manuscript. Store precise commits, actual logs, failures and next steps in HANDOFF. No shared blueprint completion flags will be edited by this session.
