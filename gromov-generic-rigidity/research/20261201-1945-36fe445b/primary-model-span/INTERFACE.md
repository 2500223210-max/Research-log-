# Frozen primary model span interface

Namespace GenericRigidity.Algebra.PrimaryModelSpan. All jets below are primary Finsupp jets and c is the vector of ones. Set n=k+2, D=k+4; there is one scalar output coordinate.

* generator {k} (j : Option (GraphGeometry.Component k)) : Jets.OrdinaryJet (k+2) 1 (k+4) is PrimaryModelKernel.scalarJet D c of the actual graph polynomial indexed by j, with none the constant 1.
* transport_generator j : Ordinary.primaryJetEquiv _ _ _ (generator j) = ModelElimination.affineGraphJet j.
* generators_linearIndependent k : LinearIndependent ℝ (generator (k := k)).
* kernel_eq_span k : LinearMap.ker (PrimaryModelKernel.residual k c) = Submodule.span ℝ (Set.range (generator (k := k))).
* exists_generator_of_vanishes_on hU hc u hu hz : ∃ (b : ℝ) (a : GraphGeometry.Component k → ℝ), PrimaryModelKernel.scalarJet D c u = b • generator none + ∑ j, a j • generator (some j).

Inputs: PrimaryModelKernel at af24bcbc6597cfa9796030f47d6281de52119dc65788f7fac20d876034c18002 and ModelKernelSpan at 3f92d9247bcfa1645c748e4a09feb8543407e5a20afe7b11e18520a6aaf19e16. hU : IsOpen U, hc : c ∈ U, hu : ContDiffOn ℝ ∞ u U, hz : VanishesThrough n c (ModelElimination.eliminatedSmooth u). The generators are indexed by one extra position and the N graph components with N=n(n+1)/2−1.
