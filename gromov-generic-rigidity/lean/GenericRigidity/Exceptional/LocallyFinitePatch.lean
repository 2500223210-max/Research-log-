module

public import Mathlib.Geometry.Manifold.ContMDiffMap
public import Mathlib.Topology.Compactness.LocallyFinite

public section

namespace GenericRigidity

open Filter Set
open scoped Manifold ContDiff Topology

variable {E M F : Type*}
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Consecutive functions that agree off a locally finite family of change
sets stabilize together on a neighborhood of each source point. -/
theorem exists_locally_stable_of_locallyFinite_changes
    (f : ℕ → M → F) (A : ℕ → Set M) (hA : LocallyFinite A)
    (hstep : ∀ n, EqOn (f (n + 1)) (f n) (A n)ᶜ) :
    ∀ x : M, ∃ (V : Set M) (N : ℕ), V ∈ 𝓝 x ∧
      ∀ n ≥ N, EqOn (f n) (f N) V := by
  intro x
  obtain ⟨V, hV, hfinite⟩ := hA x
  obtain ⟨B, hB⟩ := hfinite.bddAbove
  refine ⟨V, B + 1, hV, ?_⟩
  intro n hn y hy
  induction n, hn using Nat.le_induction with
  | base => rfl
  | succ n hn ih =>
    have hout : y ∉ A n := by
      intro hyA
      have hle : n ≤ B := hB (show n ∈ {i | (A i ∩ V).Nonempty} from ⟨y, hyA, hy⟩)
      omega
    exact (hstep n hout).trans ih

/-- A sequence of smooth maps with locally finite changes has a smooth limit
that agrees with every sufficiently late stage as a germ at each point. -/
theorem exists_smooth_germ_limit_of_locallyFinite_changes
    (f : ℕ → C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) (A : ℕ → Set M) (hA : LocallyFinite A)
    (hstep : ∀ n, EqOn (f (n + 1)) (f n) (A n)ᶜ) :
    ∃ g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯, ∀ x : M, ∃ N : ℕ,
      ∀ n ≥ N, (g : M → F) =ᶠ[𝓝 x] f n := by
  classical
  have hloc := exists_locally_stable_of_locallyFinite_changes
    (fun n => (f n : M → F)) A hA hstep
  have hvalue (x : M) : ∃ y : F, ∀ᶠ n : ℕ in atTop, f n x = y := by
    obtain ⟨V, N, hV, hNV⟩ := hloc x
    exact ⟨f N x, eventually_atTop.mpr ⟨N, fun n hn => hNV n hn (mem_of_mem_nhds hV)⟩⟩
  let g : M → F := fun x => Classical.choose (hvalue x)
  have hg (x : M) : ∀ᶠ n : ℕ in atTop, f n x = g x :=
    Classical.choose_spec (hvalue x)
  have heq (x : M) : ∃ N : ℕ, ∀ n ≥ N, g =ᶠ[𝓝 x] f n := by
    obtain ⟨V, N, hV, hNV⟩ := hloc x
    refine ⟨N, fun n hn => ?_⟩
    filter_upwards [hV] with y hy
    have hyN : ∀ᶠ k : ℕ in atTop, f k y = f N y :=
      eventually_atTop.mpr ⟨N, fun k hk => hNV k hk hy⟩
    obtain ⟨k, hgk, hkN⟩ := ((hg y).and hyN).exists
    exact hgk.symm.trans (hkN.trans (hNV n hn hy).symm)
  have hgs : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) ∞ g := by
    intro x
    obtain ⟨N, hN⟩ := heq x
    exact ((f N).contMDiff x).congr_of_eventuallyEq (hN N le_rfl)
  exact ⟨⟨g, hgs⟩, heq⟩

/-- The locally stable limit keeps every eventual pointwise condition that
depends only on the germ at the point. This applies to finite derivative
bounds and avoidance of a fixed subset of a jet fiber. -/
theorem smooth_germ_limit_satisfies
    {f : ℕ → C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯}
    {g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯}
    (hlim : ∀ x : M, ∃ N : ℕ, ∀ n ≥ N, (g : M → F) =ᶠ[𝓝 x] f n)
    (property : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯ → M → Prop)
    (hlocal : ∀ x (u v : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯), (u : M → F) =ᶠ[𝓝 x] v → property v x → property u x)
    (hprop : ∀ x : M, ∀ᶠ n : ℕ in atTop, property (f n) x) :
    ∀ x, property g x := by
  intro x
  obtain ⟨N, hN⟩ := hlim x
  obtain ⟨K, hK⟩ := eventually_atTop.mp (hprop x)
  exact hlocal x g (f (max N K)) (hN (max N K) (le_max_left _ _))
    (hK (max N K) (le_max_right _ _))


/-- Patch one condition at a time. At each step it suffices to preserve the
baseline and the conditions already established. Local finiteness and germ
invariance carry all the conditions to a single smooth map. -/
theorem exists_smoothMap_of_locallyFinite_patch_steps
    (f₀ : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (A : ℕ → Set M) (hA : LocallyFinite A)
    (baseline : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯ → M → Prop)
    (goal : ℕ → C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯ → M → Prop)
    (hbase : ∀ x, baseline f₀ x)
    (hbaseLocal : ∀ x (u v : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯),
      (u : M → F) =ᶠ[𝓝 x] v → baseline v x → baseline u x)
    (hgoalLocal : ∀ j x (u v : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯),
      (u : M → F) =ᶠ[𝓝 x] v → goal j v x → goal j u x)
    (hstep : ∀ n f, (∀ x, baseline f x) → (∀ j < n, ∀ x, goal j f x) →
      ∃ g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯, EqOn g f (A n)ᶜ ∧
        (∀ x, baseline g x) ∧ (∀ j < n + 1, ∀ x, goal j g x)) :
    ∃ g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯,
      (∀ x, baseline g x) ∧ ∀ j x, goal j g x := by
  classical
  let Stage (n : ℕ) :=
    {f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯ // (∀ x, baseline f x) ∧ ∀ j < n, ∀ x, goal j f x}
  let advance (n : ℕ) (u : Stage n) : Stage (n + 1) :=
    ⟨_, (Classical.choose_spec (hstep n u.1 u.2.1 u.2.2)).2⟩
  let state : ∀ n, Stage n := Nat.rec
    ⟨f₀, hbase, fun _ hj => (Nat.not_lt_zero _ hj).elim⟩ advance
  let f (n : ℕ) : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯ := (state n).1
  have hagree (n : ℕ) : EqOn (f (n + 1)) (f n) (A n)ᶜ :=
    (Classical.choose_spec (hstep n (state n).1 (state n).2.1 (state n).2.2)).1
  obtain ⟨g, hlim⟩ := exists_smooth_germ_limit_of_locallyFinite_changes f A hA hagree
  refine ⟨g, smooth_germ_limit_satisfies hlim baseline hbaseLocal
    (fun x => Filter.Eventually.of_forall fun n => (state n).2.1 x), ?_⟩
  intro j
  exact smooth_germ_limit_satisfies hlim (goal j) (hgoalLocal j) (fun x =>
    eventually_atTop.mpr ⟨j + 1, fun n hn => (state n).2.2 j hn x⟩)

end GenericRigidity
