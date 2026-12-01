# Row-system elimination, interface before implementation

Owned new module Algebra/RowElimination.lean, namespace GenericRigidity.Algebra.RowElimination. Fixed paper generic-metric-rigidity.tex publication98f2a08c/blob00f80f4c, complete finite-kernel paragraph read. Inputs are standard mathlib linear maps/equivalences in the pinned version, not a supplied final rigidity theorem.

Let V,W,Z be real vector spaces, A : V ≃ₗ[ℝ] W an invertible selected row block, and B : V →ₗ[ℝ] Z the remaining block. Define `eliminate A B : W×Z →ₗ[ℝ] Z` by (w,z)↦z−B(A⁻¹w). Prove its kernel is the range of v↦(Av,Bv), and its value on the remaining-column inclusion z↦(0,z) is z.

For C : W×Z →ₗ[ℝ] T annihilating that graph, prove C=(C∘inr)∘eliminate. If T=Z, Z is finite dimensional and ker C=ker eliminate, prove C∘inr is invertible, give the actual LinearEquiv and the inverse factorization. This is the manuscript's claim that independent row systems with the same kernel differ by the restriction to the complementary columns. Smoothness of point-dependent coefficients and preservation of finite derivative vanishing are separate interfaces; no generic rank-minor or row-equivalence premise is presented as its own proof.
