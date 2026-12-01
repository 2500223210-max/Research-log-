# Polynomial derivative descent — first checked milestone

`Jets/PolynomialDescent.lean` proves that every nonconstant real polynomial has a nonzero partial derivative maximal in any prescribed natural-number order on its variables. The variable type can be infinite: finite polynomial support suffices. Every nonzero polynomial has a finite chain of such derivatives ending in a nonzero constant, with length bounded by its original total degree.

Actual pinned command: `lake build GenericRigidity.Jets.PolynomialDescent`, Lean 4.36.0 / mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Result: success, 5031 jobs. The first attempt failed because this version names the strong-induction alternative `ind`, rather than `h`; correcting the pattern resolved the elaboration failure without changing the statement.

This proves the algebraic choice and termination step in Section 4 of the fixed manuscript. Choosing a variable maximal among all components is stronger than the needed maximality within the chosen component and is valid. No avoidance, geometric derivative compatibility, or semialgebraic dimension result is claimed. Axiom inspection and the combined project-entry check will be recorded with the checkpoint. The root-owned JetAlgebra aggregate now imports this module; the coordinator-owned entry is still unchanged.
