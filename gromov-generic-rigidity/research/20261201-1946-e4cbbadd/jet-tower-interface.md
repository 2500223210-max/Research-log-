# Derivative tower and ordinary jet coordinates

Define `ordinaryJetProjection n q s : DerivativeTower (Fin n → ℝ) (Fin q → ℝ) s →L[ℝ] OrdinaryJet n q s`. It chooses the length-k list α.toMultiset.toList used in Jets.jetAt and evaluates the k-linear tensor in the reversed list of coordinate unit vectors (the outer derivative occupies the first tensor slot). It then evaluates the target component. Prove `ordinaryJetProjection_iteratedFDeriv` for ContDiffAt ℝ ∞ f x and `ordinaryJetProjection_chartDerivativeTower` on every smooth maximal-atlas chart at every point in its source. Pointwise local smoothness suffices; no smooth extension outside a chart or permutation symmetry of non-holonomic towers is assumed.

Also proved `ordinaryJetProjection_surjective n q s` by lifting any jet to its smooth Taylor realization and evaluating that actual derivative tower at zero. `coordinatePartials_eq_iteratedFDeriv l hf` provides the scalar list identity under pointwise C∞ regularity.

## Version 2, general normed models

The existing OrdinaryJet API uses finite Pi spaces; the manuscript's main formal statement uses EuclideanSpace with its Hilbert norm. Preserve the original projecting API and add `ordinaryJetProjectionInCoordinates s A B` for coordinate equivalences A : E ≃L[ℝ] (Fin n → ℝ) and B : F ≃L[ℝ] (Fin q → ℝ). On a chart tower this equals `jetAt s (fun y => B (f (e.symm (A.symm y)))) (A (e x))`. Use the actual differential transformation on each tensor; no norm identification or replacement Whitney topology is used.
