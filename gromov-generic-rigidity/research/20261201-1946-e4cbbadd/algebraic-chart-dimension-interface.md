# AlgebraicChartDimension v1

In GenericRigidity.Exceptional, AlgebraicRationalChart (k : ℕ) (S : Set (ι → ℝ)) packages a pointwise map b : S → Fin k → ℝ and u : S → ℝ, polynomial Q over MvPolynomial (Fin k) ℝ and one numerator/denominator of the same type for every ambient output. Fields certify Q(b,u)=0, its ordinary u-derivative nonzero, all denominators nonzero and x_j D_j(b,u)=N_j(b,u). Parameter assignments require no continuity or injectivity.

For C : AlgebraicRationalChart k S, C.coordinateRelations : HasCoordinateRelations k S and C.dimH_closure_le : dimH (closure S) ≤ k when ι is finite with Fintype. For finite κ, patches A : κ → Set (ι → ℝ), charts C : ∀ i, AlgebraicRationalChart k (A i), and h : S ⊆ ⋃ i, A i, dimH_closure_le_of_algebraic_rational_cover A C h : dimH (closure S) ≤ k. Equality with the union specializes the subset hypothesis. Empty index types and patches are allowed. Concrete prolonged jet equations still require construction of the charts.
