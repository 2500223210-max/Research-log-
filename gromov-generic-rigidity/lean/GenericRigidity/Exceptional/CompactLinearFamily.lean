module

public import GenericRigidity.Exceptional.CompactPerturbation
public import Mathlib.Geometry.Manifold.Algebra.Monoid
public import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace

public section

namespace GenericRigidity.Whitney

open Set Filter
open scoped Manifold ContDiff Topology

variable {E M F ι : Type*}
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ∞ M]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A finite collection of smooth perturbation directions with real
coefficients added to a fixed map. -/
def finiteLinearPerturbation
    (base : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (directions : ι → C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (T : Finset ι) (a : ι → ℝ) :
    C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯ :=
  ⟨fun x => base x + ∑ i ∈ T, a i • directions i x, by
    have hs : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) ∞
        (fun x => ∑ i ∈ T, a i • directions i x) :=
      contMDiff_finset_sum fun i _ => contMDiff_const.smul (directions i).contMDiff
    exact base.contMDiff.add hs⟩

theorem finiteLinearPerturbation_apply
    (base : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (directions : ι → C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (T : Finset ι) (a : ι → ℝ) (x : M) :
    finiteLinearPerturbation base directions T a x =
      base x + ∑ i ∈ T, a i • directions i x := rfl

private theorem contDiffAt_chartExpression
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (t : ChartTest E M) {x : M} (hx : x ∈ t.chart.source) :
    ContDiffAt ℝ ∞ (fun y => f (t.chart.symm y)) (t.chart x) := by
  have heinv := contMDiffAt_symm_of_mem_maximalAtlas t.compatible (t.chart.map_source hx)
  exact (f.contMDiff.contMDiffAt.comp (t.chart x) heinv).contDiffAt

/-- A finite linearly parameterized perturbation supported on one compact
set varies continuously in the strong Whitney topology. -/
theorem continuous_finiteLinearPerturbation_strong
    (base : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (directions : ι → C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (T : Finset ι) {S : Set M} (hSc : IsCompact S) (hSclosed : IsClosed S)
    (hsupp : ∀ i ∈ T, ∀ x ∉ S, directions i x = 0) :
    Continuous[inferInstance, strongTopology E M F]
      (finiteLinearPerturbation base directions T) := by
  classical
  apply continuous_strong_of_eqOn_compl_compact _ base hSc hSclosed
  · intro a x hx
    simp only [finiteLinearPerturbation_apply, add_right_eq_self]
    exact Finset.sum_eq_zero fun i hi => by rw [hsupp i hi x hx, smul_zero]
  · intro t k a x hx
    let coord (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) (y : M) :=
      iteratedFDeriv ℝ k (fun z => f (t.chart.symm z)) (t.chart y)
    have he (f) : ContinuousAt (coord f) x :=
      ((contDiffAt_chartExpression f t (t.subset_source hx)).continuousAt_iteratedFDeriv
        (k := k) (by simp)).comp (t.chart.continuousAt (t.subset_source hx))
    have hsum : ContinuousAt (fun z : (ι → ℝ) × M =>
        ∑ i ∈ T, z.1 i • coord (directions i) z.2) (a, x) := by
      induction T using Finset.induction_on with
      | empty => simp only [Finset.sum_empty]; exact continuousAt_const
      | insert i T hi ih =>
        simp only [Finset.sum_insert hi]
        exact (((continuous_apply i).continuousAt.comp continuousAt_fst).smul
          ((he (directions i)).comp continuousAt_snd)).add (ih (fun j hj => hsupp j
            (Finset.mem_insert_of_mem hj)))
    have hc : ContinuousAt (fun z : (ι → ℝ) × M =>
        coord base z.2 + ∑ i ∈ T, z.1 i • coord (directions i) z.2) (a, x) :=
      ((he base).comp continuousAt_snd).add hsum
    apply hc.congr_of_eventuallyEq
    have hnear : ∀ᶠ z : (ι → ℝ) × M in 𝓝 (a, x), z.2 ∈ t.chart.source :=
      continuousAt_snd (t.chart.open_source.mem_nhds (t.subset_source hx))
    filter_upwards [hnear] with z hz
    have hbase := (contDiffAt_chartExpression base t hz).of_le (by simp : (k : ℕ∞ω) ≤ ∞)
    have hdir (i : ι) := (contDiffAt_chartExpression (directions i) t hz).of_le
      (by simp : (k : ℕ∞ω) ≤ ∞)
    have hsumSmooth : ContDiffAt ℝ (k : ℕ∞ω)
        (fun y => ∑ i ∈ T, z.1 i • directions i (t.chart.symm y)) (t.chart z.2) :=
      ContDiffAt.sum fun i _ => contDiffAt_const.smul (hdir i)
    have hadd := iteratedFDeriv_add_apply hbase hsumSmooth
    have hs' : iteratedFDeriv ℝ k
        (fun y => ∑ i ∈ T, z.1 i • directions i (t.chart.symm y)) (t.chart z.2) =
          ∑ i ∈ T, z.1 i • coord (directions i) z.2 := by
      have ht := iteratedFDerivWithin_sum_apply (s := (univ : Set E)) uniqueDiffOn_univ
        (mem_univ (t.chart z.2))
        (fun i (_ : i ∈ T) => (contDiffAt_const.smul (hdir i)
          : ContDiffAt ℝ (k : ℕ∞ω)
            (fun y => z.1 i • directions i (t.chart.symm y)) (t.chart z.2)).contDiffWithinAt)
      rw [← iteratedFDerivWithin_univ]
      refine ht.trans ?_
      apply Finset.sum_congr rfl
      intro i _
      rw [iteratedFDerivWithin_univ, iteratedFDeriv_const_smul_apply' (hdir i)]
      rfl
    simp only [finiteLinearPerturbation_apply]
    change iteratedFDeriv ℝ k
      ((fun y => base (t.chart.symm y)) +
        (fun y => ∑ i ∈ T, z.1 i • directions i (t.chart.symm y))) (t.chart z.2) = _
    rw [hadd, hs']
    rfl

end GenericRigidity.Whitney
