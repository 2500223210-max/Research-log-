import GenericRigidity.Algebra.FiniteJetKernel

#print axioms GenericRigidity.Jets.scalarTaylorLinear
#print axioms GenericRigidity.Jets.graphJetRepresentative
#print axioms GenericRigidity.Jets.graphJetRepresentative_apply
#print axioms GenericRigidity.Jets.mixedLinear
#print axioms GenericRigidity.Jets.graphLLinear
#print axioms GenericRigidity.Jets.graphLLinear_apply
#print axioms GenericRigidity.Jets.evalWordLinear
#print axioms GenericRigidity.Jets.evalWordLinear_apply
#print axioms GenericRigidity.Jets.graphResidualCoordinates
#print axioms GenericRigidity.Jets.graphResidualCoordinates_eq_zero_iff
#print axioms GenericRigidity.Jets.GraphResidualList
#print axioms GenericRigidity.Jets.finiteGraphResidual
#print axioms GenericRigidity.Jets.finiteGraphResidual_apply
#print axioms GenericRigidity.Jets.mem_finiteGraphKernel_iff
#print axioms GenericRigidity.Jets.degree_solution_le
#print axioms GenericRigidity.Jets.finiteGraphKernelEquiv
#print axioms GenericRigidity.Jets.finrank_finiteGraphKernel

open GenericRigidity.Jets

example : Module.finrank ℝ (LinearMap.ker (finiteGraphResidual 0 (fun _ => 1))) = 3 := by
  rw [finrank_finiteGraphKernel]
example : Module.finrank ℝ (LinearMap.ker (finiteGraphResidual 1 (fun _ => 1))) = 6 := by
  rw [finrank_finiteGraphKernel]
