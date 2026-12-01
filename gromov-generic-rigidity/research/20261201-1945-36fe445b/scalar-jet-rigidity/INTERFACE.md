# Primary scalar jet avoidance to one global motion

Inspected e4c 6b73286's complete RankFrameBridge and JetTower/RankJet interfaces. Their general bridge uses their selector and derivativeColumnsInChart. This module uses only the published primary jetAt coordinate words at lengths one and two and the frozen scalar-specific restriction. It does not define an enumeration or a higher-target rank bridge.

Namespace GenericRigidity. Let V n=EuclideanSpace ℝ (Fin n), C n=(Fin n→ℝ). The public chartScalarJet (f : M→V 1) (e : OpenPartialHomeomorph M (V n)) (x : M) : Jets.OrdinaryJet n 1 2 is jetAt 2 (fun y a => f (ordinaryChartParam e y) a) (WithLp.ofLp (e x)). Thus input derivative words are in ordinary Pi coordinates, and output entries are the actual L² target coordinates. 
* isClosed_scalarCriticalJet n s : IsClosed (ScalarCriticalJet.critical n s : Set (Jets.OrdinaryJet n 1 s)).
* span_directionalColumn_of_chartScalarJet (f e x) (h : chartScalarJet f e x ∉ critical n 2) : Submodule.span ℝ (range (fun d => directionalColumn d (f ∘ e.symm) (e x))) = ⊤.
* euclideanScalar_motion_of_chartJet_avoidance (f g : C∞(M,V 1)) (hgf : pullbackMetric g = pullbackMetric f) (h : ∀ x, chartScalarJet f (chartAt (V n) x) x ∉ critical n 2) gives one Q,b for all points of a preconnected boundaryless smooth source. No compactness or nonemptiness. For the algebra-to-derivative direction only, unconditional chain rules for source/target continuous linear equivalences handle total chart expressions; the final bundle imposes smoothness and uses points within their centered charts.
