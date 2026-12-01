module

public import Mathlib.Analysis.Normed.Lp.ProdLp
public import Mathlib.Topology.Maps.Basic
public import Mathlib.Tactic.Linarith

public section

namespace GenericRigidity

/-- A projection is open if each fiber point is reached by a continuous section. -/
theorem isOpenMap_of_covering_sections
    {X Y H : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {p : Y → X} (sectionAt : H → X → Y)
    (hcont : ∀ h, Continuous (sectionAt h))
    (hsection : ∀ h x, p (sectionAt h x) = x)
    (hcover : ∀ y, ∃ h, sectionAt h (p y) = y) :
    IsOpenMap p := by
  intro U hU
  have hImage : p '' U = ⋃ h, sectionAt h ⁻¹' U := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      obtain ⟨h, hh⟩ := hcover y
      apply Set.mem_iUnion.mpr
      refine ⟨h, ?_⟩
      change sectionAt h (p y) ∈ U
      exact hh.symm ▸ hy
    · intro hx
      obtain ⟨h, hh⟩ := Set.mem_iUnion.mp hx
      exact ⟨sectionAt h x, hh, hsection h x⟩
  rw [hImage]
  exact isOpen_iUnion fun h => hU.preimage (hcont h)

/-- The image of an open dense set under a continuous surjective projection
with covering continuous sections is open and dense. -/
theorem isOpen_dense_image_of_covering_sections
    {X Y H : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {p : Y → X} (sectionAt : H → X → Y)
    (hcont : ∀ h, Continuous (sectionAt h))
    (hsection : ∀ h x, p (sectionAt h x) = x)
    (hcover : ∀ y, ∃ h, sectionAt h (p y) = y)
    (hp : Continuous p) (hsurj : Function.Surjective p)
    {U : Set Y} (hU : IsOpen U) (hd : Dense U) :
    IsOpen (p '' U) ∧ Dense (p '' U) := by
  refine ⟨isOpenMap_of_covering_sections sectionAt hcont hsection hcover U hU, ?_⟩
  intro x
  obtain ⟨y, rfl⟩ := hsurj x
  exact image_closure_subset_closure_image hp ⟨y, hd y, rfl⟩

/-- In the Euclidean product metric, equality of all padded chord lengths
implies equality of the original chord lengths when the padding is shared. -/
theorem dist_eq_of_dist_withLp_pair_eq
    {X F G : Type*} [SeminormedAddCommGroup F] [SeminormedAddCommGroup G]
    {f g : X → F} {h : X → G}
    (heq : ∀ x y, dist (WithLp.toLp 2 (f x, h x)) (WithLp.toLp 2 (f y, h y)) =
      dist (WithLp.toLp 2 (g x, h x)) (WithLp.toLp 2 (g y, h y))) :
    ∀ x y, dist (f x) (f y) = dist (g x) (g y) := by
  intro x y
  have hp := heq x y
  rw [WithLp.prod_dist_eq_of_L2, WithLp.prod_dist_eq_of_L2] at hp
  simp only [WithLp.toLp_fst, WithLp.toLp_snd] at hp
  have hf : 0 ≤ dist (f x) (f y) ^ 2 + dist (h x) (h y) ^ 2 :=
    add_nonneg (sq_nonneg _) (sq_nonneg _)
  have hg : 0 ≤ dist (g x) (g y) ^ 2 + dist (h x) (h y) ^ 2 :=
    add_nonneg (sq_nonneg _) (sq_nonneg _)
  have hsq := congrArg (fun z : ℝ => z ^ 2) hp
  change _ ^ (2 : ℕ) = _ ^ (2 : ℕ) at hsq
  rw [Real.sq_sqrt hf, Real.sq_sqrt hg] at hsq
  nlinarith [dist_nonneg (x := f x) (y := f y), dist_nonneg (x := g x) (y := g y)]

end GenericRigidity
