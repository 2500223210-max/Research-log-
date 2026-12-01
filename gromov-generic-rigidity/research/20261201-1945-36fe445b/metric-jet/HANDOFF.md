# Finite ordinary metric-coordinate connection

Module Jets/MetricJet.lean, SHA256 ded16905ad4ab8cd52eae44ea47e1d5922bd4dbdb762f863c9469aa27b2a90f3. Inputs are stage-1 Ordinary.lean and MetricPolynomial.lean in commit a14665f9279663657b4a04e735eb835655d1db75, fixed manuscript blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1.

The bounded all-order coordinate subtype is now explicitly equivalent to Fin q × MultiIndex n s and has q*choose(n+s,n) elements. Directions realize the order bound exactly by their length. Every order-s formal metric jet coefficient is represented by an actual MvPolynomial in the finite ordinary map-jet coordinates through s+1. The definition uses the standard supported-subalgebra equivalence, then explicit coordinate renaming. Both its symmetry and exact renaming/evaluation relation with the all-order expression are proved. `formalMetricJet` evaluates this polynomial on OrdinaryJet n q (s+1), retaining both symmetric metric indices for a transparent API.

Pinned `lake build GenericRigidity.Jets.MetricJet` passed (4461 jobs). The twelve named declaration/instance audits are in Audit.lean/Audit.txt; all use at most propext, Classical.choice and Quot.sound. Different-author review is in finite-determinacy/REVIEW_METRIC_JET.md when completed.

This is still the formal polynomial metric map. A proof identifying it with the ordinary derivatives of an arbitrary smooth map's Euclidean pullback has not been added. No existence or least-order theorem for a nonzero universal relation, no tensor bundle identification, and no assertion that the polynomial ring is finite-dimensional is made. The first-order Leibniz formula lives in the preceding module. The whole-iterate quadratic total-degree bound remains a next algebraic task.

Compilation repairs: the short `Prod.ext rfl` application could not infer the dependent subtype equivalence's products; spelling out both component goals compiled. The pinned library names the renaming composition theorem `rename_rename`, not `rename_comp`; the checked proof uses the actual available theorem. No changed dependency pin, extra axiom, proof placeholder, or modified shared definition was needed.
