# Minimal adapter to the coordinator's primary Finsupp jets

Read-only source comparison, not an implemented adapter or adoption of another branch. Main a0db9dac09ea6ec01172ec5395abc9c8d91689c9 chooses the 58c705c4 API. I read the fixed branch origin/lean-jet-algebra-20261201-1941-58c705c4 at 87df046f42e62460684752d3eba177b4ca66ab14, its Basic, Taylor, and Dimension source declarations and proofs. Fixed upstream module blobs are:

| Module in GenericRigidity.Jets | Git blob | Needed for |
|---|---|---|
| Basic | a3f92886e01930d941024dcdd94ed2e1181cb58d | Primary bounded exponent types and jet arrays |
| Taylor | 9cccd070cd09b31dce4a2196c78b13b85812469a | Primary factorial, Taylor polynomial, coordinatePartials and jetAt comparisons only; imports Basic |
| Dimension | b23df18bb506b0efd77cdcb7a2d7a56a2c6d0b0f | Not needed for any of these adapters |

Primary Basic's `Jets.MultiIndex n` is the full Finsupp type; the source of an equivalence of *bounded* indices must be `Jets.JetIndex n s`. Its proof of cardinality decomposes the bounded type by exact orders using the Finsupp antidiagonal. Our independent slack-coordinate count gives the same binomial, but equality of cardinalities alone does not identify coordinate data. Fix the explicit coordinate-preserving equivalences, in a new scoped integration namespace (write P = GenericRigidity.Jets, O = GenericRigidity.Jets.Ordinary for the table):

```lean
primaryIndexEquiv (n s : ℕ) : P.JetIndex n s ≃ O.MultiIndex n s
primaryJetEquiv (n q s : ℕ) : P.OrdinaryJet n q s ≃ₗ[ℝ] O.OrdinaryJet n q s
```

The index map sends m to i ↦ m.val i. Its inverse sends α to O.exponent α; that is Finsupp.equivFunOnFinite.symm α.val. The relation P.order m.val = ∑ i, m.val i follows from Finsupp.sum_fintype with g i 0 = 0. Round trips use Finsupp.ext and function extensionality. The forward jet map sends u to (fun a α => u a ((primaryIndexEquiv n s).symm α)), and the inverse uses the forward index map. It is ℝ-linear by pointwise addition/scalar multiplication. This construction works for q,n,s=0 and changes no values.

Primary `multiFactorial m` is the Nat product of coordinate factorials on an unbounded Finsupp; local `multiFactorial α` is exactly that product for the bounded coordinate function. After matching i-entries they agree as Nat and therefore after cast. For every primary u and a,
```lean
O.taylorPolynomial (primaryJetEquiv n q s u) a = P.taylorPolynomial u a
```
should follow by reindexing the finite sum along primaryIndexEquiv. Exponents, scalar coefficients and their division by factorial coincide term by term, including zero components; no normalization factor should be applied to u in the adapter. A comparison of formal coefficients only on bounded exponents would also require a support/degree argument for those outside the bound; reindexing the whole sum avoids that extra premise.

For actual smooth maps f and points c, the desired equality is
```lean
primaryJetEquiv n q s (P.jetAt s f c) = O.smoothJetAt s f c
```
under ContDiff ℝ ∞ f. P.coordinatePartials uses fderiv f applied to Pi.single i 1; O.partialWord uses the ordinary derivative on a coordinate line. Both consume the head of the word first. Induction on the word, O.coordinatePartial_eq_fderiv, and O.contDiff_coordinatePartial prove equality on smooth components. For the reindexed bounded α, both chosen words are formed from (O.exponent α).toMultiset.toList. Thus there is no need to choose or prove a new word ordering. The primary branch's Taylor source proves one version of the equality on polynomial realizations; that statement by itself would not yield arbitrary smooth compatibility.

For formal transfer of the local finite graph kernel to the primary domain use
```lean
(O.finiteGraphResidual k c).comp (primaryJetEquiv (k+2) 1 (k+4)).toLinearMap
```
as the primary residual. Its kernel is the comap of the existing kernel by a linear equivalence, giving a kernel linear equivalence and the same real finrank. Required additional local import: GenericRigidity.Algebra.FiniteJetKernel. No upstream Metric, ScalarModel, JetAlgebra or Dimension import is required for this transport. This creates the primary-domain version of our residual; equality with an independently defined primary prolongation operator would need an additional comparison theorem. Source algebra dimension formulas and the nonzero relation do not enter the construction.

The smallest proposed implementation-layer imports are primary Basic and local Ordinary for pure reindexing; primary Taylor and local SmoothCoordinates for smooth jet/Taylor comparisons; and the local finite-kernel module only for its final corollary. The primary source subset is already a dependency of the coordinator's pipeline. Wait for a reviewed common checkout or fixed source bundling decision before attempting a combined proof; no foreign source was copied into the repo or imported as an artifact of this note.
