# Local-to-global interface v1

Fixed input b52eb4c8b694dd35e5acd546be7b85e9e52b7b56 and paper blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1. This interface uses only this session's DenseDerivative and Frames plus pinned mathlib.

`exists_contMDiff_of_dense_compatible`: smooth fields on an arbitrary open cover that agree on the dense subset of every overlap glue to one smooth field. No locally finite cover, compactness, or connectedness hypothesis.

`exists_global_motion_of_local_reconstruction`: on a preconnected boundaryless real C1 manifold, f,g are C1 maps to a finite-dimensional real normed space. At a dense set every point has a germ equality g=Qf+b for a linear isometric equivalence Q. Near every point there is a C1 continuous-linear-map-valued field A capturing the linear part of every such germ. Then there is one global Q,b. The reconstruction hypothesis is local smooth linear algebra; it does not require A constant or orthogonal. The proof glues the fields by dense agreement, extends derivative-zero identities, and uses preconnectedness. Empty sources are included.

Next bridge: obtain the reconstruction hypothesis from the actual first and second derivative columns. Frames.exists_frameMap_of_spanning selects a finite basis from any spanning family. DenseDerivative/DerivativeTransport will prove transport of actual first and second derivatives by a local motion. A concrete Euclidean-domain corollary is planned before a general chart-level manifold bridge. No avoidance, openness/density in mapping space, or whole main theorem is claimed here.


## Implemented v2 bridge

The original abstract theorem is now supplied by actual C3 chart derivatives through ManifoldFrames. The final public result is `exists_global_motion_of_dense_local_motion_in_smooth_atlas` in Gluing/GlobalMotion.lean. Its chart may be any OpenPartialHomeomorph in the smooth maximal atlas containing the point, so it accepts arbitrary compatible coordinate covers. Full directional span can be supplied by a spanning list of sampled partial derivative columns. The source remains preconnected and may be empty/noncompact. The separate genericity inputs remain unproved.
