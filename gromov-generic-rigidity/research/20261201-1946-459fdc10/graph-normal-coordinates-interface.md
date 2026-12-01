# Actual normal-Hessian model in the common chart coordinates

Owned module `lean/GenericRigidity/Local/GraphNormalCoordinates.lean`, namespace `GenericRigidity.LocalRigidity`. Fixed primary `GraphNormal.lean` at `37fbd3ce7daf313caaaa9b0e2ea2764056ac598a`, blob `5b3f3259a7665416ae7bcbf5a82061b590531127`, read in full before use and merged unchanged at `f4f8aeeda605291de79a59c6664b1d59e189883a`. The model uses exactly the index ordering `Jets.Ordinary.graphCoordinates k` in the source and `GraphRows.componentEquiv k` in the target.

- `graphTargetIsometry k` reindexes the Euclidean target by `GraphRows.componentEquiv k`.
- `euclideanGraphModel k` is the composition of that target isometry, the published polynomial `Graph.graphMap (Jets.Ordinary.graphCoordinates k)`, and `euclideanTuple (k+2)` in the source. `graphOne k` is the source point whose raw tuple coordinates are all one.
- `coordinateNormalHessianSpace_euclideanGraphModel k` identifies the actual range `coordinateNormalHessianSpace (euclideanGraphModel k) (graphOne k)` with `(Graph.HessianSpace k).comap (graphHessianReadback k)`.
- `rawEuclideanJet_euclideanGraphModel k` identifies the actual order-`k+4` jet of exactly this map at exactly this mark with the pivot/kernel worker's `GraphRows.primaryModelJet k`.
- The proof transports normal representatives using the target *isometry*. Normal representatives kill both the canonical tangent correction and the published orthogonal-projection term. The source equivalence is continuous linear and need not preserve the norm. All graph equations and vertical polynomial geometry come from the fixed upstream source. The model equality gives one input to `hasSeparatingHessianPencils_of_graph_polynomial`; a polynomial evaluation condition for every covector and the arbitrary-jet rank transfer have separate proofs.

The final public corollary `hasSeparatingHessianPencils_euclideanGraphModel` consumes only the supplied polynomial's kernel and every-direction vanishing conditions. The concrete graph map itself is smooth everywhere, with `contDiff_euclideanGraphModel` and `euclideanGraphModel_fderiv_injective`.
