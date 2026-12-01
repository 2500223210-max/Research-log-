# Recovery of actual competitor jets

Source 4278bfa00ed7d3e8f29db23c0f7e88549a4e86a1 passed the single-threaded target build GenericRigidity.Local.ScalarJetRecovery (5935 jobs, pinned Lean 4.36.0/mathlib fc4f59e).

The graph polynomial supplied by GenericElimination certifies the determinant and exact kernel at the center. For open U, the nonzero determinant locus inside U is open by continuity on U. On that smaller neighborhood, actual vanishing of the scalar eliminated residuals implies vanishing of every derivative of the residuals through order d by germ equality to the zero function. The proved analytic prolongation theorem puts the actual scalar jet in the matrix kernel. Kernel persistence therefore gives membership in the affine jet span.

The final theorem is componentwise for arbitrary smooth F,G and requires the actual eliminated residual equalities on U. Its span is literally the order-D jet of the constant-one function inserted into the range of the order-D component jets of F, matching the consumer LocalRigidity.exists_local_motion_of_ordinary_jet_span. The nonzero value of the polynomial is needed only at the query point. Deriving residual equalities from common pullback metrics and pencil conditions is upstream. The consumer also needs first/second derivative column spanning and equality of the metric. The theorem here does not assume the desired ordinary-jet conclusion.

All 3 public declarations were individually checked with #print axioms. Each lists exactly propext, Classical.choice and Quot.sound.
