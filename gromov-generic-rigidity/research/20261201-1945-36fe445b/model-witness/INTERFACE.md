# Maximal-target Euclidean model witness

Namespace GenericRigidity.Algebra.ModelWitness. Let E n := EuclideanSpace ℝ (Fin n), N n := n*(n+1)/2-1.

    derivativeRow {n q : ℕ} (F : E n → E q) (x : E n) : Fin n ⊕ (Fin n × Fin n) → E q
    ones (n : ℕ) : E n
    exists_model (n : ℕ) (hn : 2 ≤ n) :
      ∃ F : C^∞⟮𝓘(ℝ, E n), E n; 𝓘(ℝ, E (N n)), E (N n)⟯,
        (∀ x : E n, Function.Injective (mvfderiv 𝓘(ℝ, E n) F x)) ∧
        Submodule.span ℝ (Set.range (derivativeRow F (ones n))) = ⊤

The row family uses fderiv along each EuclideanSpace.single unit vector and the ordered fderiv of each such first derivative along every other unit vector. Reindex by n=k+2 with k=n-2. The included packed Hessian rows already span. No genericity or smooth map hypothesis is an input.
