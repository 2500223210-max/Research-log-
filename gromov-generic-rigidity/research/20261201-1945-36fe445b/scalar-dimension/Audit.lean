import GenericRigidity.Algebra.ScalarDimension

open GenericRigidity.ScalarModel

#print axioms GenericRigidity.ScalarModel.card_graphExponents
#print axioms GenericRigidity.ScalarModel.finrank_solutionSpace
#print axioms GenericRigidity.ScalarModel.finrank_solutionSpace_eq_target_succ

example : Module.finrank ℝ (solutionSpace 0) = 3 := by rw [finrank_solutionSpace]; decide
example : Module.finrank ℝ (solutionSpace 1) = 6 := by rw [finrank_solutionSpace]; decide
example : Module.finrank ℝ (solutionSpace 2) = 10 := by rw [finrank_solutionSpace]; decide
