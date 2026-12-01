# Separation of the actual marked graph pencil

Fixed imports are Local/HessianPencil 5fe4ff8ac90b47c1d3af9f25130f6fe3ead15bc6 and Local/GraphNormalCoordinates af1b255c969f6761c3a8bf1f8ce0dbca8ed06c1c, with Local/SymmetricPencilCoordinates 7014b947c3023c9c443d09edb18dba832fe889e2 and GraphPencil 5af45083336cc853548efd9cfdcdb4b766f4c929. No imported file or shared project entry changes. The exact module path Local/GraphPencilSeparation.lean did not occur in the 14 cached remote-branch heads examined before this module began.

The public separator is
`graphPencilSeparator {k : ℕ} (b : Var k → Var k → ℝ) : MvPolynomial (Var k) ℝ`.
Write P(ξ) for the product of all ξᵢ. On the coordinate torus, the polynomial evaluates to P(ξ)² times Graph.pencilEquation ξ b. Each reciprocal term is cleared once by the product over all coordinates except that denominator's index, and an outer factor P forces vanishing on the full coordinate boundary. The pullback kernel statement is
`mem_graphHessianSpace_of_separator_eq_zero {k : ℕ} (b : Var k → Var k → ℝ) (hs : ∀ i j, b i j = b j i) (hb : graphPencilSeparator b = 0) : b ∈ Graph.HessianSpace k`.
The pointwise vanishing statement is
`eval_graphPencilSeparator_of_mem_pencil {k : ℕ} (ξ : Var k → ℝ) (b : Var k → Var k → ℝ) (hb : b ∈ Graph.pencil ξ) : eval ξ (graphPencilSeparator b) = 0`.

The actual model result is
`hasSeparatingHessianPencils_graphOne (k : ℕ) : HasSeparatingHessianPencils (euclideanGraphModel k) (graphOne k)`.
It supplies the three inputs of the existing graph endpoint, leaves no Hessian-space or polynomial premises, and includes k=0. A focused check will instantiate that case and evaluate a separator away from the torus.
