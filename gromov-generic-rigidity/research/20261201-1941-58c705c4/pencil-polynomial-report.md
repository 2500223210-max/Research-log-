# Actual determinant and coefficient matrix: checked root checkpoint

Fixed source blobe48560d60d0437f30a70d635e6dfdd8c5277672e. All26 exports are in the49-name root audit; the final target build passed6239 jobs. No custom axioms or incomplete proofs occur.

The determinant has r fixed form columns, n covector columns and one test form column, indexed by Fin r ⊕ (Fin n ⊕ Unit), with an explicit equivalence to independent symmetric entries. The middle columns use twice the usual symmetric product, explicitly scaling the paper's determinant by2^n without changing any kernel. Linearity in the test form is proved from determinant column linearity.

Taking the coefficients of the universal determinant on coordinate basis forms gives genuine polynomials in all Hessian entries. The union of their supports is a finite row set fixed before specialization. Evaluation commutes with coefficient extraction, and the resulting finite matrix has exactly the same kernel as the covector polynomial map. The span of the r input forms is always contained in this kernel.

The module does not assume or prove the generic/model kernel equality. The model pencil intersection, substitution of rational projected Hessians and actual rank-minor transfer remain subsequent connections. Initial extension compilation missed the Matrix notation scope; this was corrected. Earlier prototype issues were matrix function eta-expansion, ring-hom determinant mapping and typed linear reindexing; the checked definitions use explicit Matrix.det and explicitly typed linear maps. No mathematical assumption was added to repair those elaboration failures.
