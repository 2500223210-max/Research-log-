import GenericRigidity.Algebra.PrimaryModelSpan
import GenericRigidity.Statement
import GenericRigidity.Topology.Basic

open GenericRigidity GenericRigidity.Algebra GraphGeometry

example : Fintype.card (Option (Component 0)) = 3 := by
  rw [Fintype.card_option, card_component]

#check Whitney.strongTopology_eq_iInf_atOrder
#check Whitney.strongTopology_eq_weakTopology
#check genericMetricRigidity_of_isEmpty
#check pullbackMetric_eq_iff
#print axioms PrimaryModelSpan.kernel_eq_span
