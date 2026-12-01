# One-line repair through the final unrestricted theorem

Fixed 59a71ccb05370e3fd202f3d32b9f89f297117122. The owner independently changed the old quotient blocker: LocalizedJetCoordinates now introduces LocalizedCoordinateData, a surjective-map theorem, and a quotient abbreviation. It still specializes the quotient homomorphisms at a concrete localized polynomial ring and uses 1500000 heartbeats. The two-helper patch to aa6ab88 is a different implementation of the same ring-theoretic conclusion. On this new candidate, exact owner LocalizedJetCoordinates and exact owner CriticalJetClosure both compile unchanged. No quotient patch is necessary for this check.

The actual 59a71cc push run 46669118424, job 142719146654, failed compiling Global/PolynomialMotion.lean line 46 column 62. It reports unexpected token :=, followed by the resulting partial application error. The local notation E shadows the binder token used in named-argument syntax. Quoting that single identifier resolves the parse error without affecting the argument term:

```diff
-  obtain ⟨ι, hι, ⟨C⟩⟩ := exists_countable_compactChartCover (E := E) (M := M)
+  obtain ⟨ι, hι, ⟨C⟩⟩ := exists_countable_compactChartCover («E» := E) (M := M)
```

Validation used an isolated /tmp overlay, pinned Lean 4.36.0 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Read-only prerequisite artifacts came from a neighboring checked checkout. A traversal of all project imports of GenericMetricRigidity read 120 project sources; the only four differences against that checkout were LocalizedJetCoordinates, CriticalJetClosure, PolynomialMotion and GenericRigidityAssembly. All four were compiled afresh, in addition to compiling the exact final theorem module. A first overlay invocation could not resolve ClosedPolynomialCover because Lean resolves a project prefix in a single directory. Symlinking the prerequisite compiled module tree into the isolated overlay resolved the setup failure. Each invocation below then exited 0.

| Compiled module | Fixed source Git blob | Change |
|---|---|---|
| Exceptional.LocalizedJetCoordinates | 88b88bd840802bd5483f71f21dbf2850d94c56ec | exact |
| Exceptional.CriticalJetClosure | 2b21e6b060698027f6311c7672f26437088534bd | exact |
| Global.PolynomialMotion | df77fb4d6f03f2f4e1a19ddaee76c514fd174799 | one quoted identifier |
| GenericRigidityAssembly | feb0f30326c4b29ebae39f5ddcafff035e2ec391 | exact |
| GenericMetricRigidity | recorded below | exact |

Each module used `lean -j1 -o GenericRigidity/<module>.olean GenericRigidity/<module>.lean` in the isolated project root. A final fresh process imported GenericRigidity.GenericMetricRigidity, checked GenericRigidity.genericMetricRigidity, and printed its axioms. Output: [propext, Classical.choice, Quot.sound]. The theorem quantifies over natural n,q and M with the original boundaryless Euclidean manifold, T2, second-countability and preconnectedness assumptions; its conclusion is the common GenericMetricRigidity n q M predicate. No foreign source was edited. This is a focused successful compile and audit of the final theorem at a proposed one-line delta. The published CI result at unmodified 59a71cc is still failure. An ordinary root build, full project declaration audit and reconciling collisions with the independent primary37 stack are separate checks.

Final theorem source blob e6ec66075cc48281e632e1fc48a30c806d21a402. Patched PolynomialMotion blob 0d42527567681c87d042061b818638145b8cc942.
