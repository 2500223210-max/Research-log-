module

public import GenericRigidity.Algebra.EuclideanSourceModel

/-! The explicit maximal-target model for every admissible source dimension. -/
@[expose] public noncomputable section
namespace GenericRigidity.Algebra.ModelWitness

open GraphGeometry ScalarModel Jets.Ordinary
open scoped Manifold ContDiff

abbrev E (n : ℕ) := EuclideanSpace ℝ (Fin n)
abbrev N (n : ℕ) := n*(n+1)/2-1

def ones (n : ℕ) : E n := WithLp.toLp 2 (fun _ => 1)

def derivativeRow {n q : ℕ} (F : E n → E q) (x : E n) :
    Fin n ⊕ (Fin n × Fin n) → E q
  | .inl i => fderiv ℝ F x (EuclideanSpace.single i 1)
  | .inr (i,j) => fderiv ℝ (fun y => fderiv ℝ F y (EuclideanSpace.single j 1)) x
      (EuclideanSpace.single i 1)

theorem target_bounds (n : ℕ) (hn : 2 ≤ n) : 1 ≤ N n ∧ N n < n*(n+1)/2 := by
  have h : 6 ≤ n*(n+1) := Nat.mul_le_mul hn (by omega : 3 ≤ n+1)
  unfold N
  omega

theorem exists_model (n : ℕ) (hn : 2 ≤ n) :
    ∃ F : C^∞⟮𝓘(ℝ, E n), E n; 𝓘(ℝ, E (N n)), E (N n)⟯,
      (∀ x : E n, Function.Injective (mvfderiv 𝓘(ℝ, E n) F x)) ∧
      Submodule.span ℝ (Set.range (derivativeRow F (ones n))) = ⊤ := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k+2 := ⟨n-2, by omega⟩
  refine ⟨EuclideanSourceModel.graph k, EuclideanSourceModel.mvfderiv_injective, ?_⟩
  apply top_unique
  rw [← EuclideanSourceModel.span_row_one k]
  apply Submodule.span_mono
  rintro v ⟨r,rfl⟩
  cases r with
  | inl i => exact ⟨.inl (graphCoordinates k i), rfl⟩
  | inr r =>
    exact ⟨.inr (graphCoordinates k (rowPair r).1, graphCoordinates k (rowPair r).2), rfl⟩

end GenericRigidity.Algebra.ModelWitness
