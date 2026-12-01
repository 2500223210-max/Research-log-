# Ordinary coordinate germs and localization

Module GenericRigidity/Jets/LocalGerms.lean, SHA256 da8957dad656a7a93737e42347df1a0f51c46ed82d4ed7c0c7622af12f9f24cf. Baseline e31ed878fe9fcc406a344d02ff1ff1c6155f3de1, Lean 4.36.0, mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Frozen inputs SmoothResidual 66911560a2eb3d413b88bc341d40deff142856c9426e411683207c19dc6e9b66, SmoothMetric 33c59cdf9a4b77822762642909545e9e87f5d4d9d597a3ba9fed1e480f12c6f0, Reuse 79d3c6d4842e02657d89992f564787c48d22c08fc5219acd2774270e2a1d9b9a. Paper 98f2a08cd9771f65dffec2af562e912dc3ec6385, blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1, local coordinate metric and finite scalar graph paragraphs.

## Statements and scope

- coordinatePartial_congr_germ differentiates genuinely equal germs on the coordinate line: the update function is continuous and sends the marked coordinate back to the marked point. It pulls an ambient germ equality back to the line, where mathlib's deriv_eq applies. The conclusion is again equality on a neighborhood by eventual neighborhood congruence, hence iteration gives partialWord_congr_germ for arbitrarily long words. Neither result requires differentiability. The proof also yields germ invariance for the vector ordinary jet, scalar extraction, smooth graph L and its residuals, and the coordinate metric.
- exists_global_smooth_of_contDiffOn: given any open U, c∈U and a map f smooth on U, choose a closed ball about c contained in U. Apply the existing smooth-cutoff theorem to the singleton {c} inside the ball. The product b(x) • f(x) agrees with f on a neighborhood of c. At every point in the closed ball f is smooth on the ambient neighborhood U; outside the closed ball the product is identically zero near the point, regardless of f there. Target F may be an arbitrary real normed space; the source is a finite-dimensional real normed space. This is a global representative of one germ and does not extend f on the whole open set.
- smoothGraphResidual_eq_finiteGraphResidual_on and formalMetricJet_smoothJetAt_on now apply to chart functions smooth on any open neighborhood of c. localResidualJets_eq_ker identifies the actual chart-smooth jets with vanishing marked residuals with the original finite polynomial residual kernel. Its real dimension is n(n+1)/2 by the earlier finrank theorem (k=n−2, D=n+2, N=n(n+1)/2−1). For the metric array n,q,s are unrestricted; the output uses derivatives through s of true coordinate metric coefficients, evaluated on the (s+1)-jet. The fixed marked coordinate domain is used, with no immersion hypothesis or comparison-map proximity.

## Boundary discovered in mathlib

The bare predicate ContDiffAt ℝ ∞ f c is equivalent in this mathlib to a separate statement for every finite order. Its eventually lemma expressly requires an order different from ∞. The proof therefore takes ContDiffOn ℝ ∞ f U on one actual open neighborhood; this is furnished by a smooth coordinate representative with unrestricted values outside the chart. It does not take an unjustified intersection of infinitely many neighborhoods to derive a single smooth germ. A cutoff guaranteed only to equal one *at* c is also insufficient, since products would affect higher derivatives; the chosen project cutoff equals one on a whole neighborhood.

This local step does not supply geometric row equivalence for the eliminated E_f system, generic rank transfer, or genericity/global rigidity. The finite metric cancellation/pullback tensor comparison on manifolds is a different module.

## Checks

From the lean directory with the pinned toolchain bin directory first on PATH:
```sh
lake build GenericRigidity.Jets.LocalGerms
lake env lean ../research/20261201-1945-36fe445b/local-germs/Audit.lean
```
The module build completed (5903 jobs) with no warnings in LocalGerms. Imported Reuse replays its established informational API probes. The audit input covers all eleven public declarations. See axioms.txt for exact output. The earlier direct Lean check of the initial ten declarations also passed. No custom axioms or admitted proofs are used.
