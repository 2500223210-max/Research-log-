# Canonical target

Namespace GenericRigidity.Algebra.CanonicalModel. Implicit k in all derivative theorems.

    dimension k := (k+2)*(k+3)/2-1
    componentEquiv (k : ℕ) : Component k ≃ Fin (dimension k)
    targetEquiv (k : ℕ) : EuclideanModel.Target k ≃ₗᵢ[ℝ] Target k
    Target k := EuclideanSpace ℝ (Fin (dimension k))
    canonicalGraph (k : ℕ) : C^∞⟮𝓘(ℝ, GraphDomain k), GraphDomain k; 𝓘(ℝ, Target k), Target k⟯
    mvfderiv_injective (x : GraphDomain k) : Function.Injective (mvfderiv 𝓘(ℝ, GraphDomain k) (canonicalGraph k) x)
    row (x : GraphDomain k) : Var k ⊕ HessianRow k → Target k
    span_row (x : GraphDomain k) (hx : ∀ i, x i ≠ 0) : Submodule.span ℝ (Set.range (row x)) = ⊤
    span_row_one (k : ℕ) : Submodule.span ℝ (Set.range (row (k := k) (fun _ => 1))) = ⊤

Rows are formed from actual directional derivatives of canonicalGraph. At a standard target coordinate a its scalar jet is PrimaryModelSpan.generator (some ((componentEquiv k).symm a)). Depends on frozen EuclideanModel and PrimaryModelSpan.
