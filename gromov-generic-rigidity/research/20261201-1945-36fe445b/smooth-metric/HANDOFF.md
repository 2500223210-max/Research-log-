# Analytic identification of the finite metric jet polynomial

Frozen `lean/GenericRigidity/Jets/SmoothMetric.lean` SHA256 `33c59cdf9a4b77822762642909545e9e87f5d4d9d597a3ba9fed1e480f12c6f0`. Inputs: the migrated Ordinary/MetricPolynomial/MetricJet definitions from e31ed878fe9fcc406a344d02ff1ff1c6155f3de1, SmoothCoordinates 6289cab6c98828e96f10d5ce58b4d84cd229663a1c286ac676c33066b29e622f, JetCongruence 409786b0770e0daf20f65e5b7ab6821095f2f64f24ac8479c0b7e4279e4b620d. No external branch's source adopted. Manuscript 98f2a08cd9771f65dffec2af562e912dc3ec6385, reviewed English source blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1, “A differential identity for the metric”, opening and “A relation of least order” (lines 48–60).

## Checked statement

For arbitrary n,q,s, a globally smooth function f from Fin n → ℝ to Fin q → ℝ, arbitrary point c and indices i,j,α (|α|≤s), `formalMetricJet_smoothJetAt` states precisely that the previously defined finite polynomial evaluated on the genuine (s+1)-jet of f equals the genuine α-coordinate derivative of the scalar function ∑ₐ ∂ᵢfᵃ ∂ⱼfᵃ at c. The evaluator is the existing formalMetricJet with its finite index variables. There is no cut-off, generic assumption or immersion assumption. `smoothMetricCoefficient_eq_fderiv` expresses the two factors by the ordinary Fréchet derivative of each component applied to its coordinate unit vector. `contDiff_smoothMetricCoefficient` establishes smoothness of this actual coefficient.

## Proof and truncation

- `smoothCoordinates` provides the all-order assignment at each x using counted directions in the Finsupp exponent multiset. It agrees definitionally with smoothJetAt on finite labels transported by ordinaryCoordinateInclusion. Mixed derivative independence proves that differentiating an assigned variable increments exactly its exponent. The proof uses a permutation of a word ending in i and the shifted-exponent word; the one new occurrence of i is checked by List.count and Finsupp.single.
- Every polynomial on the full formal-coordinate ring evaluates to a smooth scalar function on the smooth jet field, by induction on constants, addition and multiplication by a variable. A second such induction proves the chain rule `coordinatePartial_eval_smoothCoordinates` for the actual derivative of that function and the real evaluation of the existing algebraic derivation. The sum and product rules used here require smooth input functions. No derivation is postulated on arbitrary nonsmooth functions.
- The formal recursion applies the head differential operator on the outside; the frozen analytic partialWord applies the head direction first. Iterating the chain rule produces the reversed word. Since the evaluated polynomial is smooth, the proved analytic permutation theorem resolves the order difference. `eval_iteratedTotalDerivative_smoothCoordinates` holds for every polynomial and finite direction word.
- The order-zero formal metric evaluates to exactly the scalar product sum. Specializing the chain rule and applying the finite-to-full renaming identity gives the main theorem at c. The finite source bound s+1 follows from the already constructed finite polynomial.

## Scope and next bridges

These results give the actual analytic finite metric map in global ordinary Euclidean coordinates. The coordinate formula corresponds to the sum behind the standard Euclidean inner product. A direct theorem involving the separate manifold `pullbackMetric` API, open chart domains and coordinate changes still needs its own proof. Counting symmetric output labels, algebraic dependence, identification of minimal order and a surviving highest-order partial are independent mathematical tasks. No claim of global rigidity or completion of the polynomial-relation proof.

## Verification notes

Pinned Lean 4.36.0 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. The final frozen file passed `lake env lean -j1 GenericRigidity/Jets/SmoothMetric.lean` with no elaboration errors or warnings. The one failed intermediate simplification expanded the Finsupp multiset before its count formula could match. Rewriting the two list counts to exponent evaluations first resolved that proof and made the variable-shift argument direct.

Final targeted `lake build GenericRigidity.Jets.SmoothMetric` passed cleanly with 4571 jobs (build.log). `lake env lean -j1 ../research/20261201-1945-36fe445b/smooth-metric/Audit.lean` exited 0; all ten public declarations used only propext, Classical.choice and Quot.sound (Audit.txt). No sorry/admit/axiom in module source. No extra mathlib cache imports were needed for this module.

Subsequent coordination-only move: use `GenericRigidity.Jets.Ordinary.SmoothMetric` after the coordinator moved the byte-identical module to Jets/Ordinary/SmoothMetric.lean. All public Lean constant names and the recorded source SHA are unchanged. The module path Jets/SmoothMetric.lean is now free for the independently registered session 20261201-2029-4f0f24f0. The earlier build log remains a historical check of these same bytes. See the session-level aggregate validation for current-path evidence.
