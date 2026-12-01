# Ordinary coordinate jets and Taylor realization

Source: `lean/GenericRigidity/Jets/Ordinary.lean`, SHA256 `3da70b958f9edbeac16d38dc81af3ce312585c93dc3609f6659648706a793fb7`. Session and branch as registered in Danus. Paper `98f2a08cd9771f65dffec2af562e912dc3ec6385`, blob `00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1`, lines 50–57 and 139–140. The contributions are local Euclidean algebra and analysis for all natural n, q, s, including zero dimensional cases. They concern a marked point in fixed coordinates, have no immersion or compactness hypotheses, and make no claims about genericity, comparisons or quotient topologies.

## Implemented claims

- `MultiIndex n s` consists of multiplicity functions on Fin n of total mass at most s. Adding a slack coordinate gives a symmetric multiset of degree s on n+1 labels. The sum of dimensions of the q scalar coordinate spaces gives `finrank_ordinaryJet`, exactly q times choose(n+s,n).
- `taylorPolynomial` sums monomials using the usual product of coordinate factorials. `coeff_taylorPolynomial`, `recover_ordinary_coordinate`, `totalDegree_taylorPolynomial_le` and `taylorPolynomial_injective` are algebraic polynomial facts.
- `hasDerivAt_eval_update` computes the genuine derivative of a polynomial on each coordinate line by induction using the constant, sum and product rules. This supplies the analytic bridge. `partialWord_eval_zero` computes any iterated coordinate derivative of the evaluated polynomial, by the coefficient formula for polynomial partials. `partialWord_taylorPolynomial` recovers the prescribed coordinate for every word with the correct multiplicities. `directions` supplies one such word per multi-index, so the universal statement has no vacuity.
- `exists_contDiff_realizing_jet_at` gives one jointly smooth vector-valued map at any marked c, satisfying every prescribed ordinary derivative in every ordering. Its witness is evaluation of the above polynomials at displacement x−c. The source explicitly proves translation commutes with each coordinate slice derivative.
- These prove the mathematical content of the blueprint definition of local coordinates and the realization/dimension lemma's statement. The blueprint proof paragraph additionally calls for a general total derivative and product rule. Only the product rule for polynomial evaluation on slices has been used: a general analytic jet Leibniz formula for arbitrary smooth maps and metric jets still needs proof, as does identification with iterated Fréchet derivatives for use by the strong topology interface. The manuscript's D=n+2 scalar kernel also requires the diagonal equations and their prolongation. No independent review by this author.

## Reproduction

From `gromov-generic-rigidity/lean`, export `PATH=/workspace/scratch/671119e70aa9/lean-4.36.0-linux/bin:$PATH`. Pinned Lean 4.36.0, mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842.

1. `lake build Mathlib.Data.Sym.Card` compiled its one missing dependency target from pinned source.
2. `lake build GenericRigidity.Jets.Ordinary` completed cleanly, reporting 4457 jobs.
3. `lake env lean ../research/20261201-1945-36fe445b/ordinary-jets/Audit.lean` exited 0. The verbatim results in `Audit.txt` audit 31 named declarations. All use only propext, Classical.choice and Quot.sound; theorem dependencies also cover the finite-type instance. A source scan found zero occurrences of standalone sorry, admit or axiom.
4. No changes to the pin, root imports, coordinator modules, or original manuscript.

## Failed approaches and prerequisites

- The initially guessed historic Real.Basic path lacked a cached object. The current Basic.Real.Basic import suffices. No broad cache download or version change was needed.
- Bounding each exponent separately proves finiteness but counts too many indices. The exact cardinality uses slackEquiv and mathlib's symmetric-power count.
- Replacing analytic derivatives by coefficient extraction alone would only establish an algebraic left inverse. The polynomial derivative argument above supplies the missing analytic fact. In Lean the derivative of pointwise multiplication also required unfolding Pi.mul_def to match the univariate product rule.
- Optional next bridge: use coordinatePartial_translate and partialWord_eval_zero to show the vanishing of all jet coordinates of a bounded-degree polynomial forces the polynomial to vanish. This would help the separately owned truncated scalar kernel at the all-ones point.
