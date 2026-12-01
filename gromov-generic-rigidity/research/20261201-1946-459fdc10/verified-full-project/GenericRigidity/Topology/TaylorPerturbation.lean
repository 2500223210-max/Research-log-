module

public import GenericRigidity.Topology.ChartCover
public import GenericRigidity.Topology.CompactPerturbation
public import GenericRigidity.Topology.TaylorTranslation
public import Mathlib.Analysis.InnerProductSpace.PiL2

/-! # Realization of Taylor perturbations on a compact chart block -/

@[expose] public section

open Set Filter Function
open scoped Manifold ContDiff Topology BigOperators

namespace GenericRigidity.Whitney

variable {E M F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] [NormedAddCommGroup F] [NormedSpace ℝ F]
  {ι J : Type*} [Fintype J]

/-- Cut off finitely many fixed chart functions, all with support in the same outer
chart neighborhood. A single neighborhood of the whole block works for all parameters. -/
theorem CompactChartCover.exists_finitePerturbation [FiniteDimensional ℝ E] [T2Space M]
    [SecondCountableTopology M] [IsManifold 𝓘(ℝ,E) ∞ M]
    (C : CompactChartCover ι E M) (i : ι) (f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯)
    (v : J → E → F) (hv : ∀ j, ContDiffOn ℝ ∞ (v j) (C.chart i).target) :
    ∃ h : J → C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯,
      (∀ j, support (h j : M → F) ⊆ C.outer i) ∧
      Continuous[inferInstance, strongTopology E M F] (finitePerturbation f h) ∧
      ∀ᶠ x in 𝓝ˢ (C.block i), ∀ a, finitePerturbation f h a x =
        f x + ∑ j, a j • v j (C.chart i x) := by
  choose h hnear hout hcomp _ using fun j => C.exists_extension i (v j) (hv j)
  refine ⟨h, hout, continuous_finitePerturbation_strong f h hcomp, ?_⟩
  filter_upwards [eventually_all.mpr hnear] with x hx
  intro a
  simp only [finitePerturbation_apply]
  congr 1
  exact Finset.sum_congr rfl fun j _ => congrArg (fun w => a j • w) (hx j)

variable {n q s : ℕ}

/-- A global parameter family realizing the coordinate Taylor polynomials on a fixed block.
The source and target coordinate maps allow, in particular, the Euclidean norms of the
main theorem while the polynomial coordinates use ordinary finite real functions. -/
structure TaylorPerturbation (C : CompactChartCover ι E M) (i : ι)
    (X : E →L[ℝ] (Fin n → ℝ)) (Y : (Fin q → ℝ) →L[ℝ] F)
    (s : ℕ) (f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯) where
  family : Jets.OrdinaryJet n q s → C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯
  continuous_family : Continuous[inferInstance, strongTopology E M F] family
  zero_eq : family 0 = f
  eq_outside : ∀ u x, x ∉ C.outer i → family u x = f x
  agree_near : ∀ᶠ x in 𝓝ˢ (C.block i), ∀ u, family u x =
    f x + Y (taylorValue u (X (C.chart i x)))

/-- Every block admits a strongly continuous, compactly supported realization of the
whole space of vector-valued Taylor polynomials through the given order. -/
theorem CompactChartCover.nonempty_taylorPerturbation [FiniteDimensional ℝ E] [T2Space M]
    [SecondCountableTopology M] [IsManifold 𝓘(ℝ,E) ∞ M]
    (C : CompactChartCover ι E M) (i : ι) (X : E →L[ℝ] (Fin n → ℝ))
    (Y : (Fin q → ℝ) →L[ℝ] F) (s : ℕ) (f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯) :
    Nonempty (TaylorPerturbation C i X Y s f) := by
  let v (j : Fin q × Jets.JetIndex n s) (y : E) := Y (taylorDirection j (X y))
  have hv (j) : ContDiffOn ℝ ∞ (v j) (C.chart i).target :=
    (Y.contDiff.comp ((contDiff_taylorDirection j).comp X.contDiff)).contDiffOn
  obtain ⟨h, hout, hcontinuous, hnear⟩ := C.exists_finitePerturbation i f v hv
  let coeff (u : Jets.OrdinaryJet n q s) (j : Fin q × Jets.JetIndex n s) := u j.1 j.2
  have hc : Continuous coeff := continuous_pi fun j =>
    (continuous_apply j.2).comp (continuous_apply j.1)
  refine ⟨⟨fun u => finitePerturbation f h (coeff u), ?_, finitePerturbation_zero f h, ?_, ?_⟩⟩
  · let := strongTopology E M F
    exact hcontinuous.comp hc
  · intro u x hx
    have hz (j) : h j x = 0 := notMem_support.mp (fun H => hx (hout j H))
    simp [hz]
  · filter_upwards [hnear] with x hx
    intro u
    rw [hx (coeff u), ← sum_taylorDirection u, map_sum]
    congr 1
    exact Finset.sum_congr rfl fun j _ => (Y.map_smul (coeff u j) _).symm

/-- On the whole compact block the family has the actual chart derivatives of the
unmodified map plus the specified polynomial perturbation, at every order. -/
theorem TaylorPerturbation.iteratedFDeriv_eq {C : CompactChartCover ι E M} {i : ι}
    {X : E →L[ℝ] (Fin n → ℝ)} {Y : (Fin q → ℝ) →L[ℝ] F}
    {f : C^∞⟮𝓘(ℝ,E),M; 𝓘(ℝ,F),F⟯} (P : TaylorPerturbation C i X Y s f)
    (u : Jets.OrdinaryJet n q s) {x : M} (hx : x ∈ C.block i) (k : ℕ) :
    iteratedFDeriv ℝ k ((P.family u : M → F) ∘ (C.chart i).symm) (C.chart i x) =
      iteratedFDeriv ℝ k (fun y => f ((C.chart i).symm y) + Y (taylorValue u (X y)))
        (C.chart i x) := by
  apply C.iteratedFDeriv_extension _ hx
  filter_upwards [P.agree_near, (C.chart i).open_source.mem_nhdsSet.mpr
    (C.block_subset_source i)] with y hy hsource
  simpa only [Function.comp_apply, (C.chart i).left_inv hsource] using hy u

/-- Specialization to the Euclidean spaces and their standard coordinate functions in
the statement of generic rigidity. -/
theorem CompactChartCover.nonempty_euclideanTaylorPerturbation
    {V : Type*} [TopologicalSpace V] [ChartedSpace (EuclideanSpace ℝ (Fin n)) V]
    [T2Space V] [SecondCountableTopology V] [IsManifold 𝓘(ℝ,EuclideanSpace ℝ (Fin n)) ∞ V]
    (C : CompactChartCover ι (EuclideanSpace ℝ (Fin n)) V) (i : ι) (r : ℕ)
    (f : C^∞⟮𝓘(ℝ,EuclideanSpace ℝ (Fin n)),V; 𝓘(ℝ,EuclideanSpace ℝ (Fin q)),EuclideanSpace ℝ (Fin q)⟯) :
    Nonempty (TaylorPerturbation C i
      (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin n => ℝ)).toContinuousLinearMap
      (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin q => ℝ)).symm.toContinuousLinearMap r f) :=
  C.nonempty_taylorPerturbation i _ _ r f

end GenericRigidity.Whitney
