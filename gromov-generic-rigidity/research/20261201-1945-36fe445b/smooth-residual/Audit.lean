import GenericRigidity.Algebra.SmoothResidual

#print axioms GenericRigidity.Jets.Ordinary.GraphDomain
#print axioms GenericRigidity.Jets.Ordinary.graphAxis
#print axioms GenericRigidity.Jets.Ordinary.graphPartial
#print axioms GenericRigidity.Jets.Ordinary.smoothGraphMixed
#print axioms GenericRigidity.Jets.Ordinary.smoothGraphL
#print axioms GenericRigidity.Jets.Ordinary.smoothGraphResidual
#print axioms GenericRigidity.Jets.Ordinary.graphEval
#print axioms GenericRigidity.Jets.Ordinary.graphPartial_eval
#print axioms GenericRigidity.Jets.Ordinary.smoothGraphMixed_eval
#print axioms GenericRigidity.Jets.Ordinary.smoothGraphL_eval
#print axioms GenericRigidity.Jets.Ordinary.smoothGraphResidual_poly
#print axioms GenericRigidity.Jets.Ordinary.graphEval_representative
#print axioms GenericRigidity.Jets.Ordinary.partialWord_graphEval_representative
#print axioms GenericRigidity.Jets.Ordinary.graphScalarJet
#print axioms GenericRigidity.Jets.Ordinary.graphScalarJet_representative
#print axioms GenericRigidity.Jets.Ordinary.smooth_graphEval
#print axioms GenericRigidity.Jets.Ordinary.partialWord_graphScalarJet_matches
#print axioms GenericRigidity.Jets.Ordinary.contDiff_graphPartial
#print axioms GenericRigidity.Jets.Ordinary.contDiff_graphAxis
#print axioms GenericRigidity.Jets.Ordinary.contDiff_smoothGraphMixed
#print axioms GenericRigidity.Jets.Ordinary.smoothGraphL_eq_unordered
#print axioms GenericRigidity.Jets.Ordinary.exists_smooth_solution_of_mem_finiteGraphKernel
#print axioms GenericRigidity.Jets.Ordinary.smoothGraphResidual_congr
#print axioms GenericRigidity.Jets.Ordinary.smoothGraphResidual_eq_finiteGraphResidual
#print axioms GenericRigidity.Jets.Ordinary.smoothResidualJets_eq_ker

open GenericRigidity.Jets.Ordinary
open scoped ContDiff
example (c : GraphDomain 0) (u : GraphDomain 0 → ℝ) (h : ContDiff ℝ ∞ u) :
    smoothGraphResidual 0 c u = finiteGraphResidual 0 c (graphScalarJet 4 c u) :=
  smoothGraphResidual_eq_finiteGraphResidual 0 c u h
example (k : ℕ) (u : GraphDomain k → ℝ) (h : ContDiff ℝ ∞ u) :
    smoothGraphResidual k (fun _ => 1) u =
      finiteGraphResidual k (fun _ => 1) (graphScalarJet (k+4) (fun _ => 1) u) :=
  smoothGraphResidual_eq_finiteGraphResidual k _ u h
