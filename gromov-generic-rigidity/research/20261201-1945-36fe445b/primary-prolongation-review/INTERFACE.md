# Canonical model comparison to the primary polynomial matrix

Namespace GenericRigidity.Algebra.PrimaryModelComparison. At x=ones, n=k+2, d=k+2 and D=2+d=k+4. Use the actual ModelSpecialization.mapJet and PrimaryRowEquiv.selector, the public Local.evaluatedProlongation from fixed phase 5, and the primary finite ModelCoefficientEquiv.Kernel. Input normalization:

    packScalar (b : Jets.JetIndex (k+2) (2+(k+2)) → ℝ) : Jets.OrdinaryJet (k+2) 1 (k+4)

It changes the proof of the bounded index and inserts the sole Fin 1 coordinate.

    matrix_kernel_iff (k : ℕ) (b : Jets.JetIndex (k+2) (2+(k+2)) → ℝ) :
      Local.evaluatedProlongation (selector k) (k+2) (mapJet (2+(k+2)) (fun _ => 1)) *ᵥ b = 0
        ↔ packScalar b ∈ ModelCoefficientEquiv.Kernel k

    matrix_kernel_iff_unique (k : ℕ) (b : Jets.JetIndex (k+2) (2+(k+2)) → ℝ) :
      Local.evaluatedProlongation (selector k) (k+2) (mapJet (2+(k+2)) (fun _ => 1)) *ᵥ b = 0
        ↔ ∃! a : ModelCoefficientEquiv.Coefficients k, ModelCoefficientEquiv.synthesis k a = packScalar b

Prove via actual scalar representative, an invertible selected minor on open torus, rowwise differential vanishing versus our vector-valued vanishing, and PrimaryEliminatedKernel. No equal-dimension surrogate or foreign graph enumeration hypothesis. Stage5 public graph may use a different enumeration of two-element Finsets; this comparison specializes its generic explicit matrix to our given graph, not to an unproved identity of those enumerations.
