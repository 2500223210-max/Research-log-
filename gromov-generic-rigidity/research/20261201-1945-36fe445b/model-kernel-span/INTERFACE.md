# Explicit model kernel span, frozen before implementation

Namespace GenericRigidity.Algebra.ModelElimination, importing frozen ModelElimination c17b5892b5bc8ea49eccb8efd6322d3c09ecda0aa42a6105caf5cd7f2517eaca. With J k := OrdinaryJet (k+2) 1 (k+4), center ones, Component := GraphGeometry.Component:
```lean
def affineGraphPolynomial (j : Option (Component k)) : ScalarModel.Poly k :=
  j.elim 1 GraphGeometry.graphPolynomial
def affineGraphJet (j : Option (Component k)) : J k :=
  graphScalarJet (k+4) (fun _ => 1) (graphEval (affineGraphPolynomial j))
theorem affineGraphJets_linearIndependent (k : ℕ) : LinearIndependent ℝ (affineGraphJet (k := k))
theorem eliminatedJetKernel_eq_span (k : ℕ) :
  eliminatedJetKernel k = Submodule.span ℝ (Set.range (affineGraphJet (k := k)))
theorem exists_affineGraphJet_of_vanishes_on {U : Set (GraphDomain k)}
  (hU : IsOpen U) (hc : (fun _ => 1) ∈ U) (u : GraphDomain k → ℝ) (hu : ContDiffOn ℝ ∞ u U)
  (hz : VanishesThrough (k+2) (fun _ => 1) (eliminatedSmooth u)) :
  ∃ (b : ℝ) (a : Component k → ℝ), graphScalarJet (k+4) (fun _ => 1) u =
    b • affineGraphJet none + ∑ j, a j • affineGraphJet (some j)
```
Establish actual polynomial membership by graphPolynomial_solves, then recover every generator from its actual Taylor jet. For independence use linear first/second derivative evaluation at ones with the frozen graphDerivativeColumns_linearIndependent, and constant evaluation to finish. Kernel dimension and independence imply full span including k=0. No assumption about arbitrary map jet rank/minors, or a neighborhood-wide constant coefficient identity for a general smooth function.
