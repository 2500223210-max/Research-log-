# Model-specific original primary residual kernel

Namespace GenericRigidity.Algebra.PrimaryEliminatedKernel. Let one := fun _ => 1 : GraphDomain k. Prerequisites are the separately owned PrimaryScalarGerm.originalResidual and vanishesThrough_originalResidual_iff, PrimaryModelKernel.eliminated_vanishes_iff_on, ModelCoefficientEquiv.synthesis, range_synthesis, and existsUnique_coefficients. Frozen theorem statements, with the same quantified arguments for each:

    (hs : 2 ≤ s) {U : Set (GraphDomain k)} (hU : IsOpen U) (hc : one ∈ U)
    (u : GraphDomain k → ℝ) (hu : ContDiffOn ℝ ∞ u U)

    vanishes_iff_mem_kernel_on : VanishesThrough (k+2) one (originalResidual hs u) ↔
      scalarJet (k+4) one u ∈ LinearMap.ker (PrimaryModelKernel.residual k one)

    vanishes_iff_unique_coefficients_on : VanishesThrough (k+2) one (originalResidual hs u) ↔
      ∃! a : ModelCoefficientEquiv.Coefficients k,
        ModelCoefficientEquiv.synthesis k a = scalarJet (k+4) one u

s can be chosen to be 2 independently of the differential prolongation order k+2. The original field uses the published primary Local.eliminatedJet at each moving x, with its true complementary row labels transported by the proved restEquiv. The finite coefficient order in the conclusion is k+4. The result includes k=0 and arbitrary open neighborhoods of ones. No generic polynomialProlongation is an input. No unproved equality hypothesis enters either theorem.
