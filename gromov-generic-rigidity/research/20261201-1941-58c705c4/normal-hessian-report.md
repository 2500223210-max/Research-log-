# Normal projection and ordinary derivative matching

The checked proof takes place at one point x of an open coordinate domain U. Write J for the derivative matrix of F, Sᵢⱼ for its vector of ordinary second partial derivatives, t for the Gram lift of du, and N for I − J(JᵀJ)⁻¹Jᵀ. Local smoothness gives symmetry of mixed partials, so the symmetrized residual stored on unordered pairs evaluates to uᵢⱼ − Sᵢⱼ·t. For u = Fᵃ this is (N Sᵢⱼ)ₐ.

Suppose c expresses the residual of u in the span of the q component residuals. Then c·N Sᵢⱼ = uᵢⱼ − Sᵢⱼ·t for every pair. Symmetry of N and JᵀN = 0 show that the same vector t + N c recovers both sets of ordinary derivatives. The linear map taking c to its linear combination of residuals kills the image of J. At an immersion point that image has dimension n, so rank-nullity bounds the dimension of the span by q − n.

This argument assumes membership in the component Hessian span. Deducing this membership for an arbitrary comparison map requires separate symbol and pencil results. The proof concerns derivatives at x and does not by itself produce a vector field matching derivatives throughout a neighborhood.

Frozen source blob `dd1789cce3d5a4e2a09d492639619603f4281097`. On the pinned Lean 4.36.0 and mathlib fc4f59e toolchain, direct elaboration exited 0 without diagnostics. The independent target build completed successfully (6063 jobs). An importing audit checked all nine public theorems with `#print axioms`. Every theorem reported exactly propext, Classical.choice and Quot.sound. Initial direct elaboration exposed two rectangular-matrix rewrites that required Matrix namespace lemmas and an unfolding step for Sym2.lift; these are corrected in the frozen source.
