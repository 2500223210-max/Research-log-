import GenericRigidity.Jets.JetEvaluation

open GenericRigidity.Jets GenericRigidity.Jets.Ordinary
open scoped ContDiff

#print axioms jetAt_add_on
#print axioms jetAt_add_parameterPolynomial_on
#print axioms hasFDerivAt_jetAt_add_parameterPolynomial_on
#print axioms existsUnique_parameter_jetAt_on

example (f : (Fin 0 → ℝ) → Fin 0 → ℝ) (hf : ContDiff ℝ ∞ f)
    (c : Fin 0 → ℝ) (target : GenericRigidity.Jets.OrdinaryJet 0 0 0) :
    ∃! u : GenericRigidity.Jets.OrdinaryJet 0 0 0, jetAt 0 (f + parameterPolynomial u) c = target :=
  existsUnique_parameter_jetAt_on 0 isOpen_univ (Set.mem_univ _) hf.contDiffOn target
