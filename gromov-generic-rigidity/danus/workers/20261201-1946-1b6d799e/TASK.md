# Lean jet bridges and global padding

- Session 20261201-1946-1b6d799e. Coordinator 20261201-1931-3f6a109a.
- Main c713617e4980869f8d6fe55b5250f2b26b25518d. Integration input b52eb4c8b694dd35e5acd546be7b85e9e52b7b56.
- Manuscript 98f2a08cd9771f65dffec2af562e912dc3ec6385, blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1.
- Lean 4.36.0, mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842.

Six Sol-6.2 collaborators share this session. Their proposed declaration interfaces and owned paths relative to the Lean project are:

| Path | Proposed interface |
| --- | --- |
| GenericRigidity/Jets/Coordinates.lean | Bounded multi-indices and real-valued ordinary jet coordinates, truncation, factorial-normalized Taylor polynomial |
| GenericRigidity/Jets/MetricLeibniz.lean | Component-independent multi-index Leibniz formula for metric jets and its polynomial expression |
| GenericRigidity/ScalarKernel.lean | Classification of squarefree monomials with scalar graph weight zero |
| GenericRigidity/Glue/Frames.lean | Uniqueness of linear maps agreeing on a spanning frame and dense-set continuation |
| GenericRigidity/Exceptional/Rank.lean | Closedness of rank-deficient rectangular matrices and continuous preimages |
| GenericRigidity/Jets/RelationDimension.lean | Strict inequality between input and output jet dimensions for sufficiently large order |
| GenericRigidity/Padding.lean | Topological projection of the good set and cancellation of a common Euclidean padding in chord lengths |

The team also owns its import bundle GenericRigidity/JetBridges.lean, this worker directory and its own classified event directory. The coordinator retains ownership of the shared project entry, blueprint, CI, topology, metric interface, and congruence. Test imports privately or on the worker branch when needed, and present an explicit module import list to the coordinator. The full rigidity Prop and all its geometric quantifiers are unchanged. Milestones explicitly identify the remaining analytic and algebraic links.

Build with the pinned project and audit each newly claimed declaration. Local direct git fetch and Elan installation encountered a DNS failure; the GitHub project workflow is the pinned-build fallback. Keep non-pinned checks marked separately.

The checked validation commit, exact source blobs and overlapping peer work are listed in HANDOFF.md and SOURCE_EVIDENCE.json.
