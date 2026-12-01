# Stage 1: dense local motions give one global motion

## Precisely proved scope

`GenericRigidity.Globalization.exists_global_motion_of_dense_manifold` is the assembled Section 4 continuation result. On a preconnected boundaryless real C3 manifold, let f and g be C3 maps to a finite-dimensional real normed space F. Fix a finite collection of model-space directions. If the first and second ordinary derivatives of f in those directions span F at every point (in the preferred chart there), and a dense set D consists of points where g equals Q f + b on an actual neighborhood for some linear isometry equivalence Q and translation b, then there is one Q and one b working everywhere. D need not be open. No compactness, immersion, closeness, genericity of g, positive pullback metric or source reparametrization occurs. Preconnectedness and a nonempty parameter type handle the empty source.

The chart-level theorem `exists_local_motion_of_dense` requires the spanning condition only at the point being extended across. Frame recovery uses actual selected derivative columns and inversion on an open neighborhood. The proof extends local constancy of both A and g−Af from D, then samples an actual motion at a nearby good point to prove that the common A is orthogonal. Local motion germs are unique because their linear parts agree on spanning derivative columns; their translations agree by evaluating the germ. The final connectedness step is `exists_global_of_unique_local`.

## Correspondence and remaining interface

The proof implements the Extending the motion paragraph of manuscript blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1. Its constancy-of-(A,g−Af) variant avoids separately continuing QᵀQ=I and dg=Qdf while giving the same conclusion. All three cross-author readers checked the resulting four declarations, and two independently recompiled the fixed blob c326bf0ac2909acba522ae58c80a99ded13d3f13 and audited its axioms. Their detailed reports are frames-report.md, dense-report.md and motion-report.md. These are real same-session cross-agent checks, not fictitious independent Danus services or external referees. No fact-graph admission is made.

The first version uses chartAt. The manuscript can establish rank in another chosen cover chart. A supplied-chart/atlas wrapper is being implemented in ChartGluing.lean so that these can be passed directly, without assuming an unproved second-order coordinate-change theorem. The existing theorem is correct for its stated hypothesis and does not claim that the rank/good-set hypotheses hold generically.

## Machine validation

Lean 4.36.0 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. No dependency update. The public bundle GenericRigidity.Globalization built successfully (5099 jobs), with the frozen GlobalMotion source warning-free. A second isolated project copy adds `public import GenericRigidity.Globalization` to the real default project entry and runs the pinned default `lake build`. The repository entry remains owned by the coordinator. See sources-stage1.json, validation-stage1.json and build-stage1.log for the fixed source hashes and actual exit statuses. audit-stage1.lean and signatures-stage1.lean provide reproducible downstream axiom/type checks.

No successful cloud CI run is asserted for these new modules. The checks described above are actual local builds. entry-import.patch is the coordinator's one-line integration proposal, tested in the isolated copy, not an overwrite of their import table. No blueprint completion flag is modified here.

## Failed attempts and corrections

- First direct git push lacked a configured credential; authorized GitHub Git-data API calls published the registration normally, with expected-head checks and no force update.
- An early Frames dense-interpolation corollary had the two intersection factors reversed. Its author corrected the membership proof and reran the pinned build before the fixed source was reviewed.
- Root's first integrated build failed because Function.const needed explicit simplification and the membership witness for a set intersection needed a nested pair pattern. Both were corrected, and all four integration declarations then compiled. One later letI style warning was removed and the clean build rerun.
- A transient missing Frames.olean came from the concurrent failed intermediate Frames rebuild, not from a toolchain change; the corrected source was compiled before integration.

## Unproved upstream obligations

This stage proves the gluing implication. It does not construct the dense local-motion set, prove finite-jet local rigidity, establish exceptional-set codimensions or avoidance, or prove an open dense theorem in the strong Whitney topology. Those are not smuggled into topology definitions or claimed complete. The main generic rigidity theorem remains unformalized.
