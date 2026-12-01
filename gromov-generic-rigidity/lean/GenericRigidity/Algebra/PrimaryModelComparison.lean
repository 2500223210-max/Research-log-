module

public import GenericRigidity.Algebra.PrimaryEliminatedKernel
public import GenericRigidity.GraphKernel

/-! Compare the evaluated polynomial prolongation with the existing finite graph kernel. -/
@[expose] public noncomputable section
namespace GenericRigidity.Algebra.PrimaryModelComparison

open Jets Jets.Ordinary ModelElimination ModelSpecialization PrimaryRowEquiv PrimaryScalarGerm
open PrimaryModelKernel ModelCoefficientEquiv PrimaryEliminatedKernel
open scoped ContDiff Matrix

variable {k : ℕ}

def packScalar (b : Jets.JetIndex (k+2) (2+(k+2)) → ℝ) : Jets.OrdinaryJet (k+2) 1 (k+4) :=
  fun _ α => b ⟨α.val, by have := α.property; omega⟩

private abbrev F (k : ℕ) (z : GraphDomain k) (a : Fin (CanonicalModel.dimension k)) : ℝ :=
  CanonicalModel.canonicalGraph k z a

private theorem hF (k : ℕ) : ContDiff ℝ ∞ (F k) :=
  contDiff_pi.mpr fun a => (PiLp.proj (𝕜 := ℝ) 2 (fun _ : Fin (CanonicalModel.dimension k) => ℝ) a).contDiff.comp
    (CanonicalModel.canonicalGraph k).contMDiff.contDiff

theorem selectedDet_ne_zero {x : GraphDomain k} (hx : x ∈ torus k) :
    Local.selectedDet (selector k) (fun z a => CanonicalModel.canonicalGraph k z a) x ≠ 0 := by
  let J := Local.derivativeMatrix (by decide : 2 ≤ 2) (mapJet 2 x)
  let c := CanonicalModel.componentEquiv k
  let P := J.submatrix (selector k) id
  have hp (w : Fin (CanonicalModel.dimension k) → ℝ) (a : GraphGeometry.Component k) :
      (P *ᵥ w) (c a) = selected (x ∘ graphCoordinates k) (w ∘ c) a := by
    change (J *ᵥ w) (orderedEquiv k (.inl (c.symm (c a)))) = _
    rw [c.symm_apply_apply]
    exact ((c.sum_comp (fun b => J (orderedEquiv k (.inl a)) b * w b)).symm).trans
      (congrFun (orderedMatrix_mulVec (by decide : 2 ≤ 2) x (w ∘ c)) (.inl a))
  change P.det ≠ 0
  apply IsUnit.ne_zero
  apply (Matrix.isUnit_iff_isUnit_det P).mp
  apply Matrix.mulVec_injective_iff_isUnit.mp
  intro w w' he
  have hs : selected (x ∘ graphCoordinates k) (w ∘ c) = selected (x ∘ graphCoordinates k) (w' ∘ c) := by
    funext a
    rw [← hp, ← hp, he]
  funext a
  simpa [Function.comp] using congrFun (selected_injective _ hx hs) (c.symm a)

private theorem coordinate_vanishing {d : ℕ} {θ : GraphDomain k → R k}
    (hθ : ContDiffOn ℝ ∞ θ (torus k)) :
    (∀ r, Jets.VanishesToOrder d (fun z => θ z r) (fun _ => 1)) ↔
      VanishesThrough d (fun _ => 1) θ := by
  rw [vanishesThrough_iff_multiIndex_on (isOpen_torus k) (one_mem_torus k) hθ]
  let e := primaryIndexEquiv (k+2) d
  have he (r) (α : Jets.Ordinary.MultiIndex (k+2) d) :
      Jets.smoothCoordinate (fun z => θ z r) (fun _ => 1) (e.symm α).val =
        partialWord (directions α) (fun z => θ z r) (fun _ => 1) :=
    congrFun (congrFun (scalarJet_transport_on d (isOpen_torus k) (one_mem_torus k)
      (fun z => θ z r) ((contDiffOn_pi.mp hθ) r)) 0) α
  constructor
  · intro h r α
    exact (he r α).symm.trans (h r _ (e.symm α).property)
  · intro h r α hα
    let β : Jets.JetIndex (k+2) d := ⟨α,hα⟩
    have hh := (he r (e β)).trans (h r (e β))
    simpa only [e.symm_apply_apply] using hh

theorem matrix_kernel_iff (k : ℕ) (b : Jets.JetIndex (k+2) (2+(k+2)) → ℝ) :
    Local.evaluatedProlongation (selector k) (k+2) (mapJet (2+(k+2)) (fun _ => 1)) *ᵥ b = 0 ↔
      packScalar b ∈ Kernel k := by
  let c : GraphDomain k := fun _ => 1
  obtain ⟨u,hu,hb⟩ := Graph.scalarJet_at_center c b
  have he : (fun β : Jets.JetIndex (k+2) (2+(k+2)) => smoothCoordinate u c β.val) = b := funext hb
  have hpack : scalarJet (k+4) c u = packScalar b := by
    funext a α
    exact hb ⟨α.val,by have := α.property; omega⟩
  let θ := originalResidual (by decide : 2 ≤ 2) u
  have ht : ContDiffOn ℝ ∞ θ (torus k) := by
    apply ((contDiffOn_undoWeight k).clm_apply (contDiff_rawSmooth u hu).contDiffOn).congr
    intro x hx
    rw [← raw_smoothData u hu x, ← eliminated_eq_undoWeight _ hx]
    exact originalResidual_eqOn _ isOpen_univ u hu.contDiffOn ⟨Set.mem_univ _, hx⟩
  have hrows : (∀ r, Jets.VanishesToOrder (k+2)
      (Local.eliminatedOnMaps (selector k) (F k) u r) c) ↔
      ∀ i, Jets.VanishesToOrder (k+2) (fun z => θ z i) c :=
    (restEquiv k).surjective.forall
  have hmatrix := Local.evaluatedProlongation_kernel_iff_on (selector k) (k+2)
    (isOpen_torus k) (one_mem_torus k) (hF k).contDiffOn hu.contDiffOn (fun _ h => selectedDet_ne_zero h)
  rw [← hpack]
  exact (he ▸ hmatrix).trans (hrows.trans ((coordinate_vanishing ht).trans
    (vanishes_iff_mem_kernel_on (by decide : 2 ≤ 2) isOpen_univ (Set.mem_univ c) u hu.contDiffOn)))

theorem matrix_kernel_iff_unique (k : ℕ) (b : Jets.JetIndex (k+2) (2+(k+2)) → ℝ) :
    Local.evaluatedProlongation (selector k) (k+2) (mapJet (2+(k+2)) (fun _ => 1)) *ᵥ b = 0 ↔
      ∃! a : Coefficients k, synthesis k a = packScalar b := by
  rw [matrix_kernel_iff]
  constructor
  · intro h
    exact existsUnique_coefficients k ⟨_,h⟩
  · rintro ⟨a,ha,_⟩
    rw [← range_synthesis]
    exact ⟨a,ha⟩

end GenericRigidity.Algebra.PrimaryModelComparison
