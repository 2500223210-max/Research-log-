import GenericRigidity.Algebra.GraphGeometry

open Filter GenericRigidity.Algebra.ScalarModel GenericRigidity.Algebra.GraphGeometry
open scoped Topology

example (k : ℕ) :
    ∀ᶠ z : Var k → ℝ in 𝓝 (fun _ ↦ 1), Function.Injective (graphColumnMap z) ∧
      Function.Surjective (graphConstraintMap z) ∧
      LinearMap.range (graphColumnMap z) = LinearMap.ker (graphConstraintMap z) := by
  have hi (i : Var k) : ∀ᶠ z : Var k → ℝ in 𝓝 (fun _ ↦ 1), z i ≠ 0 :=
    (continuous_apply i).continuousAt.eventually_ne (by norm_num)
  filter_upwards [Filter.eventually_all.mpr hi] with z hz
  exact ⟨graphColumnMap_injective z hz, graphConstraintMap_surjective z (mul_ne_zero (hz _) (hz _)),
    range_graphColumnMap_eq_ker z hz⟩

example : Fintype.card (Vertical 0) = 0 := by decide
example : Fintype.card (Component 0) = 2 := by decide
