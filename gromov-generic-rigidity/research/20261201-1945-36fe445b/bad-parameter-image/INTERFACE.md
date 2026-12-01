# Fixed bad-parameter image interface

Namespace GenericRigidity.Jets.Ordinary. Let E=Fin n → ℝ, F=Fin q → ℝ, A=GenericRigidity.Jets.OrdinaryJet n q s. The upstream owner confirmed solveParameter s f : A × E → A, jetAt_solveParameter s hf J c, and solveParameter_jetAt s hf a c. All refer to the same parameterPolynomial from PolynomialParameters and additive background from JetEvaluation. The sole upstream smoothness requirement is hf : ContDiff ℝ ∞ f.

* badParameter_iff_mem_image (s : ℕ) {f : E → F} (hf : ContDiff ℝ ∞ f) (B : Set A) (U : Set E) (a : A) : (∃ x ∈ U, jetAt s (f + parameterPolynomial a) x ∈ B) ↔ a ∈ solveParameter s f '' (B ×ˢ U).
* badParameter_set_eq_image (s : ℕ) {f : E → F} (hf : ContDiff ℝ ∞ f) (B : Set A) (U : Set E) : {a | ∃ x ∈ U, jetAt s (f + parameterPolynomial a) x ∈ B} = solveParameter s f '' (B ×ˢ U).

No conditions on the sets B and U. This identity names existing maps, without assumptions about invertibility, dimensions of sets, topology, or density.
