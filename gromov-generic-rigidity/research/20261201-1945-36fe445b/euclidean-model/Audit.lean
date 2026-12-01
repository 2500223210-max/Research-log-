import GenericRigidity.Algebra.EuclideanModel

open GenericRigidity.Algebra.EuclideanModel
#print axioms graphMap
#print axioms graphMap_apply
#print axioms finrank_target
#print axioms fderiv_horizontal
#print axioms fderiv_injective
#print axioms mvfderiv_injective
#print axioms firstRow
#print axioms secondRow
#print axioms firstRow_apply
#print axioms secondRow_apply
#print axioms row
#print axioms span_row

example : Module.finrank ℝ (Target 0) = 2 := finrank_target 0
example : Submodule.span ℝ (Set.range (row (k := 0) (fun _ => 1))) = ⊤ :=
  span_row _ (by simp)
