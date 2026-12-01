# Translated jet parameter avoidance

The theorem dense_avoiding_translatedJet takes hq : 0 < q, u : Set (Fin n → ℝ), a field of base jets b : (Fin n → ℝ) → OrdinaryJet n q (s+1), hb : DifferentiableOn ℝ b u, and B : Set (Fin q × JetIndex n (s+1) → ℝ) with HasCoordinateRelations (q*(n+(s+1)).choose n-(n+1)) B. Its conclusion is Dense {a : OrdinaryJet n q (s+1) | ∀ x ∈ u, Function.uncurry (b x + Whitney.translateJet x a) ∉ B}. The parameter recovery is an explicit translation by −x of the difference with b x.

Dependencies are Exceptional/RelationParameterAvoidance, Exceptional/JetAmbientDimension, and Topology/TaylorTranslation. The checked TaylorTranslation source SHA-256 is 4fd19ba11a7d859918b9c9a89590b76bdd88d1b49a224b99d2cde4a025709aaa. TaylorPerturbation at e862bb8356b3773211b09a7f5e02b9ca31cd78dcd3b54193d49977c8b31e6971 provides a separate consumer context and is not imported. The theorem concerns the displayed jet-valued expression only.
