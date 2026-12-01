# Generic metric rigidity — Lean project

Baseline: the reviewed English paper at commit `98f2a08cd9771f65dffec2af562e912dc3ec6385`, path `gromov-generic-rigidity/research/20261130-2317-3570b4ea/generic-metric-rigidity.tex`. This preparation is not a complete proof of the theorem.

Lean and mathlib v4.36.0 are locked, as in the successful smoke test (Actions run 46630894332). Do not run lake update without coordination.

## Blueprint

The project is nested in a Git monorepo. The official leanblueprint CLI at pinned commit 56e066d3 assumes that lakefile.toml is at the Git root, so the workflow invokes its plasTeX plugin directly, using the standard blueprint layout. This avoids a second repository or duplicating the Lake project at the root. The HTML and dependency graph are uploaded as Actions artifacts; Pages deployment is optional and not enabled in this setup.

Install graphviz and libgraphviz-dev, and install Python dependencies from blueprint/requirements.txt. From this directory:

```sh
lake exe cache get Mathlib.Tactic.Ring Mathlib.Geometry.Manifold.PartitionOfUnity Mathlib.Topology.MetricSpace.HausdorffDimension Mathlib.Analysis.Calculus.ContDiff.Operations Mathlib.Geometry.Manifold.ContMDiffMFDeriv Mathlib.Topology.Compactness.Paracompact
lake build
(cd blueprint/src && plastex -c plastex.cfg web.tex)
python3 scripts/check_blueprint.py
```

To generate the optional PDF, run latexmk -pdf -outdir=../build print.tex inside blueprint/src with a TeX installation. For local viewing, serve blueprint/web using python3 -m http.server 8000 --directory blueprint/web.

The custom check script checks every name exported by leanblueprint, and audits linked declarations against propext, Classical.choice and Quot.sound. The official CLI's checkdecls subcommand is not installed; this direct Lean-based checker replaces its declaration-existence check for the monorepo. It does not prove that the statements match the prose.

## Collaboration
- Keep the published mathematical scope: all smooth maps, fixed connected boundaryless source, strong Whitney topology, arbitrary g, one ambient motion.
- Agree on shared definitions and theorem signatures before working on dependent modules.
- Use independent lean-* branches, record the exact base SHA and owned files in Danus, and merge after CI and statement review. Never overwrite another worker's module.
- No sorry/admit/custom axiom in a completed declaration. A blueprint green flag is a manually reviewed assertion, not automatic evidence from a successful build. Add \\lean only for existing names, and \\leanok only after proof and statement review.
- Every new module must be imported by GenericRigidity.lean (or its public imports). Update the cache module list when imports expand.
- The existing ScalarWeights and Reuse modules are small initial tasks, not the main theorem.
