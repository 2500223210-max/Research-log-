module

public import GenericRigidity.Exceptional.DirectionalPolynomial
public import GenericRigidity.Exceptional.HighContactCriterion

/-! # Parametrizing closed finite high-contact jet fibers -/

@[expose] public noncomputable section
namespace GenericRigidity.Exceptional.HighContact

open Set MvPolynomial
open GenericRigidity.Jets

variable {n q s S k d : ℕ}

/-- A triangular choice of k prolonged equations gives a countable differentiable
cover of the actual closed high-contact jet fiber by domains of codimension k. -/
theorem exists_countable_cover_badFiber (i : Fin n) (P : MvPolynomial (JetVariable n q s) ℝ)
    (orders : Fin k → ℕ) (h : ∀ j, s + orders j ≤ S)
    (v : Fin k → JetVariable n q S → ℝ) (hd : 0 < d)
    (hdegree : ∀ j, (liftedDerivative i P (orders j) (h j)).totalDegree ≤ d)
    (htop : ∀ j, eval (v j) (homogeneousComponent d (liftedDerivative i P (orders j) (h j))) ≠ 0)
    (htri : ∀ a b : Fin k, a < b →
      directionalDeriv (v b) (liftedDerivative i P (orders a) (h a)) = 0) :
    ∃ (V : Submodule ℝ (JetVariable n q S → ℝ)) (I : Type) (_ : Countable I)
      (U : I → Set V) (φ : I → V → OrdinaryJet n q S),
      Module.finrank ℝ V + k = Module.finrank ℝ (OrdinaryJet n q S) ∧
      (∀ j, IsOpen (U j)) ∧ (∀ j, DifferentiableOn ℝ (φ j) (U j)) ∧
      badFiber i P orders h ⊆ ⋃ j, φ j '' U j := by
  obtain ⟨V, I, hI, U, φ, hdim, hU, hφ, hcov⟩ :=
    exists_countable_cover_of_triangular_polynomials (fun j => liftedDerivative i P (orders j) (h j))
      v hd hdegree htop htri
  let e := packOrdinaryJet n q S
  refine ⟨V, I, hI, U, fun j => e.symm ∘ φ j, hdim.trans e.symm.toLinearEquiv.finrank_eq,
    hU, fun j => e.symm.differentiable.comp_differentiableOn (hφ j), ?_⟩
  intro u hu
  have ht : ∀ j, eval (e u) (liftedDerivative i P (orders j) (h j)) = 0 := hu
  obtain ⟨j, y, hy, heq⟩ := mem_iUnion.mp (hcov ht)
  exact mem_iUnion.mpr ⟨j, y, hy, (congrArg e.symm heq).trans (e.symm_apply_apply u)⟩

/-- For n+1 directions, vanishing of later variations on the earlier jet
layers yields the strict dimension inequality used by manifold avoidance. -/
theorem exists_countable_cover_badFiber_of_truncation (i : Fin n)
    (P : MvPolynomial (JetVariable n q s) ℝ) (orders : Fin (n+1) → ℕ)
    (h : ∀ j, s + orders j ≤ S) (v : Fin (n+1) → JetVariable n q S → ℝ) (hd : 0 < d)
    (hdegree : ∀ j, (liftedDerivative i P (orders j) (h j)).totalDegree ≤ d)
    (htop : ∀ j, eval (v j) (homogeneousComponent d (liftedDerivative i P (orders j) (h j))) ≠ 0)
    (hvan : ∀ a b : Fin (n+1), a < b → ∀ w, v b (includeJetVariable (h a) w) = 0) :
    ∃ (V : Submodule ℝ (JetVariable n q S → ℝ)) (I : Type) (_ : Countable I)
      (U : I → Set V) (φ : I → V → OrdinaryJet n q S),
      n + Module.finrank ℝ V < Module.finrank ℝ (OrdinaryJet n q S) ∧
      (∀ j, IsOpen (U j)) ∧ (∀ j, DifferentiableOn ℝ (φ j) (U j)) ∧
      badFiber i P orders h ⊆ ⋃ j, φ j '' U j := by
  obtain ⟨V, I, hI, U, φ, hdim, hU, hφ, hcov⟩ := exists_countable_cover_badFiber i P orders h v
    hd hdegree htop fun a b hab =>
      directionalDeriv_rename_eq_zero (includeJetVariable (h a)) (v b) (hvan a b hab) _
  exact ⟨V, I, hI, U, φ, by omega, hU, hφ, hcov⟩

end GenericRigidity.Exceptional.HighContact
