# Independent review of the primary graph specialization

Sources: primary Local/JetElimination.lean at commit 833c2b9c16526a78200609a5dd4a2cb609429310, SHA-256 bb49effdad099fe70be77f2b876c4c1fa893c8679a5d08938de2edd6e8720793; Algebra/ModelSpecialization.lean at 4ce2d9c4a4c1ab5fbd9744d57f8136a6eb4f893d93cfdb80012449a3485557be. Reviewed both in full, plus ModelElimination's smoothData/eliminatedSmooth, the torus, MatrixVanishing's germ bridge and PrimaryRowEquiv's current frozen interface.

The primary matrix reads ordinary first and symmetric second jet coordinates (diagonal included). selectedCoeffs applies the matrix inverse to the selected square rows; the formula is defined at singular matrices too. Exact fitting, inverse retrieval, and uniqueness are invoked only with a nonzero determinant. The linearity result independent of invertibility claims linearity only. The output retains exactly the rows outside the selected embedding.

The specialization uses the actual smooth canonical graph jet. For first derivatives it observes one continuous linear Euclidean coordinate. For second derivatives the [j,i] word takes the j derivative first and then i, matching its concrete ordered Hessian row, including the diagonal. The row exponent equality uses the symmetric sum of singletons; Schwarz consistency is supplied by the established smooth-jet theorem. orderedMatrix_entry gives every actual row and column after reindexing, and orderedMatrix_mulVec then identifies the entire operator via summing columns. There is no identification from equal dimensions.

In the ordered coordinates the pivot column map is selected. Its injectivity on the model torus yields nonzero determinant of the actual selected matrix. This is the point where selectedRows_fit and evaluation of the inverse are used. selectedEquiv and the remaining-row computation identify the actual pointwise residual for arbitrary packed scalar data at every torus point. At no point does this prove the same elimination identity on coordinate hyperplanes. The all-ones point is in the open torus, sufficient for an eventual neighborhood identity.

The frozen complementRow only maps Rest into the normalized row complement; the fixed file provides no equivalence between Rest and the complement of a selector in the original primary rows. The determinant conclusion alone cannot supply the missing rowwise equality. The new PrimaryRowEquiv work explicitly owns orderedEquiv, selector, restEquiv and transfer of the residual for arbitrary scalar input. I have not implemented or assumed that pending source.

## Next minimal input lemma

Write P for GenericRigidity.Jets, MS for Algebra.ModelSpecialization and ME for Algebra.ModelElimination. The following is a proposed separate signature, conditional on owner confirmation, for actual scalar representatives on an open chart:

    scalarDerivativeColumn_primaryRow {k s : ℕ} (hs : 2 ≤ s)
      {U : Set (GraphDomain k)} (hU : IsOpen U) {x : GraphDomain k} (hx : x ∈ U)
      (u : GraphDomain k → ℝ) (hu : ContDiffOn ℝ ∞ u U)
      (r : Var k ⊕ HessianRow k) :
      Local.derivativeColumn hs (P.jetAt s (fun y (_ : Fin 1) => u y) x 0) (MS.primaryRow r) =
        Sum.elim (ME.smoothData u x).1 (ME.smoothData u x).2 r

Use two cases, the first derivative and the second derivative word [j,i]; local smoothness suffices, via smooth replacement at x and germ locality where necessary. Combining this input identity with the original-row selector and its output reindexing would give on U∩torus the equality of the *functions of x* obtained from the original eliminatedJet and eliminatedSmooth. For U containing ones this gives a germ equality of Rest-valued functions, to which Jets.Ordinary.vanishesThrough_congr_germ applies at all finite orders. A single residual equality at ones would not suffice. Vanishing through k+2 at ones then connects through the existing smooth model-kernel equivalence to the primary scalar (k+4)-jet. Transport of different models' output spaces must be made explicit before applying the same-codomain germ theorem. A family of general coefficient matrices and rank transfer to generic jets still requires separate work.

The original fixed file proves its stated normalized residual equality; no mathematical error found. This review does not certify subsequent unreviewed selector implementations or the unspecialized generic rank conclusion.

The PrimaryRowEquiv owner confirmed that the proposed smooth scalar input identity is outside their current arbitrary-tuple output reindexing task. Its signature is frozen as a candidate next proof, awaiting assignment and integration of the fixed primary imports.
