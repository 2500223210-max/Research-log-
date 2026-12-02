module

public import GenericRigidity.Local.DenseLocalMotionChart
public import GenericRigidity.Local.GraphResidualWitness

/-! The maximal-target local rigidity polynomial, using the fixed graph model. -/

public section

namespace GenericRigidity.Local

/-- For each source dimension at least two, a nonzero finite-jet polynomial
certifies local Euclidean rigidity at the maximal target dimension. -/
theorem exists_denseLocalMotionPolynomial (n : ℕ) (hn : 2 ≤ n) :
    HasDenseLocalMotionPolynomial n := by
  obtain ⟨k, rfl⟩ : ∃ k : ℕ, n = k+2 := ⟨n-2, by omega⟩
  obtain ⟨r, rows, F, hne, hrows, hpivot, hnull⟩ := exists_scalarGraph_residual_model k
  apply exists_denseLocalMotionChart_of_residualModel (n := k+2) (d := k+4)
    (e := k+2) hn (by omega) (by omega) rows hne hrows F hpivot
  exact hnull

end GenericRigidity.Local
