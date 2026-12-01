# Subtracting the two metric variations

HessianSymbol.lean blob a5e09b173d51407c65b4c269e78353eaf094d2c6, depending on MetricSymbol.lean 956ff31e4df3304149d0abeac37c30c6012c72ca. Lean 4.36.0, mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842; source target is the second symbol identity, manuscript 98f2a08c, LaTeX blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1.

Suppose a smooth ambient vector field A along F matches the first derivatives of a smooth scalar u throughout an open coordinate set: ⟨Fᵢ,A⟩=uᵢ. Differentiating as an equality of germs at every point gives ⟨Fᵢ,∂ⱼA⟩=∂ⱼ∂ᵢu−⟨∂ⱼ∂ᵢF,A⟩. The definition hessianResidual averages this expression with the one obtained by swapping i,j, giving a symmetric array without placing proof hypotheses in its type. The definition is valid pointwise everywhere; its application here is only to smooth chart data.

metricVariation_matched_on proves the actual field identity
B(F,φA) = du⊗dφ+dφ⊗du + 2φ·hessianResidual(F,A,u).
For u a component of any same-metric G, the universal linearization kills the left side and the symmetrized differential on the right. The code proves the linearization respects germ equality and addition on the domain. Select φ equal to half the explicit top-order multiplier; the factor two cancels. The multiplier extraction then proves metricPrincipalSymbol_hessianMatched_on for every covector and every relation polynomial. The initial gradient-matching hypothesis is removed in GramHessian, which constructs the required field.

Initial proof checking caught a beta-reduction in symmetry and two equivalent function-addition spellings in an iterated Fréchet formula. Both were resolved before the clean pinned `lake build GenericRigidity.Jets.HessianSymbol` (6059 jobs). All seven public theorems were audited from a fresh import; dependencies were exactly propext, Classical.choice, Quot.sound. Author statement correspondence check only.
