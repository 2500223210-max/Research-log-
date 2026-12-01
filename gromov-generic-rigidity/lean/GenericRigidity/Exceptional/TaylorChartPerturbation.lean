module

public import GenericRigidity.Exceptional.ChartPerturbation
public import GenericRigidity.Jets.LocalMetric
public import GenericRigidity.Jets.TaylorLinearFamily
public import Mathlib.Analysis.InnerProductSpace.PiL2

/-! Realize Taylor perturbations by a smooth linear family on the manifold. -/

@[expose] public section

namespace GenericRigidity.Exceptional

open Filter Function Set
open scoped ContDiff Manifold Topology

open GenericRigidity.Jets GenericRigidity.Jets.ChartBridge

variable {n q s : ℕ}

noncomputable section

/-- Taylor evaluation transported to the Euclidean spaces of the manifold statement. -/
def euclideanTaylorEvaluationLinear (n q s : ℕ) :
    OrdinaryJet n q s →ₗ[ℝ] (EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin q)) where
  toFun p x := (EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin q)).symm
    (taylorEvaluationLinear n q s p (EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin n) x))
  map_add' p r := by
    funext x
    simp only [map_add, Pi.add_apply]
  map_smul' c p := by
    funext x
    simp only [RingHom.id_apply, map_smul, Pi.smul_apply]

theorem contDiff_taylorEvaluationLinear (p : OrdinaryJet n q s) :
    ContDiff ℝ ∞ (taylorEvaluationLinear n q s p) := by
  apply contDiff_pi.mpr
  intro a
  simp only [taylorEvaluationLinear_apply]
  exact contDiff_eval (taylorPolynomial p a)

theorem contDiff_euclideanTaylorEvaluationLinear (p : OrdinaryJet n q s) :
    ContDiff ℝ ∞ (euclideanTaylorEvaluationLinear n q s p) :=
  (EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin q)).symm.contDiff.comp
    ((contDiff_taylorEvaluationLinear p).comp (EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin n)).contDiff)

/-- Taylor perturbations on a chart have one compact support and recover exactly the
ordinary Taylor family in scalar coordinate germs near the compact test set. -/
theorem exists_euclideanTaylorChartPerturbation {M : Type*} [TopologicalSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    [IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M] [T2Space M] [SecondCountableTopology M]
    (e : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n)))
    (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M)
    {K : Set M} (hK : IsCompact K) (hKe : K ⊆ e.source) :
    ∃ L : Set M, IsCompact L ∧ L ⊆ e.source ∧
      ∃ Φ : OrdinaryJet n q s →ₗ[ℝ]
          C^∞⟮𝓘(ℝ, EuclideanSpace ℝ (Fin n)), M;
            𝓘(ℝ, EuclideanSpace ℝ (Fin q)), EuclideanSpace ℝ (Fin q)⟯,
        (∀ p, tsupport (Φ p : M → EuclideanSpace ℝ (Fin q)) ⊆ L) ∧
        (∀ x ∈ K, ∀ᶠ y in 𝓝 (EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin n) (e x)),
          ∀ p, EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin q)
                (Φ p (e.symm ((EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin n)).symm y))) =
            taylorEvaluationLinear n q s p y) := by
  let cin := EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin n)
  let cout := EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin q)
  obtain ⟨L, hL, hLe, Φ, hΦsupp, _, hΦ⟩ :=
    exists_chartPerturbation e he hK hKe (euclideanTaylorEvaluationLinear n q s)
      contDiff_euclideanTaylorEvaluationLinear
  refine ⟨L, hL, hLe, Φ, hΦsupp, ?_⟩
  intro x hx
  have hcin : Tendsto cin.symm (𝓝 (cin (e x))) (𝓝 (e x)) := by
    simpa only [ContinuousLinearEquiv.symm_apply_apply]
      using cin.symm.continuous.continuousAt.tendsto (x := cin (e x))
  filter_upwards [hcin.eventually (hΦ x hx)] with y hy p
  change cout (Φ p (e.symm (cin.symm y))) = _
  rw [hy p]
  change cout (cout.symm (taylorEvaluationLinear n q s p (cin (cin.symm y)))) = _
  rw [ContinuousLinearEquiv.apply_symm_apply, ContinuousLinearEquiv.apply_symm_apply]

/-- The open coordinate image in the ordinary function-space coordinates used by the jet API. -/
def euclideanChartTarget {M : Type*} [TopologicalSpace M]
    (e : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n))) : Set (Fin n → ℝ) :=
  (EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin n)).symm ⁻¹' e.target

theorem isOpen_euclideanChartTarget {M : Type*} [TopologicalSpace M]
    (e : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n))) :
    IsOpen (euclideanChartTarget e) :=
  e.open_target.preimage (EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin n)).symm.continuous


theorem mem_euclideanChartTarget_of_mem_source {M : Type*} [TopologicalSpace M]
    (e : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n))) {x : M} (hx : x ∈ e.source) :
    EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin n) (e x) ∈ euclideanChartTarget e := by
  simpa only [euclideanChartTarget, mem_preimage, ContinuousLinearEquiv.symm_apply_apply]
    using e.map_source hx


section ChartCoordinates

variable {M : Type*} [TopologicalSpace M]
  [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]

/-- Express a smooth Euclidean-valued map in the ordinary scalar coordinates of its chart. -/
def euclideanChartCoordinates (e : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n)))
    (f : C^∞⟮𝓘(ℝ, EuclideanSpace ℝ (Fin n)), M;
      𝓘(ℝ, EuclideanSpace ℝ (Fin q)), EuclideanSpace ℝ (Fin q)⟯) :
    (Fin n → ℝ) → Fin q → ℝ :=
  fun y => (EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin q))
    (f (e.symm ((EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin n)).symm y)))

@[simp] theorem euclideanChartCoordinates_add
    (e : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n)))
    (f g : C^∞⟮𝓘(ℝ, EuclideanSpace ℝ (Fin n)), M;
      𝓘(ℝ, EuclideanSpace ℝ (Fin q)), EuclideanSpace ℝ (Fin q)⟯) :
    euclideanChartCoordinates e (f + g) = euclideanChartCoordinates e f + euclideanChartCoordinates e g := by
  funext y
  simp only [euclideanChartCoordinates, ContMDiffMap.coe_add, Pi.add_apply, map_add]

theorem contDiffOn_euclideanChartCoordinates [IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M]
    (e : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n)))
    (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M)
    (f : C^∞⟮𝓘(ℝ, EuclideanSpace ℝ (Fin n)), M;
      𝓘(ℝ, EuclideanSpace ℝ (Fin q)), EuclideanSpace ℝ (Fin q)⟯) :
    ContDiffOn ℝ ∞ (euclideanChartCoordinates e f) (euclideanChartTarget e) := by
  intro y hy
  let cin := EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin n)
  let cout := EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin q)
  have hs := contMDiffAt_symm_of_mem_maximalAtlas he
    (show cin.symm y ∈ e.target from hy)
  have hf : ContDiffAt ℝ ∞ (fun z => f (e.symm z)) (cin.symm y) :=
    (f.contMDiff.contMDiffAt.comp _ hs).contDiffAt
  exact (cout.contDiff.contDiffAt.comp y
    (hf.comp y cin.symm.contDiff.contDiffAt)).contDiffWithinAt

/-- Germ equality of a local perturbation with a Taylor polynomial gives addition
of its Taylor jet to the background jet at the same coordinate point. -/
theorem jetAt_euclideanChartCoordinates_add_taylor_of_eventuallyEq
    [IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M]
    (e : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n)))
    (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M)
    (f g : C^∞⟮𝓘(ℝ, EuclideanSpace ℝ (Fin n)), M;
      𝓘(ℝ, EuclideanSpace ℝ (Fin q)), EuclideanSpace ℝ (Fin q)⟯)
    {y : Fin n → ℝ} (hy : y ∈ euclideanChartTarget e) (p : OrdinaryJet n q s)
    (hg : euclideanChartCoordinates e g =ᶠ[𝓝 y] taylorEvaluationLinear n q s p) :
    jetAt s (euclideanChartCoordinates e (f + g)) y =
      jetAt s (euclideanChartCoordinates e f) y + jetAt s (taylorEvaluationLinear n q s p) y := by
  have hEq : euclideanChartCoordinates e (f + g) =ᶠ[𝓝 y]
      euclideanChartCoordinates e f + taylorEvaluationLinear n q s p := by
    filter_upwards [hg] with z hz
    simp only [euclideanChartCoordinates_add, Pi.add_apply, hz]
  rw [jetAt_eventuallyEq (s := s) hEq]
  exact jetAt_add_of_contDiffOn s (isOpen_euclideanChartTarget e)
    (contDiffOn_euclideanChartCoordinates e he f) (contDiff_taylorEvaluationLinear p).contDiffOn hy

end ChartCoordinates

end
end GenericRigidity.Exceptional




