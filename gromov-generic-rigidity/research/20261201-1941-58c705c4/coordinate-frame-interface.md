# Selected ordinary rows and the actual derivative frame

The main theorem, derivativeColumn_span_of_selectedDet, takes I : Fin q ↪ DerivativeRow n, targetCoord : F ≃L[ℝ] (Fin q → ℝ), a map f : (Fin n → ℝ) → F smooth on an open U, x ∈ U, and selectedDet I (targetCoord ∘ f) x ≠ 0. Its conclusion is Submodule.span ℝ (Set.range (Globalization.derivativeColumn (fun i : Fin n => Pi.single i (1:ℝ)) f x)) = ⊤. No inner product assumptions are needed. Target coordinate functionals and the existing ordinary-to-basis-word theorem relate each ordinary row to an actual directional derivative.

The extension derivativeColumn_span_of_selectedDet_in_coordinates replaces the source with E ≃L[ℝ] (Fin n → ℝ), evaluates the determinant after composition with the inverse coordinate map, and gives the original derivativeColumn span in directions c.symm (Pi.single i 1).

The final convenience theorem exists_local_motion_of_selectedDet_and_ordinary_jet_span feeds the resulting frame directly to the existing genuine local-motion theorem. It takes open-domain smoothness, order D ≥ 3, the determinant at x, pointwise actual jet spans on U and equality of the inner products of the first derivatives in the fixed basis. It obtains a local isometric affine motion germ at x.
