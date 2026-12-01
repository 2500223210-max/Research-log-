module

public import GenericRigidity.Local.CommonSymbolRigidity
public import GenericRigidity.Local.FullRankChartGluing

/-! # Global metric rigidity from common-symbol chart points of the reference map -/

@[expose] public noncomputable section

namespace GenericRigidity.LocalRigidity.GraphRows

open Set MvPolynomial GenericRigidity.Jets
open scoped Topology ContDiff Manifold

local notation "E[" n "]" => EuclideanSpace ℝ (Fin n)

variable {k K s : ℕ} {M : Type*} [TopologicalSpace M] [ChartedSpace E[k+2] M]
  [IsManifold 𝓘(ℝ, E[k+2]) ∞ M]

/-- Good centers for a fixed top metric partial and the fixed scalar-kernel chart.
Every condition in this set depends only on the reference map. -/
def commonSymbolChartPoints (P : MvPolynomial (MetricVariable (k+2) K) ℝ)
    (v : MetricVariable (k+2) K) (f : C^∞⟮𝓘(ℝ, E[k+2]), M; 𝓘(ℝ, E[modelTarget k]), E[modelTarget k]⟯) :
    Set M :=
  {x | ∃ e : OpenPartialHomeomorph M E[k+2], e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E[k+2]) ∞ M ∧
    x ∈ e.source ∧ eval (Function.uncurry (rawEuclideanJet (k+4) (f ∘ e.symm) (e x)))
      (scalarKernelChart k).polynomial ≠ 0 ∧
    ∃ U : Set E[k+2], IsOpen U ∧ e x ∈ U ∧ U ⊆ e.target ∧
      (∀ y ∈ U, Function.Injective (fderiv ℝ (f ∘ e.symm) y)) ∧
      (∀ y ∈ U, HasSeparatingHessianPencils (f ∘ e.symm) y) ∧
      ∀ y ∈ U, eval (Function.uncurry (rawEuclideanJet (K+1) (f ∘ e.symm) y))
        (metricSymbolCondition (modelTarget k) P v) ≠ 0}

/-- On a preconnected source, dense common-symbol chart points and everywhere
full derivative rank of one reference map force a global motion for every
smooth comparison map with the same pullback metric. -/
theorem exists_global_motion_of_full_rank_and_common_symbol [PreconnectedSpace M] (hs : 2 ≤ s)
    (P : MvPolynomial (MetricVariable (k+2) K) ℝ) (v : MetricVariable (k+2) K)
    (hP : aeval (metricJetFamily (modelTarget k) K) P = 0) (hv : order v.2.val = K)
    (f : C^∞⟮𝓘(ℝ, E[k+2]), M; 𝓘(ℝ, E[modelTarget k]), E[modelTarget k]⟯)
    (hrank : ∀ x : M, ∃ e : OpenPartialHomeomorph M E[k+2],
      e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E[k+2]) ∞ M ∧ x ∈ e.source ∧
      ¬ (Local.derivativeMatrix hs (rawEuclideanJet s (f ∘ e.symm) (e x))).rank < modelTarget k)
    (hd : Dense (commonSymbolChartPoints P v f)) :
    ∀ g : C^∞⟮𝓘(ℝ, E[k+2]), M; 𝓘(ℝ, E[modelTarget k]), E[modelTarget k]⟯,
      pullbackMetric g = pullbackMetric f → ∃ Q : E[modelTarget k] ≃ₗᵢ[ℝ] E[modelTarget k],
        ∃ b : E[modelTarget k], ∀ x, g x = Q (f x) + b := by
  intro g hmetric
  apply exists_global_motion_of_full_rank_and_scalarChart_kernel hs
    (euclideanTuple (k+2)) (euclideanTuple (modelTarget k)) f g hmetric hrank hd
  intro x hx
  obtain ⟨e, he, hxe, hchart, U, hU, hxU, hUt, hi, hpencil, hsymbol⟩ := hx
  refine ⟨e, he, hxe, hchart, U, hU, hxU, hUt, ?_⟩
  have he' := contMDiffOn_symm_of_mem_maximalAtlas he
  have hf : ContDiffOn ℝ ∞ (f ∘ e.symm) U := (f.contMDiff.comp_contMDiffOn he').contDiffOn.mono hUt
  have hg : ContDiffOn ℝ ∞ (g ∘ e.symm) U := (g.contMDiff.comp_contMDiffOn he').contDiffOn.mono hUt
  have hm (a b : E[k+2]) : EqOn (coordinateGram (f ∘ e.symm) a b) (coordinateGram (g ∘ e.symm) a b) U := by
    intro y hy
    exact inner_fderiv_comp_eq_of_pullbackMetric_eq f g hmetric.symm
      ((he'.contMDiffAt (e.open_target.mem_nhds (hUt hy))).mdifferentiableAt (by simp)) a b
  apply scalarChart_kernel_of_common_symbol_on hP hU hf hg hi hm _ hpencil
  intro y hy
  exact ⟨v.1, v.2, hv, (eval_metricSymbolCondition_on P v hU hf hy).symm.trans_ne (hsymbol y hy)⟩

end GenericRigidity.LocalRigidity.GraphRows
