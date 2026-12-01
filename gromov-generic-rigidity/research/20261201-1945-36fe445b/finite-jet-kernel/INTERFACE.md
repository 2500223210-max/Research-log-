# Finite model-jet kernel v1, prior to implementation
Use namespace GenericRigidity.Jets. Input files frozen ScalarDimension SHA256 aae91997b4d4ea0b2db7e7256fff4b80af85863326d161607a136390acde0888 and Jets/FiniteDeterminacy (fixed SHA recorded in handoff). Implicit k : ℕ, c : Fin (k+2) → ℝ; σ = ScalarModel.Var k, D=k+4, n=k+2, R = MultiIndex (k+2) (k+2) → ℝ.
```lean
def graphJetRepresentative (k s : ℕ) (c : Fin (k+2) → ℝ) :
  OrdinaryJet (k+2) 1 s →ₗ[ℝ] ScalarModel.Poly k
def finiteGraphResidual (k : ℕ) (c : Fin (k+2) → ℝ) :
  OrdinaryJet (k+2) 1 (k+4) →ₗ[ℝ] (ScalarModel.Var k → R) × R
```
Its first coordinates are the partial words through order n of ∂²_v U at c; its last are those of L U for U the unique Taylor representative in absolute graph variables. The kernel is the standard LinearMap.ker of this residual, independently of its solutions. Prove
```lean
def finiteGraphKernelEquiv (k : ℕ) (c : Fin (k+2) → ℝ) :
  LinearMap.ker (finiteGraphResidual k c) ≃ₗ[ℝ] ScalarModel.solutionSpace k
theorem finrank_finiteGraphKernel (k : ℕ) (c : Fin (k+2) → ℝ) :
  Module.finrank ℝ (LinearMap.ker (finiteGraphResidual k c)) = (k+2)*(k+3)/2
```
Use the established equivalence graphJetEquiv for inverse jets of bounded-degree polynomials, the squarefree degree estimate, and finite_graph_jet_iff. Source arbitrary smooth representative invariance is independent of this frozen interface.
