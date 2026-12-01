module

public import GenericRigidity.Exceptional.AlgebraicClosureDimension
public import GenericRigidity.Exceptional.AlgebraicProjectionRelations

/-! # Closure dimension of sets covered by algebraic rational charts -/

@[expose] public section

open Set
open scoped ENNReal

namespace GenericRigidity.Exceptional

variable {ι : Type*} {k : ℕ} {S : Set (ι → ℝ)}

/-- A rational presentation of all ambient coordinates in terms of k free scalars
and a simple root of one polynomial in one further scalar. -/
structure AlgebraicRationalChart (k : ℕ) (S : Set (ι → ℝ)) where
  b : S → Fin k → ℝ
  u : S → ℝ
  Q : Polynomial (MvPolynomial (Fin k) ℝ)
  N : ι → Polynomial (MvPolynomial (Fin k) ℝ)
  D : ι → Polynomial (MvPolynomial (Fin k) ℝ)
  equation : ∀ x, chartPolynomialValue (b x) (u x) Q = 0
  simple : ∀ x, chartPolynomialValue (b x) (u x) Q.derivative ≠ 0
  denominator : ∀ x j, chartPolynomialValue (b x) (u x) (D j) ≠ 0
  coordinate : ∀ x : S, ∀ j, x.val j * chartPolynomialValue (b x) (u x) (D j) =
    chartPolynomialValue (b x) (u x) (N j)

/-- Every selection of k+1 output coordinates satisfies a common polynomial relation. -/
theorem AlgebraicRationalChart.coordinateRelations (C : AlgebraicRationalChart k S) :
    HasCoordinateRelations k S :=
  coordinate_relations_of_algebraic_rational_chart S C.b C.u C.Q C.N C.D
    C.equation C.simple C.denominator C.coordinate

/-- A single algebraic rational presentation bounds the dimension of the ordinary closure. -/
theorem AlgebraicRationalChart.dimH_closure_le [Fintype ι] (C : AlgebraicRationalChart k S) :
    dimH (closure S) ≤ k :=
  dimH_closure_le_of_coordinate_relations k C.coordinateRelations

/-- A finite cover by algebraic rational presentations bounds the closure dimension
of every subset of its union. -/
theorem dimH_closure_le_of_algebraic_rational_cover [Fintype ι] {κ : Type*} [Finite κ]
    (A : κ → Set (ι → ℝ)) (C : ∀ i, AlgebraicRationalChart k (A i)) (h : S ⊆ ⋃ i, A i) :
    dimH (closure S) ≤ k :=
  dimH_closure_le_of_coordinate_relations k
    ((HasCoordinateRelations.iUnion fun i => (C i).coordinateRelations).mono h)

end GenericRigidity.Exceptional
