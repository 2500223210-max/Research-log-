# Exact Euclidean source and target

Namespace GenericRigidity.Algebra.EuclideanSourceModel. Source k := EuclideanSpace ℝ (Fin (k+2)); target is CanonicalModel.Target k. The source coordinate identification is continuous linear in both directions.

    sourceCoordinates (k : ℕ) : Source k ≃L[ℝ] GraphDomain k
    graph (k : ℕ) : C^∞⟮𝓘(ℝ, Source k), Source k; 𝓘(ℝ, CanonicalModel.Target k), CanonicalModel.Target k⟯
    mvfderiv_injective (x : Source k) : Function.Injective (mvfderiv 𝓘(ℝ, Source k) (graph k) x)
    firstRow (i : Var k) (x : Source k) : CanonicalModel.Target k
    secondRow (i j : Var k) (x : Source k) : CanonicalModel.Target k
    row (x : Source k) : Var k ⊕ HessianRow k → CanonicalModel.Target k
    span_row (x : Source k) (hx : ∀ i, x i ≠ 0) : Submodule.span ℝ (Set.range (row x)) = ⊤
    ones (k : ℕ) : Source k
    span_row_one (k : ℕ) : Submodule.span ℝ (Set.range (row (ones k))) = ⊤

Rows use actual derivatives on EuclideanSpace.single axes. The actual primary jet of each coordinate, expressed in the standard source coordinates at ones, equals the matching primary graph generator of order k+4. Inputs are CanonicalModel (778ea268...) and its fixed dependencies.
