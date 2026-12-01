module

public import GenericRigidity.Local.HessianPencil
public import GenericRigidity.Local.GraphNormalCoordinates

/-! # Polynomial separation for the pencil at the actual marked graph -/

@[expose] public noncomputable section

open GenericRigidity.ScalarModel MvPolynomial Finset
open scoped BigOperators

namespace GenericRigidity.LocalRigidity

variable {k : ℕ}

/-- The graph weight at the marked point, applied entrywise over the covector polynomial ring. -/
def graphWeightedPolynomial (H : Var k → Var k → Poly k) : Poly k :=
  (∑ i : Fin k, ∑ j ∈ univ.erase i, H (.inl i) (.inl j)) -
  (∑ i : Fin k, H (.inr false) (.inl i)) + H (.inr false) (.inr true)

private theorem eval_graphWeightedPolynomial (H : Var k → Var k → Poly k) (ξ : Var k → ℝ) :
    eval ξ (graphWeightedPolynomial H) = Graph.weighted 1 (fun i j => eval ξ (H i j)) := by
  simp [graphWeightedPolynomial, Graph.weighted]

private theorem graph_weighted_mul (t : ℝ) (H : Var k → Var k → ℝ) :
    Graph.weighted 1 (fun i j => t * H i j) = t * Graph.weighted 1 H := by
  simp [Graph.weighted, mul_sub, mul_add, Finset.mul_sum]

/-- Multiplying the recovered diagonal symmetric product by all coordinates cancels each denominator. -/
def graphClearedSymProduct (b : Var k → Var k → ℝ) (i j : Var k) : Poly k :=
  C (1 / 2 : ℝ) * (X i * C (b j j) * (∏ a ∈ univ.erase j, X a) +
    X j * C (b i i) * (∏ a ∈ univ.erase i, X a))

/-- A polynomial on covectors that tests the graph pencil, with all diagonal
coordinate denominators cleared. Its outer factor also vanishes off the coordinate torus. -/
def graphPencilSeparator (b : Var k → Var k → ℝ) : Poly k :=
  let P : Poly k := ∏ i : Var k, X i
  P * (P * C (Graph.weighted 1 b) - graphWeightedPolynomial (graphClearedSymProduct b))

/-- On the torus the separator is exactly the square of the coordinate product
times the scalar equation of the pencil. -/
theorem eval_graphPencilSeparator_of_ne_zero (ξ : Var k → ℝ) (hξ : ∀ i, ξ i ≠ 0)
    (b : Var k → Var k → ℝ) :
    eval ξ (graphPencilSeparator b) = (∏ i, ξ i)^2 * Graph.pencilEquation ξ b := by
  let p := ∏ i, ξ i
  have hcofactor (i : Var k) : (∏ a ∈ univ.erase i, ξ a) = p / ξ i := by
    apply (eq_div_iff (hξ i)).mpr
    simpa only [mul_comm] using Finset.mul_prod_erase univ ξ (mem_univ i)
  have hentry (i j : Var k) : eval ξ (graphClearedSymProduct b i j) =
      p * Graph.symProduct ξ (fun a => b a a / ξ a) i j := by
    simp only [graphClearedSymProduct, map_mul, map_add, eval_C, eval_X, map_prod, hcofactor,
      Graph.symProduct]
    ring
  simp only [graphPencilSeparator, map_mul, map_sub, map_prod, eval_X, eval_C,
    eval_graphWeightedPolynomial, hentry, graph_weighted_mul, Graph.pencilEquation]
  change p * (p * _ - p * _) = p^2 * (_ - _)
  ring

/-- A zero coordinate kills the entire polynomial value for every input array. -/
theorem eval_graphPencilSeparator_of_coordinate_zero (ξ : Var k → ℝ) (i : Var k) (hi : ξ i = 0)
    (b : Var k → Var k → ℝ) : eval ξ (graphPencilSeparator b) = 0 := by
  simp only [graphPencilSeparator, map_mul, map_prod, eval_X, Finset.prod_eq_zero (mem_univ i) hi,
    zero_mul]

/-- A symmetric array on which this polynomial vanishes identically belongs
to the original graph Hessian span. -/
theorem mem_graphHessianSpace_of_separator_eq_zero (b : Var k → Var k → ℝ)
    (hs : ∀ i j, b i j = b j i) (hb : graphPencilSeparator b = 0) : b ∈ Graph.HessianSpace k := by
  apply (Graph.model_pencil_intersection b hs).mp
  intro ξ hξ
  apply (Graph.mem_pencil_iff b ξ).mp
  apply (Graph.mem_pencil_iff_equation b hs ξ hξ).mpr
  have h := eval_graphPencilSeparator_of_ne_zero ξ hξ b
  rw [hb, map_zero] at h
  exact (mul_eq_zero.mp h.symm).resolve_left (pow_ne_zero _ (Finset.prod_ne_zero_iff.mpr fun i _ => hξ i))

/-- Every pencil element is annihilated, including pencils on coordinate hyperplanes. -/
theorem eval_graphPencilSeparator_of_mem_pencil (ξ : Var k → ℝ) (b : Var k → Var k → ℝ)
    (hb : b ∈ Graph.pencil ξ) : eval ξ (graphPencilSeparator b) = 0 := by
  by_cases hξ : ∀ i, ξ i ≠ 0
  · rw [eval_graphPencilSeparator_of_ne_zero ξ hξ,
      (Graph.mem_pencil_iff_equation b (Graph.pencil_symmetric hb) ξ hξ).mp hb, mul_zero]
  · push Not at hξ
    obtain ⟨i, hi⟩ := hξ
    exact eval_graphPencilSeparator_of_coordinate_zero ξ i hi b

/-- The actual marked Euclidean graph has a separating Hessian pencil in every
model dimension, including the two-dimensional model with no vertical coordinates. -/
theorem hasSeparatingHessianPencils_graphOne (k : ℕ) :
    HasSeparatingHessianPencils (euclideanGraphModel k) (graphOne k) :=
  hasSeparatingHessianPencils_euclideanGraphModel k graphPencilSeparator
    mem_graphHessianSpace_of_separator_eq_zero eval_graphPencilSeparator_of_mem_pencil

end GenericRigidity.LocalRigidity
