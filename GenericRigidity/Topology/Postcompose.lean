module

public import GenericRigidity.Topology.Neighborhoods
public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.Geometry.Manifold.Algebra.LieGroup
public import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace

/-! # Postcomposition on Whitney smooth mapping spaces -/

@[expose] public section

open Set Filter
open scoped Manifold ContDiff Topology

namespace GenericRigidity.Whitney

variable {E M F G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup G] [NormedSpace ℝ G]

/-- Postcompose a smooth map by a continuous linear map of its target. -/
def postcomposeLinear (L : F →L[ℝ] G) (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) :
    C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, G), G⟯ :=
  ⟨fun x => L (f x), L.contMDiff.comp f.contMDiff⟩

/-- Postcomposition followed by translation by a fixed smooth map. -/
def postcomposeAffine (L : F →L[ℝ] G) (h : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, G), G⟯)
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, G), G⟯ :=
  ⟨fun x => L (f x) + h x, (L.contMDiff.comp f.contMDiff).add h.contMDiff⟩

@[simp] theorem postcomposeLinear_apply (L : F →L[ℝ] G)
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) (x : M) :
    postcomposeLinear L f x = L (f x) := rfl

@[simp] theorem postcomposeAffine_apply (L : F →L[ℝ] G)
    (h : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, G), G⟯) (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) (x : M) :
    postcomposeAffine L h f x = L (f x) + h x := rfl

/-- The same operator norm bounds every derivative order of an affine
postcomposition. The derivatives of the fixed summand cancel. -/
theorem norm_iteratedFDeriv_postcomposeAffine_sub_le (L : F →L[ℝ] G)
    {f g : E → F} {h : E → G} {x : E} {k : ℕ}
    (hf : ContDiffAt ℝ k f x) (hg : ContDiffAt ℝ k g x) (hh : ContDiffAt ℝ k h x) :
    ‖iteratedFDeriv ℝ k ((L ∘ f) + h) x - iteratedFDeriv ℝ k ((L ∘ g) + h) x‖ ≤
      ‖L‖ * ‖iteratedFDeriv ℝ k f x - iteratedFDeriv ℝ k g x‖ := by
  rw [iteratedFDeriv_add_apply (L.contDiff.contDiffAt.comp x hf) hh,
    iteratedFDeriv_add_apply (L.contDiff.contDiffAt.comp x hg) hh, add_sub_add_right_eq_sub,
    L.iteratedFDeriv_comp_left hf le_rfl, L.iteratedFDeriv_comp_left hg le_rfl]
  have hsub (A B : E [×k]→L[ℝ] F) :
      L.compContinuousMultilinearMap A - L.compContinuousMultilinearMap B =
        L.compContinuousMultilinearMap (A - B) := by
    ext v
    exact (L.map_sub _ _).symm
  rw [hsub]
  exact L.norm_compContinuousMultilinearMap_le _

private theorem contDiffAt_test (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (t : ChartTest E M) {x : M} (hx : x ∈ t.carrier) (k : ℕ) :
    ContDiffAt ℝ k (fun y => f (t.chart.symm y)) (t.chart x) :=
  ((contDiffOn_inChart f t.chart t.compatible).contDiffAt
    (t.chart.open_target.mem_nhds (t.chart.map_source (t.subset_source hx)))).of_le (by simp)

private theorem exists_postcomposeAffine_mapsTo (L : F →L[ℝ] G)
    (h : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, G), G⟯) (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯)
    (r : ℕ) (tests : Set (ChartTest E M)) :
    ∃ (δ : tests → ℝ) (hδ : ∀ i, 0 < δ i), MapsTo (postcomposeAffine L h)
      (chartNeighborhood E M F f r (withRadii tests δ hδ))
      (chartNeighborhood E M G (postcomposeAffine L h f) r tests) := by
  let δ (i : tests) := i.val.radius / (‖L‖ + 1)
  have hδ (i : tests) : 0 < δ i := div_pos i.val.radius_pos (by positivity)
  refine ⟨δ, hδ, ?_⟩
  intro g hg t ht x hx k hk
  have hbound := norm_iteratedFDeriv_postcomposeAffine_sub_le L
    (contDiffAt_test g t hx k) (contDiffAt_test f t hx k) (contDiffAt_test h t hx k)
  apply hbound.trans_lt
  let d := ‖iteratedFDeriv ℝ k (fun y => g (t.chart.symm y)) (t.chart x) -
    iteratedFDeriv ℝ k (fun y => f (t.chart.symm y)) (t.chart x)‖
  have hd : d < t.radius / (‖L‖ + 1) :=
    hg _ ⟨(⟨t, ht⟩ : tests), rfl⟩ x hx k hk
  calc
    ‖L‖ * d ≤ (‖L‖ + 1) * d :=
      mul_le_mul_of_nonneg_right (by linarith) (norm_nonneg _)
    _ < t.radius := by simpa only [mul_comm d] using (lt_div_iff₀ (by positivity)).mp hd

/-- A fixed continuous linear postcomposition and a fixed smooth offset act continuously
in the strong Whitney topology, also on noncompact sources. -/
theorem continuous_postcomposeAffine_strong (L : F →L[ℝ] G)
    (h : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, G), G⟯) :
    Continuous[strongTopology E M F, strongTopology E M G] (postcomposeAffine L h) := by
  let := strongTopology E M F
  let := strongTopology E M G
  apply continuous_iff_continuousAt.mpr
  intro f
  apply ((nhds_basis_strong f).tendsto_iff (nhds_basis_strong (postcomposeAffine L h f))).mpr
  rintro ⟨r, tests⟩ ht
  obtain ⟨δ, hδ, hm⟩ := exists_postcomposeAffine_mapsTo L h f r tests
  exact ⟨⟨r, withRadii tests δ hδ⟩, locallyFinite_withRadii ht δ hδ, hm⟩

/-- The same affine operation is continuous for the weak smooth topology. -/
theorem continuous_postcomposeAffine_weak (L : F →L[ℝ] G)
    (h : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, G), G⟯) :
    Continuous[weakTopology E M F, weakTopology E M G] (postcomposeAffine L h) := by
  let := weakTopology E M F
  let := weakTopology E M G
  apply continuous_iff_continuousAt.mpr
  intro f
  apply ((nhds_basis_weak f).tendsto_iff (nhds_basis_weak (postcomposeAffine L h f))).mpr
  rintro ⟨r, tests⟩ ht
  obtain ⟨δ, hδ, hm⟩ := exists_postcomposeAffine_mapsTo L h f r tests
  exact ⟨⟨r, withRadii tests δ hδ⟩,
    finite_coe_iff.mpr (finite_withRadii (finite_coe_iff.mp ht) δ hδ), hm⟩

theorem continuous_postcomposeLinear_strong (L : F →L[ℝ] G) :
    Continuous[strongTopology E M F, strongTopology E M G] (postcomposeLinear L) := by
  let := strongTopology E M F
  let := strongTopology E M G
  exact (continuous_postcomposeAffine_strong (E := E) (M := M) L (ContMDiffMap.const 0)).congr
    fun f => ContMDiffMap.ext fun x => add_zero (L (f x))

theorem continuous_postcomposeLinear_weak (L : F →L[ℝ] G) :
    Continuous[weakTopology E M F, weakTopology E M G] (postcomposeLinear L) := by
  let := weakTopology E M F
  let := weakTopology E M G
  exact (continuous_postcomposeAffine_weak (E := E) (M := M) L (ContMDiffMap.const 0)).congr
    fun f => ContMDiffMap.ext fun x => add_zero (L (f x))
end GenericRigidity.Whitney
