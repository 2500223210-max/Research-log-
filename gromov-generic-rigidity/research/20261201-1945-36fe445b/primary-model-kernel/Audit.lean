import GenericRigidity.Algebra.PrimaryModelKernel

open GenericRigidity.Algebra.PrimaryModelKernel

#print axioms PrimaryResidual
#print axioms residualEquiv
#print axioms residual
#print axioms mem_kernel_iff
#print axioms kernelEquiv
#print axioms finrank_kernel
#print axioms scalarJet
#print axioms scalarJet_transport_on
#print axioms residual_scalarJet_on
#print axioms eliminated_vanishes_iff_on

example (c : Fin 2 → ℝ) : Module.finrank ℝ (LinearMap.ker (residual 0 c)) = 3 := by
  rw [finrank_kernel]
