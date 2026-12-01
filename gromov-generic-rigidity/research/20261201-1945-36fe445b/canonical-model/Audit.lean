import GenericRigidity.Algebra.CanonicalModel
open GenericRigidity.Algebra.CanonicalModel
#print axioms dimension
#print axioms Target
#print axioms componentEquiv
#print axioms targetEquiv
#print axioms canonicalGraph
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
#print axioms span_row_one

example : dimension 0 = 2 := rfl
example : Submodule.span ℝ (Set.range (row (k := 0) (fun _ => 1))) = ⊤ := span_row_one 0
