# Polynomial bad fiber family — interface v1

Owned by root: GenericRigidity/Exceptional/PolynomialBadSet.lean. Dependencies fixed to this session's checked polynomial-descent/total-derivative modules and Jets.Basic/Taylor at 87df046f42e62460684752d3eba177b4ca66ab14.

For R,S in MvPolynomial (Fin q × JetIndex n s) ℝ define criticalBadFiber R S as the ordinary closure in (Fin q × JetIndex n (s+1)) → ℝ of {z | eval z (rename liftJetVariable R)=0 ∧ eval z (rename liftJetVariable S)≠0 ∧ ∀i, eval z (totalDerivative i R)=0}.

Planned theorems: this fiber is closed; for a finite chain ending at a nonzero constant, avoidance by actual smooth ordinary jets implies the initial polynomial is nonzero densely on an open coordinate domain; every nonzero polynomial supplies such a finite chain by the maximal-order descent already proved. The actual total derivative formula is proved, not a hypothesis.

This addresses construction and fixed-map density, not codimension or mapping-space density. Every closure is in the finite jet fiber. Codimension of the smooth locus and dimension of its closure remain separate obligations.
