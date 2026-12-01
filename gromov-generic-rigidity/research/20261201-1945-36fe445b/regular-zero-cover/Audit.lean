import GenericRigidity.Exceptional.RegularZeroCover

open GenericRigidity.Exceptional.RegularZeroCover MvPolynomial

#print axioms exists_regular_zero_cover
#print axioms zeroSet_eq_empty_of_isEmpty

example (P : MvPolynomial (Fin 0) ℝ) (hp : P ≠ 0) :
    {x : Fin 0 → ℝ | eval x P = 0} = ∅ :=
  zeroSet_eq_empty_of_isEmpty P hp
