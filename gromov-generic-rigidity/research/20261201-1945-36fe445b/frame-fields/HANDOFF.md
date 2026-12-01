# Stage 2 frame-field handoff

Session 20261201-1945-36fe445b; branch lean-jet-kernel-gluing-20261201-1945-36fe445b merged coordinator a70eb477b7119c7ea3c8ac5c91cdf8f69fa71497. Pinned English paper commit 98f2a08cd9771f65dffec2af562e912dc3ec6385, blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1, Section 4 “Extending the motion”. FrameFields source SHA256 75064f6bbcd9f8bd10436aa8f092d7a36bdeb9af7d2e0b3c3f3a5a8b6df827d8. Input DenseGluing source SHA256 dd23ff26841e6fffdc5235dc4cd8174ab56ecdd63d65081f79167e72f0f093af.

## End-to-end conclusion

The last two declarations prove the global-motion implication on a fixed, preconnected, smooth boundaryless real manifold. The target is a finite-dimensional real normed vector space (take the Euclidean norm for the paper). Suppose f and g are smooth, a subset of the source is dense, and near each point of that subset g=Qf+b for an actual affine isometry. Suppose also that at every p the first and second directional derivatives of f in chartAt E p span the whole target. Then a single linear isometry equivalence Q and a single translation b give g=Qf+b globally. The coordinate-axes corollary assumes only that the columns for the specified first and second coordinate partials span. There is no invertible-frame, compatibility, or smooth-reconstruction premise in either theorem. No nonemptiness, immersion, compactness or comparison proximity restriction is added. The source may be noncompact. The paper applies this for n≥2 and target dimension N=n(n+1)/2−1; neither bound is needed by this implication.

## What Lean checks

- A derivative column is fderiv ℝ f x v or fderiv ℝ (fun y ↦ fderiv ℝ f y v) x w. Fixed vectors make these genuine successive directional derivatives; choosing coordinate basis vectors gives ordinary coordinate first and second partials. Smoothness on an open chart follows from two applications of the smoothness of its derivative field.
- The usual operator with prescribed columns acts on coefficient vectors by the finite sum of their scalar multiples. Given a spanning family, mathlib's finite-dimensional basis selection produces exactly finrank-many linearly independent vectors from the family covering the target. The operator built from the selected columns is the inverse coordinate equivalence of this basis, so it is boundedly invertible at the marked point.
- Smoothness yields an open patch on which the selected source frame remains invertible. The comparison columns are taken from exactly the same derivatives of g in that same chart. Differentiation of the **germ** of the good-point affine identity yields a germ identity for the first derivative fields, since translation drops out and a constant linear isometry composes through fderiv. Differentiating once more gives the double directional derivatives. Finiteness of the frame permits intersection of the column germ identities. Both chart pullbacks and the restrictions to the correct chart source/target are explicit.
- The comparison field C composed with B.inverse has the asserted smoothness on that patch. If C=Q.comp B there, applying the inverse gives exactly Q. The stage-1 theorem supplies one common isometry on the entire preconnected source and one translation. No chart change formula is needed in this propagation argument. On overlaps, the fields agree because they are identified with the same given good-point motion for either chart.
- The coordinate corollary allows arbitrary selected axes, using both orders of each pair. Any proof of span using a subset of these columns implies its premise by monotonicity, without assuming linear independence of all mixed columns.

## Remaining interfaces and limits

If the definitive avoidance theorem states first/second span only in *another* chart in its chosen cover, its producer still owes a transfer to chartAt E p (or a generalized version of this module using an explicitly supplied maximal-atlas chart). Section 4's block-triangular change of coordinates would supply that transfer. The proof here establishes the full extension under the named chart hypotheses and does not establish avoidance, genericity of any set in a mapping-space topology, or the local motion from equality of metrics. It introduces no strong-topology or jet definitions. Upstream must supply the local affine germs for an arbitrary equal-metric comparison; this module proves the propagation for all such germs regardless of their origin. Application in smaller target dimensions remains separate.

## Reproduction and status

In gromov-generic-rigidity/lean, with Lean 4.36.0 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842:

```sh
lake build GenericRigidity.Global.FrameFields
lake env lean ../research/20261201-1945-36fe445b/frame-fields/Audit.lean
sha256sum GenericRigidity/Global/FrameFields.lean
```

The final target build completed cleanly (5053 jobs). Audit.txt contains the captured axioms of all 15 public definitions/theorems; every result is precisely propext, Classical.choice, Quot.sound. There are no temporary declarations or placeholders. Independent review of this fixed source and coordinator integration are separate from these checks.

The inverse in the library is total and can return zero for a noninvertible map, so proving smoothness globally from arbitrary smooth B,C would be invalid. All reconstruction regularity and cancellation use the pointwise inversion premise on the chosen patch, obtained from openness around an actually selected invertible frame. Continuity of a field with a dense locally constant locus alone would also be insufficient; the final step uses the checked C¹ result.
