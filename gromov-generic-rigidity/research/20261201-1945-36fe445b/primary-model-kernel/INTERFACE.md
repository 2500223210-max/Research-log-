# Frozen primary model kernel interface

Namespace GenericRigidity.Algebra.PrimaryModelKernel. Write P for GenericRigidity.Jets, O for P.Ordinary, M for Algebra.ModelElimination. Define PrimaryResidual k as (ScalarModel.Var k → P.JetIndex (k+2) (k+2) → ℝ) × (P.JetIndex (k+2) (k+2) → ℝ). The last scalar row is L. The model uses n=k+2, scalar target Fin 1, input order k+4=n+2 and output order k+2=n.

* residualEquiv k : ((ScalarModel.Var k → O.GraphResidualList k) × O.GraphResidualList k) ≃ₗ[ℝ] PrimaryResidual k.
* residual k c : P.OrdinaryJet (k+2) 1 (k+4) →ₗ[ℝ] PrimaryResidual k.
* mem_kernel_iff k c J : J ∈ LinearMap.ker (residual k c) ↔ O.primaryJetEquiv (k+2) 1 (k+4) J ∈ LinearMap.ker (O.finiteGraphResidual k c).
* kernelEquiv k c : LinearMap.ker (residual k c) ≃ₗ[ℝ] LinearMap.ker (O.finiteGraphResidual k c).
* finrank_kernel k c : Module.finrank ℝ (LinearMap.ker (residual k c)) = (k+2)*(k+3)/2.
* scalarJet s c u : P.OrdinaryJet (k+2) 1 s is P.jetAt s (fun x (_ : Fin 1) => u x) c.
* scalarJet_transport_on s hU hc u hu : O.primaryJetEquiv (k+2) 1 s (scalarJet s c u) = O.graphScalarJet s c u.
* residual_scalarJet_on hU hc u hu : residual k c (scalarJet (k+4) c u) = residualEquiv k (O.smoothGraphResidual k c u).
* eliminated_vanishes_iff_on hU hc u hu at ones : O.VanishesThrough (k+2) (fun _ => 1) (M.eliminatedSmooth u) ↔ scalarJet (k+4) (fun _ => 1) u ∈ LinearMap.ker (residual k (fun _ => 1)).

The neighborhood statements quantify IsOpen U, hc : c ∈ U, hu : ContDiffOn ℝ ∞ u U. Inputs are the reviewed PrimaryAdapter, LocalGerms for smooth extension, FiniteJetKernel for the existing polynomial kernel dimension, and ModelElimination for the actual row equations at ones. No new generic rank result is assumed.
