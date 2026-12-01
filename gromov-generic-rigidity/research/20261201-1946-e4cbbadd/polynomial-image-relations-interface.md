# Polynomial image relations

The generic theorem has signature coordinateRelations_polynomialRange (p : ι → MvPolynomial κ ℝ) [Fintype κ] : HasCoordinateRelations (Fintype.card κ) (Set.range (fun x : κ → ℝ => fun j => MvPolynomial.eval x (p j))). Its finite-cover corollary takes finitely many such polynomial maps and a subset of their union.

The rank companion theorem coordinateRelations_selectedJetRank (d : ℕ) (pick : Fin r ↪ JetIndex n s) has conclusion HasCoordinateRelations ((d+1)*((n+s).choose n-r)+(r+1)*d) {z : Fin (d+1) × JetIndex n s → ℝ | (Matrix.of (fun i a => z (a,pick i))).rank < d+1}. It uses only actual free coordinate projections and dependent-column polynomial parametrizations. The previous rank-dimension module remains frozen.
