# Jet evaluation on a perturbed smooth background

Frozen against the upstream author's stage-4 signature for GenericRigidity.Jets.Ordinary.parameterPolynomial u x = (fun a => eval x (Jets.taylorPolynomial u a)) and parameterJetEquiv n q s c : Jets.OrdinaryJet n q s ≃L[ℝ] Jets.OrdinaryJet n q s. The upstream parameterJetEquiv_apply identifies its value at u with jetAt s (parameterPolynomial u) c. The upstream author owns those definitions, their joint smoothness and pure parameter derivative; I own Jets/JetEvaluation.lean for the translated family.

In namespace GenericRigidity.Jets.Ordinary, put E=Fin n → ℝ, F=Fin q → ℝ, P=Jets.OrdinaryJet n q s. For U : Set E open, c∈U, hf : ContDiffOn ℝ ∞ f U, prove:

* jetAt_add_on (s) hU hc hf hg : Jets.jetAt s (f+g) c = Jets.jetAt s f c + Jets.jetAt s g c.
* jetAt_add_parameterPolynomial_on (s) hU hc hf (u : P) : Jets.jetAt s (f+parameterPolynomial u) c = Jets.jetAt s f c + parameterJetEquiv n q s c u.
* hasFDerivAt_jetAt_add_parameterPolynomial_on (s) hU hc hf (u : P) : HasFDerivAt (fun v : P => Jets.jetAt s (f+parameterPolynomial v) c) (parameterJetEquiv n q s c).toContinuousLinearMap u.
* existsUnique_parameter_jetAt_on (s) hU hc hf (target : P) : ∃! u : P, Jets.jetAt s (f+parameterPolynomial u) c = target.

Arbitrary c and raw chart-coordinate f are allowed. No assumptions about mapping-space topology, support, dense avoidance or uniformity in c are imposed. The coordinator's registered Topology/Neighborhoods, JetConditions, OrdinaryJets and ChartCover remain independent.
