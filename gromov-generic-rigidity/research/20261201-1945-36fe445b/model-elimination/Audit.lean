import GenericRigidity.Algebra.ModelElimination

#print axioms GenericRigidity.Algebra.ModelElimination.W
#print axioms GenericRigidity.Algebra.ModelElimination.R
#print axioms GenericRigidity.Algebra.ModelElimination.splitRows
#print axioms GenericRigidity.Algebra.ModelElimination.selected
#print axioms GenericRigidity.Algebra.ModelElimination.remaining
#print axioms GenericRigidity.Algebra.ModelElimination.raw
#print axioms GenericRigidity.Algebra.ModelElimination.raw_complement
#print axioms GenericRigidity.Algebra.ModelElimination.raw_graph
#print axioms GenericRigidity.Algebra.ModelElimination.selected_injective
#print axioms GenericRigidity.Algebra.ModelElimination.selectedEquiv
#print axioms GenericRigidity.Algebra.ModelElimination.eliminated
#print axioms GenericRigidity.Algebra.ModelElimination.eliminated_apply
#print axioms GenericRigidity.Algebra.ModelElimination.raw_eq_scaled_eliminated
#print axioms GenericRigidity.Algebra.ModelElimination.eliminatedPolynomial
#print axioms GenericRigidity.Algebra.ModelElimination.rawPolynomial
#print axioms GenericRigidity.Algebra.ModelElimination.rawPolynomial_apply
#print axioms GenericRigidity.Algebra.ModelElimination.contDiff_rawPolynomial
#print axioms GenericRigidity.Algebra.ModelElimination.torus
#print axioms GenericRigidity.Algebra.ModelElimination.isOpen_torus
#print axioms GenericRigidity.Algebra.ModelElimination.one_mem_torus
#print axioms GenericRigidity.Algebra.ModelElimination.lastProjection
#print axioms GenericRigidity.Algebra.ModelElimination.undoWeight
#print axioms GenericRigidity.Algebra.ModelElimination.contDiffOn_undoWeight
#print axioms GenericRigidity.Algebra.ModelElimination.undoWeight_one
#print axioms GenericRigidity.Algebra.ModelElimination.eliminated_eq_undoWeight
#print axioms GenericRigidity.Algebra.ModelElimination.eliminatedPolynomial_eq_undoWeight
#print axioms GenericRigidity.Algebra.ModelElimination.eliminatedPolynomial_vanishes_iff
#print axioms GenericRigidity.Algebra.ModelElimination.eliminatedJetKernel_eq
#print axioms GenericRigidity.Algebra.ModelElimination.eliminatedJetKernel
#print axioms GenericRigidity.Algebra.ModelElimination.eliminatedJetKernel_eq_ker
#print axioms GenericRigidity.Algebra.ModelElimination.finrank_eliminatedJetKernel
#print axioms GenericRigidity.Algebra.ModelElimination.smoothData
#print axioms GenericRigidity.Algebra.ModelElimination.eliminatedSmooth
#print axioms GenericRigidity.Algebra.ModelElimination.rawSmooth
#print axioms GenericRigidity.Algebra.ModelElimination.raw_smoothData
#print axioms GenericRigidity.Algebra.ModelElimination.contDiff_rawSmooth
#print axioms GenericRigidity.Algebra.ModelElimination.eliminatedSmooth_congr_germ
#print axioms GenericRigidity.Algebra.ModelElimination.eliminatedSmooth_vanishes_iff
#print axioms GenericRigidity.Algebra.ModelElimination.eliminatedSmooth_vanishes_iff_on

open GenericRigidity.Algebra.ModelElimination
example : Module.finrank ℝ (eliminatedJetKernel 0) = 3 := by rw [finrank_eliminatedJetKernel]
example : Module.finrank ℝ (eliminatedJetKernel 1) = 6 := by rw [finrank_eliminatedJetKernel]
