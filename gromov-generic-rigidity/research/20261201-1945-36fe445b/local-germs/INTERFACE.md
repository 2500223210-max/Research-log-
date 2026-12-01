# Ordinary local germ interface (before implementation)
Namespace GenericRigidity.Jets.Ordinary. Source stage e31ed878 plus frozen SmoothResidual 66911560... and SmoothMetric 33c59cdf.... ℝⁿ = Fin n → ℝ. For all smooth chart hypotheses assume an actual open U with c∈U and ContDiffOn ℝ ∞ f U, exactly as for coordinate representatives in the paper.
```lean
theorem coordinatePartial_congr_germ (i : Fin n) (h : f =ᶠ[𝓝 c] g) :
  coordinatePartial i f =ᶠ[𝓝 c] coordinatePartial i g
theorem partialWord_congr_germ (w : List (Fin n)) (h : f =ᶠ[𝓝 c] g) :
  partialWord w f =ᶠ[𝓝 c] partialWord w g
theorem exists_global_smooth_of_contDiffOn {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [FiniteDimensional ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F] {U : Set E} {c : E} {f : E → F}
  (hU : IsOpen U) (hc : c ∈ U) (hf : ContDiffOn ℝ ∞ f U) :
  ∃ g : E → F, ContDiff ℝ ∞ g ∧ g =ᶠ[𝓝 c] f
theorem smoothGraphResidual_eq_finiteGraphResidual_on (k : ℕ) {U : Set (GraphDomain k)} {c : GraphDomain k}
  {u : GraphDomain k → ℝ} (hU : IsOpen U) (hc : c ∈ U) (hu : ContDiffOn ℝ ∞ u U) :
  smoothGraphResidual k c u = finiteGraphResidual k c (graphScalarJet (k+4) c u)
theorem formalMetricJet_smoothJetAt_on {f : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}
  {c : Fin n → ℝ} (hU : IsOpen U) (hc : c ∈ U) (hf : ContDiffOn ℝ ∞ f U)
  (α : MultiIndex n s) (i j : Fin n) :
  formalMetricJet (smoothJetAt (s+1) f c) i j α =
    partialWord (directions α) (smoothMetricCoefficient f i j) c
```
No smoothness hypothesis for germ congruence. A finite-dimensional smooth cutoff equals one on a neighborhood of c and vanishes outside a closed neighborhood contained in U. Multiplication by this cutoff gives a globally smooth representative. For the ∞ notation mathlib contDiffAt_infty quantifies over finite orders; ContDiffAt.eventually excludes ∞. No inference from bare pointwise ContDiffAt ℝ ∞ f c to one smooth neighborhood. Local coordinates are totalized arbitrarily outside their source and the results are invariant under that choice.
