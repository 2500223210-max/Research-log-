module

public import GenericRigidity.Jets.Taylor
public import GenericRigidity.Jets.SmoothCoordinates

/-! Coordinate-preserving transport between the primary Finsupp ordinary jets
and the bounded-function arrays used by the finite graph residual. -/

@[expose] public noncomputable section

namespace GenericRigidity.Jets.Ordinary

open scoped ContDiff BigOperators

variable {n q s : ℕ}

/-- Convert a bounded Finsupp exponent to its actual coordinate function. -/
def primaryIndexEquiv (n s : ℕ) : GenericRigidity.Jets.JetIndex n s ≃ MultiIndex n s where
  toFun m := ⟨fun i => m.val i, by simpa [GenericRigidity.Jets.order, Finsupp.sum_fintype] using m.property⟩
  invFun α := ⟨exponent α, by simpa [GenericRigidity.Jets.order, Finsupp.sum_fintype, exponent] using α.property⟩
  left_inv m := by apply Subtype.ext; ext i; rfl
  right_inv α := by apply Subtype.ext; rfl

/-- Reindexing the source multiindex changes neither the target component nor
the ordinary derivative value. -/
def primaryJetEquiv (n q s : ℕ) : GenericRigidity.Jets.OrdinaryJet n q s ≃ₗ[ℝ] OrdinaryJet n q s where
  toFun u a α := u a ((primaryIndexEquiv n s).symm α)
  invFun J a m := J a (primaryIndexEquiv n s m)
  left_inv u := by funext a m; simp
  right_inv J := by funext a α; simp
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem primaryIndex_multiFactorial (α : GenericRigidity.Jets.JetIndex n s) :
    multiFactorial (primaryIndexEquiv n s α) = GenericRigidity.Jets.multiFactorial α.val := rfl

theorem exponent_primaryIndexEquiv (α : GenericRigidity.Jets.JetIndex n s) :
    exponent (primaryIndexEquiv n s α) = α.val := by ext i; rfl

/-- Both Taylor polynomials have the same monomials and the same ordinary
factorial denominators after relabeling the finite sum. -/
theorem taylorPolynomial_primaryJetEquiv (u : GenericRigidity.Jets.OrdinaryJet n q s) (a : Fin q) :
    taylorPolynomial (primaryJetEquiv n q s u) a = GenericRigidity.Jets.taylorPolynomial u a := by
  classical
  unfold taylorPolynomial GenericRigidity.Jets.taylorPolynomial
  symm
  apply Fintype.sum_equiv (primaryIndexEquiv n s)
  intro α
  simp [exponent_primaryIndexEquiv, primaryJetEquiv, primaryIndex_multiFactorial]

/-- On smooth inputs, evaluating a Fréchet derivative on a coordinate vector
and differentiating the corresponding coordinate line agree at every step. -/
theorem coordinatePartials_eq_partialWord {f : (Fin n → ℝ) → ℝ} (w : List (Fin n)) (hf : ContDiff ℝ ∞ f) :
    GenericRigidity.Jets.coordinatePartials f w = partialWord w f := by
  induction w generalizing f with
  | nil => rfl
  | cons i w ih =>
    have h : (fun x => fderiv ℝ f x (Pi.single i 1)) = coordinatePartial i f :=
      funext fun x => (coordinatePartial_eq_fderiv _ _ _ (hf.differentiable (by simp) x)).symm
    simp only [GenericRigidity.Jets.coordinatePartials, partialWord, h]
    exact ih (contDiff_coordinatePartial i hf)

/-- Primary and alternative ordinary jet extraction give the same values for
every smooth map at every marked point, after the explicit linear transport. -/
theorem primaryJetEquiv_jetAt {f : (Fin n → ℝ) → Fin q → ℝ}
    (s : ℕ) (hf : ContDiff ℝ ∞ f) (c : Fin n → ℝ) :
    primaryJetEquiv n q s (GenericRigidity.Jets.jetAt s f c) = smoothJetAt s f c := by
  funext a α
  exact congrFun (coordinatePartials_eq_partialWord (directions α) (contDiff_pi.mp hf a)) c

end GenericRigidity.Jets.Ordinary
