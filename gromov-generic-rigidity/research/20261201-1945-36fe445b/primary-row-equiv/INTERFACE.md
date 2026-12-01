# Original primary derivative-row indexing

Namespace GenericRigidity.Algebra.PrimaryRowEquiv. Inputs are ModelSpecialization (SHA256 4ce2d9c4a4c1ab5fbd9744d57f8136a6eb4f893d93cfdb80012449a3485557be) and the byte-exact primary Local.JetElimination dependency recorded there.

    primaryRow_bijective (k : ℕ) : Function.Bijective (ModelSpecialization.primaryRow (k := k))
    rowEquiv (k : ℕ) : (Var k ⊕ HessianRow k) ≃ Local.DerivativeRow (k+2)
    orderedEquiv (k : ℕ) : (Component k ⊕ Rest k) ≃ Local.DerivativeRow (k+2)
    selector (k : ℕ) : Fin (CanonicalModel.dimension k) ↪ Local.DerivativeRow (k+2)
    restEquiv (k : ℕ) : Rest k ≃ {r : Local.DerivativeRow (k+2) // r ∉ Set.range (selector k)}

The explicit splitRows ordering and canonical target reindex determine the selector. Aim to transfer the normalized rowResidual equality to this selector with no determinant premise on the model torus, also for the primary eliminatedJet on any primary scalar input.
