module

public import GenericRigidity.Jets.PolynomialTrivialization
public import GenericRigidity.Topology.TaylorPerturbation
public import GenericRigidity.Topology.Neighborhoods
public import GenericRigidity.Exceptional.TotalDerivative

/-! Explicit compatibility of the moving-center inverse with compactly supported
Taylor perturbations in arbitrary real linear chart coordinates. -/

@[expose] public noncomputable section
namespace GenericRigidity.Jets.Ordinary

open Set Filter
open scoped Manifold ContDiff Topology

variable {n q s : ℕ}
local notation "D" => (Fin n → ℝ)
local notation "V" => (Fin q → ℝ)
local notation "U" => GenericRigidity.Jets.OrdinaryJet n q s

theorem parameterPolynomial_eq_taylorValue (u : U) (x : D) :
    parameterPolynomial u x = Whitney.taylorValue u x := rfl

theorem parameterJetEquiv_eq_translateJet (c : D) (u : U) :
    parameterJetEquiv n q s c u = Whitney.translateJet c u := by
  rw [parameterJetEquiv_apply]
  exact Whitney.jetAt_taylorValue_eq_translateJet c u

theorem solveParameter_eq_translateJet (f : D → V) (J : U) (c : D) :
    solveParameter s f (J,c) = Whitney.translateJet (-c) (J - jetAt s f c) :=
  parameterJetEquiv_eq_translateJet (-c) _

variable {E M F ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Ordinary real coordinate functions of the map in the selected chart. -/
def blockChartMap (X : E ≃L[ℝ] D) (Y : V ≃L[ℝ] F) (e : OpenPartialHomeomorph M E)
    (f : M → F) (y : D) : V := Y.symm (f (e.symm (X.symm y)))

variable {C : Whitney.CompactChartCover ι E M} {i : ι} {X : E ≃L[ℝ] (Fin n → ℝ)} {Y : (Fin q → ℝ) ≃L[ℝ] F}
  {f : C^∞⟮𝓘(ℝ,E), M; 𝓘(ℝ,F), F⟯}

theorem blockChartMap_perturbation_germ
    (P : Whitney.TaylorPerturbation C i X.toContinuousLinearMap Y.toContinuousLinearMap s f)
    (u : U) {x : M} (hx : x ∈ C.block i) :
    blockChartMap X Y (C.chart i) (P.family u) =ᶠ[𝓝 (X (C.chart i x))]
      blockChartMap X Y (C.chart i) f + parameterPolynomial u := by
  let e := C.chart i
  have hs : x ∈ e.source := C.block_subset_source i hx
  have ht : e x ∈ e.target := e.map_source hs
  have hX : Tendsto X.symm (𝓝 (X (e x))) (𝓝 (e x)) := by
    simpa using (X.symm.continuous.continuousAt (x := X (e x))).tendsto
  have hsymm : Tendsto e.symm (𝓝 (e x)) (𝓝 x) := by
    simpa only [e.left_inv hs] using (e.symm.continuousAt ht).tendsto
  have hnear : ∀ᶠ y in 𝓝 (X (e x)), P.family u (e.symm (X.symm y)) =
      f (e.symm (X.symm y)) + Y (Whitney.taylorValue u (X (e (e.symm (X.symm y))))) := by
    have hm : Tendsto (fun y => e.symm (X.symm y)) (𝓝 (X (e x))) (𝓝 x) := hsymm.comp hX
    exact hm.eventually ((P.agree_near.filter_mono (nhds_le_nhdsSet hx)).mono fun _ h => h u)
  filter_upwards [hnear, hX (e.open_target.mem_nhds ht)] with y hy hyt
  change Y.symm (P.family u (e.symm (X.symm y))) = Y.symm (f (e.symm (X.symm y))) + _
  have he := hy
  change P.family u (e.symm (X.symm y)) =
    f (e.symm (X.symm y)) + Y (Whitney.taylorValue u (X (e (e.symm (X.symm y))))) at he
  rw [he, e.right_inv hyt, X.apply_symm_apply, map_add, Y.symm_apply_apply]
  rfl

/-- On the compact block the actual primary jet of the cutoff perturbation is
the background jet plus the translated parameter at the moving chart center. -/
theorem jetAt_blockChartMap_perturbation
    (P : Whitney.TaylorPerturbation C i X.toContinuousLinearMap Y.toContinuousLinearMap s f)
    (u : U) {x : M} (hx : x ∈ C.block i) :
    jetAt s (blockChartMap X Y (C.chart i) (P.family u)) (X (C.chart i x)) =
      jetAt s (blockChartMap X Y (C.chart i) f) (X (C.chart i x)) +
        Whitney.translateJet (X (C.chart i x)) u := by
  let e := C.chart i
  let W := X.symm ⁻¹' e.target
  have hW : IsOpen W := e.open_target.preimage X.symm.continuous
  have hc : X (e x) ∈ W := by
    change X.symm (X (e x)) ∈ e.target
    simpa using e.map_source (C.block_subset_source i hx)
  have hf : ContDiffOn ℝ ∞ (blockChartMap X Y e f) W := by
    exact Y.symm.contDiff.comp_contDiffOn
      ((Whitney.contDiffOn_inChart f e (C.compatible i)).comp X.symm.contDiff.contDiffOn
        (fun _ h => h))
  rw [(GenericRigidity.Exceptional.jetAt_eventuallyEq (blockChartMap_perturbation_germ P u hx) s).eq_of_nhds,
    jetAt_add_parameterPolynomial_on s hW hc hf, parameterJetEquiv_eq_translateJet]

end GenericRigidity.Jets.Ordinary
