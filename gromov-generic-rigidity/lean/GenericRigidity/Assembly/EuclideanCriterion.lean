module

public import GenericRigidity.Assembly
public import GenericRigidity.Local.MetricSecondOrder
public import GenericRigidity.Pullback.Coordinates

/-! # Passing a Euclidean local rigidity criterion to manifolds -/

public section
namespace GenericRigidity

open Set Filter
open scoped Manifold ContDiff Topology

variable {n q s : ℕ} {M : Type*}
local notation "E" => EuclideanSpace ℝ (Fin n)
local notation "F" => EuclideanSpace ℝ (Fin q)
local notation "A" => Fin n → ℝ

/-- A nonzero polynomial forcing motion germs for smooth maps on Euclidean
open coordinate domains implies the generic metric rigidity theorem on every
smooth manifold satisfying its topological hypotheses. -/
theorem genericMetricRigidity_of_euclidean_local_criterion
    [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ,E) ∞ M]
    [T2Space M] [SecondCountableTopology M] [PreconnectedSpace M]
    (P : MvPolynomial (Jets.JetVariable n q s) ℝ) (hP : P ≠ 0)
    (hlocal : ∀ {U : Set A}, IsOpen U → ∀ (f g : A → F),
      ContDiffOn ℝ ∞ f U → ContDiffOn ℝ ∞ g U →
      (∀ a b : A, EqOn (LocalRigidity.coordinateGram g a b) (LocalRigidity.coordinateGram f a b) U) →
      ∀ x ∈ U, MvPolynomial.eval
        (Function.uncurry (Jets.jetAt s (fun y j => f y j) x)) P ≠ 0 →
      ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, g =ᶠ[𝓝 x] fun y => Q (f y) + b) :
    GenericMetricRigidity n q M := by
  obtain ⟨ι, hι, ⟨C⟩⟩ := (Whitney.exists_countable_compactChartCover : ∃ ι, Countable ι ∧ Nonempty (Whitney.CompactChartCover ι E M))
  let X := PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin n => ℝ)
  let Y := PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin q => ℝ)
  apply genericMetricRigidity_of_polynomial_local_criterion C X Y s P hP
  intro f g hgf j x hx hgood
  let e := C.chart j
  let U := X.symm ⁻¹' e.target
  let p := ordinaryChartParam e
  have hU : IsOpen U := e.open_target.preimage X.symm.continuous
  have hsrc : x ∈ e.source := C.block_subset_source j (interior_subset hx)
  have hpoint : X (e x) ∈ U := by
    change X.symm (X (e x)) ∈ e.target
    simpa using e.map_source hsrc
  have hsmooth (u : C^∞⟮𝓘(ℝ,E), M; 𝓘(ℝ,F), F⟯) : ContDiffOn ℝ ∞ ((u : M → F) ∘ p) U :=
    (Whitney.contDiffOn_inChart u e (C.compatible j)).comp X.symm.contDiff.contDiffOn
      (mapsTo_preimage _ _)
  have hgram (a b : A) :
      EqOn (LocalRigidity.coordinateGram ((g : M → F) ∘ p) a b)
        (LocalRigidity.coordinateGram ((f : M → F) ∘ p) a b) U := fun _ hz =>
    inner_fderiv_comp_eq_of_pullbackMetric_eq hgf
      (mdifferentiableAt_ordinaryChartParam (C.compatible j) hz) a b
  obtain ⟨Q, b, hQ⟩ := hlocal hU ((f : M → F) ∘ p) ((g : M → F) ∘ p)
    (hsmooth f) (hsmooth g) hgram (X (e x)) hpoint hgood
  refine ⟨Q, b, (e.eventually_nhds' (fun y => g y = Q (f y) + b) hsrc).mp ?_⟩
  have h := hQ.comp_tendsto (X.continuousAt (x := e x)).tendsto
  filter_upwards [h] with y hy
  change g (e.symm (X.symm (X y))) = Q (f (e.symm (X.symm (X y)))) + b at hy
  simpa only [ContinuousLinearEquiv.symm_apply_apply] using hy

end GenericRigidity
