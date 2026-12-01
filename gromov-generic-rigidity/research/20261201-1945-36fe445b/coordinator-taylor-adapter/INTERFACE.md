# Coordinator Taylor adapter

Fixed coordinator source 33b5523dc4709e2c9c72c82eea97a9a23e98461c (TaylorTranslation and TaylorPerturbation). No TaylorRecovery in that fixed source. Namespace GenericRigidity.Jets.Ordinary. Let U be primary s-jets on D=Fin n→ℝ with values V=Fin q→ℝ.

* parameterPolynomial_eq_taylorValue (u : U) (x : D) : parameterPolynomial u x = Whitney.taylorValue u x.
* parameterJetEquiv_eq_translateJet (c : D) (u : U) : parameterJetEquiv n q s c u = Whitney.translateJet c u.
* solveParameter_eq_translateJet (f : D → V) (J : U) (c : D) : solveParameter s f (J,c) = Whitney.translateJet (-c) (J - Jets.jetAt s f c).
* blockChartMap X Y e f y := Y.symm (f (e.symm (X.symm y))), for coordinate equivalences X:E≃L D and Y:V≃L F.
* blockChartMap_perturbation_germ P u hx : blockChartMap X Y chart (P.family u) =ᶠ[𝓝 c] blockChartMap X Y chart f + parameterPolynomial u, where c=X(chart x), hx:x∈C.block i.
* jetAt_blockChartMap_perturbation P u hx : Jets.jetAt s (blockChartMap X Y chart (P.family u)) c = Jets.jetAt s (blockChartMap X Y chart f) c + Whitney.translateJet c u.

The coordinate equivalences allow genuine Euclidean L2 instantiations. Local background smoothness is proved from the maximal-atlas chart, with no global chart extension. The compact family and its cutoff agreement come from coordinator source. Use established jet locality. No incidence or avoidance statement.
