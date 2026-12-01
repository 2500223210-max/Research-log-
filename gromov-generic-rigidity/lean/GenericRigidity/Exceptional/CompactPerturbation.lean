module

public import GenericRigidity.Topology.Basic
public import Mathlib.Geometry.Manifold.ContMDiffMFDeriv

public section

namespace GenericRigidity.Whitney

open Set Filter TopologicalSpace
open scoped Manifold ContDiff Topology

variable {E M F P : Type*}
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ∞ M]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [TopologicalSpace P]

set_option maxHeartbeats 1200000 in
/-- A parameter family supported relative to one fixed map on a common compact
set is continuous for the strong Whitney topology once its chart derivatives
are jointly continuous. Only finitely many chart blocks can meet the compact
set, and the other blocks impose no new condition on the parameters. -/
theorem continuous_strong_of_eqOn_compl_compact
    (g : P → C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (base : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    {S : Set M} (hSc : IsCompact S) (hSclosed : IsClosed S)
    (hsupp : ∀ p, Set.EqOn (g p) base Sᶜ)
    (hcoord : ∀ (t : ChartTest E M) (k : ℕ) (p : P) {x : M},
      x ∈ t.carrier → ContinuousAt
        (fun z : P × M =>
          iteratedFDeriv ℝ k (fun y => g z.1 (t.chart.symm y)) (t.chart z.2)) (p, x)) :
    Continuous[inferInstance, strongTopology E M F] g := by
  classical
  rw [strongTopology, continuous_generateFrom_iff]
  intro W hW
  obtain ⟨f, r, tests, hfinite, rfl⟩ := hW
  apply isOpen_iff_mem_nhds.2
  intro p hp
  let touch : Set tests := {t | (t.val.carrier ∩ S).Nonempty}
  have htouch : touch.Finite := hfinite.finite_nonempty_inter_compact hSc
  let good (t : tests) (k : ℕ) (a : P) (x : M) : Prop :=
    ‖iteratedFDeriv ℝ k (fun y => g a (t.val.chart.symm y)) (t.val.chart x) -
      iteratedFDeriv ℝ k (fun y => f (t.val.chart.symm y)) (t.val.chart x)‖ < t.val.radius
  have hgood (t : tests) (k : ℕ) (hk : k ≤ r) :
      ∀ᶠ a in 𝓝 p, ∀ x ∈ t.val.carrier, good t k a x := by
    apply t.val.isCompact.eventually_forall_of_forall_eventually
    intro x hx
    have he := t.val.subset_source hx
    have hcenter : ContDiffAt ℝ ∞ (fun y => f (t.val.chart.symm y)) (t.val.chart x) := by
      have heinv := contMDiffAt_symm_of_mem_maximalAtlas t.val.compatible (t.val.chart.map_source he)
      exact (f.contMDiff.contMDiffAt.comp (t.val.chart x) heinv).contDiffAt
    have hcx : ContinuousAt
        (fun y : M =>
          iteratedFDeriv ℝ k (fun z => f (t.val.chart.symm z)) (t.val.chart y)) x :=
      (hcenter.continuousAt_iteratedFDeriv (k := k) (by simp)).comp
        (t.val.chart.continuousAt he)
    have hc : ContinuousAt
        (fun z : P × M => ‖iteratedFDeriv ℝ k (fun y => g z.1 (t.val.chart.symm y)) (t.val.chart z.2) -
          iteratedFDeriv ℝ k (fun y => f (t.val.chart.symm y)) (t.val.chart z.2)‖) (p, x) :=
      ((hcoord t.val k p hx).sub (hcx.comp continuousAt_snd)).norm
    exact hc.eventually_lt continuousAt_const (hp t.val t.property x hx k hk)
  have hsim : ∀ᶠ a in 𝓝 p, ∀ t ∈ touch, ∀ k ∈ Finset.range (r + 1),
      ∀ x ∈ t.val.carrier, good t k a x := by
    apply htouch.eventually_all.2
    intro t _
    apply (Finset.range (r + 1)).eventually_all.2
    exact fun k hk => hgood t k (Nat.lt_succ_iff.mp (Finset.mem_range.mp hk))
  filter_upwards [hsim] with a ha
  intro t ht x hx k hk
  let i : tests := ⟨t, ht⟩
  by_cases hit : i ∈ touch
  · exact ha i hit k (Finset.mem_range.mpr (Nat.lt_succ_of_le hk)) x hx
  have hxS : x ∉ S := fun h => hit ⟨x, hx, h⟩
  have he := t.subset_source hx
  have hpoint : t.chart.symm (t.chart x) ∈ Sᶜ := by
    rwa [t.chart.left_inv he]
  have hnear : ∀ᶠ y in 𝓝 (t.chart x), t.chart.symm y ∈ Sᶜ :=
    (t.chart.symm.continuousAt (t.chart.map_source he)) (hSclosed.isOpen_compl.mem_nhds hpoint)
  have heq : (fun y => g a (t.chart.symm y)) =ᶠ[𝓝 (t.chart x)]
      (fun y => g p (t.chart.symm y)) :=
    hnear.mono fun y hy => (hsupp a hy).trans (hsupp p hy).symm
  have h' : (fun y => g a (t.chart.symm y)) =ᶠ[𝓝[univ] (t.chart x)]
      (fun y => g p (t.chart.symm y)) := by simpa only [nhdsWithin_univ] using heq
  have hd := h'.iteratedFDerivWithin_eq heq.eq_of_nhds k
  simp only [iteratedFDerivWithin_univ] at hd
  rw [hd]
  exact hp t ht x hx k hk

end GenericRigidity.Whitney
