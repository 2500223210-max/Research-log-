# Actual scalar columns and original model residual germs

Namespace GenericRigidity.Algebra.PrimaryScalarGerm. Fixed model source 4ce2d9c4a4c1ab5fbd9744d57f8136a6eb4f893d93cfdb80012449a3485557be and original-row bridge a1a047a6 (full SHA in handoff). Open the model notations as in PrimaryRowEquiv; d,k,s arbitrary natural numbers.

* scalarDerivativeColumn_primaryRow {k s} (hs : 2 ≤ s) {U : Set (GraphDomain k)} (hU : IsOpen U) {x} (hx : x ∈ U) (u) (hu : ContDiffOn ℝ ∞ u U) (r : Var k ⊕ HessianRow k) : Local.derivativeColumn hs (PrimaryModelKernel.scalarJet s x u 0) (primaryRow r) = Sum.elim (smoothData u x).1 (smoothData u x).2 r.
* originalResidual (hs : 2 ≤ s) (u : GraphDomain k → ℝ) (x : GraphDomain k) (r : Rest k) : ℝ := Local.eliminatedJet hs (selector k) (mapJet s x) (PrimaryModelKernel.scalarJet s x u 0) (restEquiv k r).
* originalResidual_eqOn (hs) (hU) (u) (hu) : (U ∩ torus k).EqOn (originalResidual hs u) (eliminatedSmooth u).
* originalResidual_germ (hs) (hU) (hc : (fun _ => 1) ∈ U) (u) (hu) : originalResidual hs u =ᶠ[𝓝 (fun _ => 1)] eliminatedSmooth u.
* vanishesThrough_originalResidual_iff (hs : 2 ≤ s) (d : ℕ) {U : Set (GraphDomain k)} (hU : IsOpen U) (hc : (fun _ => 1) ∈ U) (u : GraphDomain k → ℝ) (hu : ContDiffOn ℝ ∞ u U) : VanishesThrough d (fun _ => 1) (originalResidual hs u) ↔ VanishesThrough d (fun _ => 1) (eliminatedSmooth u).

The Rest output on both sides uses the explicit restEquiv at every x. The nonzero-coordinate torus supplies an open neighborhood; no inversion at singular points and no k>0 hypothesis. Kernel membership / unique coefficient composition is assigned to the other worker.
