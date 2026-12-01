# Explicit Euclidean model

Namespace GenericRigidity.Algebra.EuclideanModel. The independent model file is absent from the primary and coordination inventories. Frozen interfaces below, with k implicit in row functions.

    Target k := EuclideanSpace ℝ (Component k)
    graphMap (k : ℕ) : C^∞⟮𝓘(ℝ, GraphDomain k), GraphDomain k; 𝓘(ℝ, Target k), Target k⟯
    graphMap_apply (x : GraphDomain k) (a : Component k) : graphMap k x a = graphEval (graphPolynomial a) x
    finrank_target (k : ℕ) : Module.finrank ℝ (Target k) = (k+2)*(k+3)/2-1
    fderiv_injective (x : GraphDomain k) : Function.Injective (fderiv ℝ (graphMap k) x)
    mvfderiv_injective (x : GraphDomain k) : Function.Injective (mvfderiv 𝓘(ℝ, GraphDomain k) (graphMap k) x)
    firstRow (i : Var k) (x : GraphDomain k) : Target k
    secondRow (i j : Var k) (x : GraphDomain k) : Target k
    row (x : GraphDomain k) : Var k ⊕ HessianRow k → Target k
    span_row (x : GraphDomain k) (hx : ∀ i, x i ≠ 0) : Submodule.span ℝ (Set.range (row x)) = ⊤

The first row is the actual fderiv on the standard coordinate vector. The second row differentiates the jth first row along i. Their components evaluate the polynomial pderiv entries of packedDerivativeAt. GraphGeometry and SmoothResidual supply the mathematical model; the finite product to L² equivalence transports smoothness. All results include k=0.
