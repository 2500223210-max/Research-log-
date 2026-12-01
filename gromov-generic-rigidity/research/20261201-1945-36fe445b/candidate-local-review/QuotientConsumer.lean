module
public import GenericRigidity.Exceptional.LocalizedJetCoordinates
open MvPolynomial Set GenericRigidity.Exceptional
variable {V : Type*} (M : MvPolynomial V ℝ)
example
    (J : Ideal (MvPolynomial V ℝ))
    (P : Ideal (Localization.Away M ⧸
      J.map (algebraMap (MvPolynomial V ℝ) (Localization.Away M)))) :
    ∃ (u : V → (_ ⧸ P)) (v : _ ⧸ P), Algebra.adjoin ℝ (range u ∪ {v}) = ⊤ ∧
      (∀ p ∈ J, aeval u p = 0) ∧ aeval u M * v = 1 := by
  exact exists_localizedQuotient_coordinates M J P
#print axioms GenericRigidity.Exceptional.exists_localizedQuotient_coordinates
