import GenericRigidity.Algebra.ModelKernelSpan

#print axioms GenericRigidity.Algebra.ModelElimination.affineGraphPolynomial
#print axioms GenericRigidity.Algebra.ModelElimination.affineGraphJet
#print axioms GenericRigidity.Algebra.ModelElimination.affineGraphPolynomial_mem
#print axioms GenericRigidity.Algebra.ModelElimination.representative_affineGraphJet
#print axioms GenericRigidity.Algebra.ModelElimination.affineGraphJet_mem
#print axioms GenericRigidity.Algebra.ModelElimination.affineGraphJets_linearIndependent
#print axioms GenericRigidity.Algebra.ModelElimination.eliminatedJetKernel_eq_span
#print axioms GenericRigidity.Algebra.ModelElimination.exists_affineGraphJet_of_vanishes_on

open GenericRigidity.Algebra.ModelElimination
open GenericRigidity.Algebra.GraphGeometry
example : Fintype.card (Option (Component 0)) = 3 := by
  rw [Fintype.card_option, card_component]
example : LinearIndependent ℝ (affineGraphJet (k := 0)) := affineGraphJets_linearIndependent 0
example : eliminatedJetKernel 0 = Submodule.span ℝ (Set.range (affineGraphJet (k := 0))) :=
  eliminatedJetKernel_eq_span 0
