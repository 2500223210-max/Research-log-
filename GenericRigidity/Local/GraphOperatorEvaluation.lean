module

public import GenericRigidity.Local.HessianGraphScaling
public import GenericRigidity.ScalarModel

/-! Identify the paper's weighted Hessian equation with the scalar model operator. -/

public section

open MvPolynomial GenericRigidity.ScalarModel
open Sum (inl inr)

namespace GenericRigidity.Local

variable {k : ℕ}

private theorem weightedGraph_eq (b : Var k → Var k → ℝ) (hs : ∀ i j, b i j = b j i) :
    weightedHessianEntries hessianGraphWeight b =
      2 * ((∑ i : Fin k, ∑ j ∈ Finset.univ.erase i, b (inl i) (inl j)) -
        (∑ i : Fin k, b (inr false) (inl i)) + b (inr false) (inr true)) := by
  have hrow (i : Fin k) :
      (∑ j : Fin k, hessianGraphWeight (inl i) (inl j) * b (inl i) (inl j)) =
        2 * ∑ j ∈ Finset.univ.erase i, b (inl i) (inl j) := by
    rw [← Finset.sum_erase_add Finset.univ _ (Finset.mem_univ i), Finset.mul_sum]
    simp only [hessianGraphWeight, if_true, zero_mul, add_zero]
    apply Finset.sum_congr rfl
    intro j hj
    simp [Ne.symm (Finset.ne_of_mem_erase hj)]
  unfold weightedHessianEntries
  simp only [Fintype.sum_sum_type, Fintype.sum_bool, Finset.sum_add_distrib]
  simp_rw [hrow]
  simp [hessianGraphWeight, ← Finset.mul_sum,
    hs (inl _) (inr false), hs (inr true) (inr false)] <;> ring

/-- Twice the scalar operator evaluated at a point is the symmetric weighted Hessian sum. -/
theorem two_mul_eval_operator
    (P : Poly k) (x : Var k → ℝ) :
    2 * eval x (operator P) = weightedHessianEntries hessianGraphWeight
      (fun i j => x i * x j * polynomialHessianAt x P i j) := by
  let b (i j : Var k) := x i * x j * polynomialHessianAt x P i j
  have hb : ∀ i j, b i j = b j i := by
    intro i j
    simp only [b, mul_comm (x i), polynomialHessianAt, pderiv_comm i j P]
  have he {i j : Var k} (h : j ≠ i) : eval x (euler i (euler j P)) = b i j := by
    rw [euler_euler_of_ne h]
    simp [b, polynomialHessianAt]
  rw [weightedGraph_eq b hb]
  congr 1
  unfold operator
  rw [map_add, map_sub, map_sum, map_sum]
  apply congrArg₂ (· + ·)
  · apply congrArg₂ (· - ·)
    · apply Finset.sum_congr rfl
      intro i _
      rw [map_sum]
      apply Finset.sum_congr rfl
      intro j hj
      exact he (Sum.inl_injective.ne (Finset.ne_of_mem_erase hj))
    · apply Finset.sum_congr rfl
      intro i _
      exact he (by simp)
  · exact he (by simp)

end GenericRigidity.Local
