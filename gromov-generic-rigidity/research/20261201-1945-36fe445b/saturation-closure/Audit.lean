import GenericRigidity.Exceptional.SaturationClosure

open GenericRigidity.Exceptional.SaturationClosure MvPolynomial
open scoped BigOperators

#print axioms regularZero
#print axioms closure_regularZero_subset_of_mem_span
#print axioms closure_regularZero_subset_of_certificate
#print axioms product_certificate_of_patches
#print axioms product_certificate_of_saturated_patches

-- The extraneous component x=0 of xy=0 disappears on the x≠0 piece.
example : closure (regularZero (fun _ : Unit => (X (0 : Fin 2) * X 1 : MvPolynomial (Fin 2) ℝ)) (X 0))
    ⊆ {z | eval z (X (1 : Fin 2)) = (0 : ℝ)} := by
  apply closure_regularZero_subset_of_certificate _ _ _ 1 (fun _ => 1)
  simp

-- Empty index: the combined polynomial is 1 and the tested union is empty.
example {σ : Type} (T : Fin 0 → Set (σ → ℝ)) (P : Fin 0 → MvPolynomial σ ℝ) :
    (∏ j, P j) ≠ 0 ∧ closure (⋃ j, T j) ⊆ {z | eval z (∏ j, P j) = 0} :=
  product_certificate_of_patches T P (fun j => j.elim0) (fun j => j.elim0)
