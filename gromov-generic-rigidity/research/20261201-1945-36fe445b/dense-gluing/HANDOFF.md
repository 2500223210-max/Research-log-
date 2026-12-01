# Dense-gluing handoff

Session 20261201-1945-36fe445b, base b52eb4c8b694dd35e5acd546be7b85e9e52b7b56. Paper 98f2a08cd9771f65dffec2af562e912dc3ec6385, blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1, Section 4 “Extending the motion,” using the local motion in Section 3. Source SHA256 dd23ff26841e6fffdc5235dc4cd8174ab56ecdd63d65081f79167e72f0f093af. Lean 4.36.0, mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. All eight declarations in INTERFACE.md compile, including the v2 translation and orthogonality conclusion.

## Exact claim and relation to paper

On a preconnected C¹ real manifold modeled on a normed vector space without boundary, consider any dense subset and open cover. Suppose each member carries a C¹ operator field. At each good point suppose there is a linear isometry equivalence Q and translation b giving g=Qf+b on a neighborhood, and that each field from a patch containing that point equals Q on a neighborhood of the point. Then, for given C¹ maps f and g, a single linear isometry equivalence and translation give this equality globally. The theorem handles the empty source as well. No dim/rank bounds, immersion, compactness, jet topology, genericity, or comparison proximity enter this conditional calculus result. Its intended application has n≥2, 1≤q<n(n+1)/2, f selected in the strong Whitney topology, g arbitrary, and q=N=n(n+1)/2−1 at the original gluing step. Coordinates and cover refer to a fixed source, with no reparameterization allowed.

The agreement-on-overlaps theorem needs no smoothness off its designated open patch. In local coordinates the C¹ derivative is continuous and its zero set contains the dense good points. The mean-value theorem gives local constancy on each patch. A pointwise choice of one patch produces a global C¹ field by agreement on all overlaps. Preconnectedness makes the field constant. For a nonempty source one good point supplies an actual linear isometry lifting this global operator. The residual g−Qf is C¹ and locally constant near the good points, so the same lemma proves it constant everywhere.

## Reproduction

From gromov-generic-rigidity/lean, with the pinned Lean bin directory first in PATH:

```sh
lake build GenericRigidity.Global.DenseGluing
lake env lean ../research/20261201-1945-36fe445b/dense-gluing/Audit.lean
sha256sum GenericRigidity/Global/DenseGluing.lean
```

The targeted build finished successfully (5049 jobs, mostly cached); the final source had no warnings. Every one of the eight axiom reports was exactly `[propext, Classical.choice, Quot.sound]`. Paper correspondence has been checked by the implementing worker. Independent review is pending. Aggregate import/CI integration belongs to the coordinator.

## Missing input and failed routes

Continuity alone does not propagate local constancy through the bad set: the Cantor function is constant on each complementary interval of the Cantor set yet varies globally. Directly comparing mfderiv values as functions into one fixed derivative space would ignore the varying chart presentation. The checked proof takes ordinary derivatives of one chart representative on its open target and transfers relative density using the chart homeomorphism. The closed-constraint lemma is independently available, but the motion proof obtains isometry from a good-point witness and constancy, so it needs no closedness theorem for the orthogonal group.

The geometric input is still open: on each neighborhood choose first and second derivative columns of f forming an invertible frame from the full-rank hypothesis; form the corresponding columns of arbitrary g, prove C¹ regularity of their composite with the inverse frame in chart coordinates, and differentiate a genuine local map identity to identify that composite with Q. This supplies exactly hreg and the final conjunct of hgood. Upstream, proving the dense local motion and full rank from good-jet/avoidance hypotheses also remains open. No complete proof of blueprint lem:glue or thm:rigidity is asserted by this module.
