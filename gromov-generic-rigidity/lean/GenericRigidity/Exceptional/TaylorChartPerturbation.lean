module

public import GenericRigidity.Exceptional.ChartPerturbation
public import GenericRigidity.Jets.TaylorLinearFamily
public import Mathlib.Analysis.InnerProductSpace.PiL2

/-! Realize Taylor perturbations by a smooth linear family on the manifold. -/

@[expose] public section

namespace GenericRigidity.Exceptional

open Filter Function Set
open scoped ContDiff Manifold Topology

open GenericRigidity.Jets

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

theorem contDiff_euclideanTaylorEvaluationLinear (p : OrdinaryJet n q s) :
    ContDiff ℝ ∞ (euclideanTaylorEvaluationLinear n q s p) := by
  have hp : ContDiff ℝ ∞ (taylorEvaluationLinear n q s p) := by
    apply contDiff_pi.mpr
    intro a
    simp only [taylorEvaluationLinear_apply]
    exact contDiff_eval (taylorPolynomial p a)
  exact (EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin q)).symm.contDiff.comp
    (hp.comp (EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin n)).contDiff)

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

end
end GenericRigidity.Exceptional

