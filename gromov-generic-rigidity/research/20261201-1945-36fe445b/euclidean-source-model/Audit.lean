import GenericRigidity.Algebra.EuclideanSourceModel
open GenericRigidity.Algebra.EuclideanSourceModel
#print axioms Source
#print axioms sourceCoordinates
#print axioms graph
#print axioms coordinate_apply
#print axioms coordinate_jet
#print axioms fderiv_apply
#print axioms mvfderiv_injective
#print axioms firstRow
#print axioms secondRow
#print axioms firstRow_transport
#print axioms secondRow_transport
#print axioms row
#print axioms row_transport
#print axioms span_row
#print axioms ones
#print axioms span_row_one

example : Submodule.span ℝ (Set.range (row (ones 0))) = ⊤ := span_row_one 0
