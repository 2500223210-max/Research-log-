module

public import GenericRigidity.Globalization.MotionDerivatives
public import Mathlib.LinearAlgebra.Multilinear.Basis

/-! # From scalar coordinate matches to vector-valued jet matching

The source basis is fixed. Every target row has one functional for all derivative orders.
The row functionals need only be chosen at the point under consideration.
-/

public section

open Module

namespace GenericRigidity.LocalRigidity

variable {E F G ι τ : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [NormedAddCommGroup G] [NormedSpace ℝ G]
  {D : ℕ} {x : E} {f : E → F} {g : E → G}

/-- Scalar coordinate matches on source-basis words give a simultaneous vector-valued
match on arbitrary directions, with one linear map for every order from one through D. -/
theorem exists_jet_match_of_scalar_basis_matches (b : Basis ι ℝ E)
    (coord : G ≃L[ℝ] (τ → ℝ)) (hg : ContDiffAt ℝ D g x)
    (hrows : ∀ j : τ, ∃ a : F →L[ℝ] ℝ, ∀ k : ℕ, 1 ≤ k → k ≤ D → ∀ u : Fin k → ι,
      iteratedFDeriv ℝ k (fun y => coord (g y) j) x (fun i => b (u i)) =
        a (iteratedFDeriv ℝ k f x (fun i => b (u i)))) :
    ∃ L : F →L[ℝ] G, ∀ k : ℕ, 1 ≤ k → k ≤ D → ∀ v : Fin k → E,
      iteratedFDeriv ℝ k g x v = L (iteratedFDeriv ℝ k f x v) := by
  classical
  choose a ha using hrows
  let L := coord.symm.toContinuousLinearMap.comp (ContinuousLinearMap.pi a)
  refine ⟨L, fun k hk hD v ↦ ?_⟩
  have hmaps : iteratedFDeriv ℝ k g x = L.compContinuousMultilinearMap (iteratedFDeriv ℝ k f x) := by
    apply ContinuousMultilinearMap.toMultilinearMap_injective
    apply Basis.ext_multilinear (fun _ => b)
    intro u
    apply coord.injective
    ext j
    let proj := (ContinuousLinearMap.proj j : (τ → ℝ) →L[ℝ] ℝ).comp coord.toContinuousLinearMap
    have hj := ha j k hk hD u
    change iteratedFDeriv ℝ k (proj ∘ g) x (fun i => b (u i)) = _ at hj
    rw [proj.iteratedFDeriv_comp_left hg (mod_cast hD)] at hj
    change coord (iteratedFDeriv ℝ k g x (fun i => b (u i))) j =
      coord (coord.symm _) j
    rw [ContinuousLinearEquiv.apply_symm_apply]
    exact hj
  exact congrArg (fun M => M v) hmaps

/-- If each scalar component has the jets of an affine functional of f, constants
drop out in positive degree and the vector comparison has one linear jet match. -/
theorem exists_jet_match_of_scalar_affine_jets (b : Basis ι ℝ E)
    (coord : G ≃L[ℝ] (τ → ℝ)) (hf : ContDiffAt ℝ D f x) (hg : ContDiffAt ℝ D g x)
    (hrows : ∀ j : τ, ∃ a : F →L[ℝ] ℝ, ∃ c : ℝ, ∀ k : ℕ, 1 ≤ k → k ≤ D →
      ∀ u : Fin k → ι, iteratedFDeriv ℝ k (fun y => coord (g y) j) x (fun i => b (u i)) =
        iteratedFDeriv ℝ k (fun y => a (f y) + c) x (fun i => b (u i))) :
    ∃ L : F →L[ℝ] G, ∀ k : ℕ, 1 ≤ k → k ≤ D → ∀ v : Fin k → E,
      iteratedFDeriv ℝ k g x v = L (iteratedFDeriv ℝ k f x v) := by
  apply exists_jet_match_of_scalar_basis_matches b coord hg
  intro j
  obtain ⟨a, c, ha⟩ := hrows j
  refine ⟨a, fun k hk hD u ↦ ?_⟩
  rw [ha k hk hD u]
  rw [Globalization.iteratedFDeriv_eq_of_eventuallyEq_affine a c (by omega : k ≠ 0)
    (hf.of_le (mod_cast hD)) (Filter.EventuallyEq.rfl)]
  rfl

/-- The actual scalar derivative values through order D on all ordered tuples of
source-basis vectors. Symmetric derivatives may have duplicate words in this representation. -/
@[expose] noncomputable def basisWordJet (D : ℕ) (b : Basis ι ℝ E) (u : E → ℝ) (x : E) :
    ∀ k : Fin (D + 1), (Fin k.val → ι) → ℝ :=
  fun k w => iteratedFDeriv ℝ k.val u x (fun i => b (w i))

/-- Membership of each scalar jet in the span of the jets of one and the components of f
suffices. The proof extracts a functional for each row by span induction. -/
theorem exists_jet_match_of_scalar_jet_span {σ : Type*} (b : Basis ι ℝ E)
    (fCoord : F ≃L[ℝ] (σ → ℝ)) (gCoord : G ≃L[ℝ] (τ → ℝ))
    (hf : ContDiffAt ℝ D f x) (hg : ContDiffAt ℝ D g x)
    (hspan : ∀ j, basisWordJet D b (fun y => gCoord (g y) j) x ∈
      Submodule.span ℝ (insert (basisWordJet D b (fun _ => 1) x)
        (Set.range (fun i => basisWordJet D b (fun y => fCoord (f y) i) x)))) :
    ∃ L : F →L[ℝ] G, ∀ k : ℕ, 1 ≤ k → k ≤ D → ∀ v : Fin k → E,
      iteratedFDeriv ℝ k g x v = L (iteratedFDeriv ℝ k f x v) := by
  apply exists_jet_match_of_scalar_basis_matches b gCoord hg
  intro j
  let represented (J : ∀ k : Fin (D + 1), (Fin k.val → ι) → ℝ) :=
    ∃ a : F →L[ℝ] ℝ, ∀ (k : ℕ) (_ : 1 ≤ k) (hD : k ≤ D) (u : Fin k → ι),
      J ⟨k, by omega⟩ u = a (iteratedFDeriv ℝ k f x (fun i => b (u i)))
  change represented (basisWordJet D b (fun y => gCoord (g y) j) x)
  have hJ := hspan j
  generalize heq : basisWordJet D b (fun y => gCoord (g y) j) x = J at hJ ⊢
  clear heq
  induction hJ using Submodule.span_induction with
  | mem z hz =>
    rcases hz with rfl | ⟨i, rfl⟩
    · refine ⟨0, fun k hk hD u ↦ ?_⟩
      simp [basisWordJet, iteratedFDeriv_const_of_ne (by omega : k ≠ 0)]
    · let a := (ContinuousLinearMap.proj i : (σ → ℝ) →L[ℝ] ℝ).comp fCoord.toContinuousLinearMap
      refine ⟨a, fun k _ hD u ↦ ?_⟩
      change iteratedFDeriv ℝ k (a ∘ f) x (fun l => b (u l)) = _
      rw [a.iteratedFDeriv_comp_left hf (mod_cast hD)]
      rfl
  | zero =>
    exact ⟨0, fun _ _ _ _ ↦ rfl⟩
  | add z w _ _ hz hw =>
    obtain ⟨a, ha⟩ := hz
    obtain ⟨a', ha'⟩ := hw
    exact ⟨a + a', fun k hk hD u ↦ congrArg₂ (· + ·) (ha k hk hD u) (ha' k hk hD u)⟩
  | smul c z _ hz =>
    obtain ⟨a, ha⟩ := hz
    exact ⟨c • a, fun k hk hD u ↦ congrArg (c • ·) (ha k hk hD u)⟩

end GenericRigidity.LocalRigidity
