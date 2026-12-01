# Chart bad sets — interface v2

Owned root module: GenericRigidity/Exceptional/ChartBadSet.lean. Input bundles: actual finite ordinary jets from pinned Jets.Basic/Taylor; this session's PolynomialBadSet, JetTower, and AvoidanceOpenness.

For any compatible smooth chart e on a manifold modeled on Fin n → ℝ, any open U contained in its source, and a bundled smooth map to Fin q → ℝ: avoidance of a finite descent's criticalBadFiber on U implies U is contained in closure(U ∩ {x | R(jetAt s (f ∘ e.symm) (e x)) ≠ 0}). Smoothness is required only on the chart target. Arbitrary open families covering M then yield an open dense union of good points.

For any locally finite family of compact chart blocks and fixed order, avoidance of closed subsets in the actual ordinary-jet fibers is open in the existing strong finite-order and smooth topologies. This directly instantiates the derivative-tower result via the proved continuous projection.

Version 2 makes the finite-coordinate equivalences explicit: source `A : E ≃L[ℝ] (Fin n → ℝ)` and target `B : F ≃L[ℝ] (Fin q → ℝ)`. The actual ordinary jet is that of `B ∘ f ∘ e.symm ∘ A.symm` at `A (e x)`. The original source manifold, target norms and strong topology stay in `E`, `F`. Both chartwise good-point density and chart-family open dense unions now have direct versions in these original normed models. No implicit norm/model replacement or unproved coordinate equivalence is used.

The source-only chart coordinate conversion lemmas do not require a ChartedSpace instance; the smooth-map applications require the original compatible atlas. This removes unused section assumptions without changing the geometric claims.

The full v2 implementation and its assembled ChartAvoidanceSet initially passed the pinned `lake build` in chart-avoidance-attempt1.log (5831 jobs). A subsequent linter-only cleanup removes unused ChartedSpace assumptions and a redundant simp argument; its final source is checked again by the next bundle build.
