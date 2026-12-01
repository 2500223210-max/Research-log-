# Inclusion of affine component jets in the actual prolonged kernel

Module GenericRigidity.Local.EliminationKernel. The following specialization contains no unknown-kernel membership assumption. Write d for the prolongation order and use F : OrdinaryJet n q (2+d).
```lean
evaluatedProlongation_affineJet (I : Fin q ↪ DerivativeRow n) (d : ℕ)
    (F : OrdinaryJet n q (2+d))
    (hI : ((derivativeMatrix (Nat.le_add_right 2 d) F).submatrix I id).det ≠ 0)
    (a : Option (Fin q)) :
    evaluatedProlongation I d F *ᵥ affineJetFamily F a = 0
```
The selector handles arbitrary row ordering, and a=none gives the constant-one jet. The final transfer needs the model-attained large minor separately.
