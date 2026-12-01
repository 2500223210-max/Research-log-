# Independent general target consumer

Candidate commit 59a71ccb05370e3fd202f3d32b9f89f297117122, with the isolated chart-cover named-argument correction in Global/PolynomialMotion.lean. I compared the original and tested bytes. The sole changed line replaces (E := E) with («E» := E) at line 46; no statement or mathematical premise changes.

| Source | Git blob | SHA-256 where verified |
|---|---|---|
| GenericMetricRigidity.lean | e6ec66075cc48281e632e1fc48a30c806d21a402 | caeb32830694aaaa740e824cb12168f6d9b321dfb56086611713d7afa71ad674 |
| Statement.lean | 0156580830ed833621c9f3d50cea21e72ab02276 | |
| Global/PolynomialMotion.lean, base | df77fb4d6f03f2f4e1a19ddaee76c514fd174799 | |
| Global/PolynomialMotion.lean, tested | 0d42527567681c87d042061b818638145b8cc942 | 6670944739c9e836c52a060cd8a1b4f844a9f323528ceb7434173281e47bbb4b |
| FullConsumer.lean | | 98f1abb44ccaf0490d1e7ec7f9f73c5f24605ca23fe9cc8ea858925ddcfc2bb9 |

The three proofs directly apply the general theorem in the admissible dimension range. The expanded conclusion uses the strong Whitney topology, unrestricted comparison map, source-fixed pullback equality and one linear isometry and translation for every point. The examples cover the noncompact Euclidean plane mapping to the Euclidean plane, and arbitrary empty admissible sources without invoking a separate empty-source theorem.

Used the fixed scalar_kernel overlay providing the theorem olean and project dependencies. With FullConsumer.lean copied byte-for-byte to FullTargetConsumer.lean in /tmp/scalar-59, ran:

```sh
cd /tmp/scalar-59
./run -j1 -o FullTargetConsumer.olean FullTargetConsumer.lean
```

Exit 0. Lean 4.36.0 produced a 77208-byte consumer olean. FullConsumer.log contains the public type and the exact four three-axiom lists. The build checks the general theorem through its public module with the stated overlay. Whole-project CI, an unmodified candidate commit, and the proposed joint primary/candidate import migration require their own evidence.
