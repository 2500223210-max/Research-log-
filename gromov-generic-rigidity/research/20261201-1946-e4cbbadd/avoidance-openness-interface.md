# Avoidance openness — interface v1

Input: coordinator topology sources at a70eb477b7119c7ea3c8ac5c91cdf8f69fa71497, unchanged in 1010705; fixed paper closure/avoidance paragraphs, Lean 4.36.0 and pinned mathlib.

Owned module: GenericRigidity/Exceptional/AvoidanceOpenness.lean. Namespace GenericRigidity.Exceptional.

`DerivativeTower E F r` is the finite dependent product over k : Fin (r+1) of continuous k-multilinear maps from E to F. `chartDerivativeTower r e f x` is the actual iteratedFDeriv of f ∘ e.symm evaluated at e x, with all orders through r. Its norm is the usual finite product sup norm.

Expected proved contracts:
1. The derivative tower is continuous on the source of any compatible smooth chart for a bundled smooth map.
2. For fixed r, a locally finite family of nonempty compact chart blocks and a closed set in each tower fiber, the set of smooth maps whose derivative towers avoid each closed set over its block is open in strongTopologyAtOrder r, hence strongTopology.
3. Single-block compact avoidance is open in weakTopology.

This uses one uniform finite order and independent positive tolerances per block. No proof-specific condition is included in the topology. Ordinary symmetric jet coordinates require a continuous finite evaluation/projection map into their fiber; the theorem will be phrased to allow its closed preimage. All derivative/chart-domain restrictions remain explicit.
