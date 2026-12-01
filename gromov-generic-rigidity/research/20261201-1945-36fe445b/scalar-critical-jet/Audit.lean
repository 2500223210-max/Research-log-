import GenericRigidity.Jets.ScalarCriticalJet

open GenericRigidity.Jets GenericRigidity.Jets.ScalarCriticalJet

#print axioms GenericRigidity.Jets.ScalarCriticalJet.Selected
#print axioms GenericRigidity.Jets.ScalarCriticalJet.Free
#print axioms GenericRigidity.Jets.ScalarCriticalJet.free_order
#print axioms GenericRigidity.Jets.ScalarCriticalJet.restriction
#print axioms GenericRigidity.Jets.ScalarCriticalJet.critical
#print axioms GenericRigidity.Jets.ScalarCriticalJet.span_ne_top_iff_mem_critical
#print axioms GenericRigidity.Jets.ScalarCriticalJet.rank_lt_one_iff_mem_critical
#print axioms GenericRigidity.Jets.ScalarCriticalJet.freeExtension
#print axioms GenericRigidity.Jets.ScalarCriticalJet.freeExtension_mem
#print axioms GenericRigidity.Jets.ScalarCriticalJet.freeEquiv
#print axioms GenericRigidity.Jets.ScalarCriticalJet.freeExtension_injective
#print axioms GenericRigidity.Jets.ScalarCriticalJet.range_freeExtension
#print axioms GenericRigidity.Jets.ScalarCriticalJet.quotientEquiv
#print axioms GenericRigidity.Jets.ScalarCriticalJet.degreeSplit
#print axioms GenericRigidity.Jets.ScalarCriticalJet.selectedEquiv
#print axioms GenericRigidity.Jets.ScalarCriticalJet.finrank_quotient
#print axioms GenericRigidity.Jets.ScalarCriticalJet.codim_gt

example : Module.finrank ℝ (OrdinaryJet 2 1 2 ⧸ critical 2 2) = 5 := by
  rw [finrank_quotient 2 (by decide : 2 ≤ 2)]
  decide

example : Module.finrank ℝ (OrdinaryJet 2 1 3 ⧸ critical 2 3) = 5 := by
  rw [finrank_quotient 2 (by decide : 2 ≤ 3)]
  decide
