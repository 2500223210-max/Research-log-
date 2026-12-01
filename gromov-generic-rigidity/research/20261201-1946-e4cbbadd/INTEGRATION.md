# Integration request after checked code

Add the following single import in the coordinator-owned gromov-generic-rigidity/lean/GenericRigidity.lean:

```lean
public import GenericRigidity.GlobalGluing
```

The public bundle imports all eight implementation modules of this session, including the full conditional manifold gluing theorem, the exceptional-symbol coefficient calculation and the fixed-map critical-chain argument. The exact coordinator root plus this import has been tested in an isolated Lake project. See PHASE1.md and checked-sources.json for source hashes, log paths and real exit codes.

No shared root, CI or blueprint file is overwritten by the worker. Final upstream import remains the coordinator's action. A CI pass on the root without this import is not evidence that the new modules were checked. Candidate blueprint links and explicit unfinished dependencies are in PHASE1.md. Prefer the arbitrary smooth-atlas version for lem:glue; do not mark lem:bad or the full theorem complete.
