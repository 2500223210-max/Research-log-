module

public import GenericRigidity.Global.EuclideanScalarRigidity
public import GenericRigidity.Jets.ScalarCriticalJet
public import GenericRigidity.Jets.Taylor
public import GenericRigidity.Pullback.Coordinates

/-! Scalar rigidity from avoidance of the genuine first/second ordinary jet defect. -/

@[expose] public noncomputable section

open Set
open scoped Manifold ContDiff

namespace GenericRigidity

open Jets Jets.ScalarCriticalJet

local notation "V" n:max => EuclideanSpace ℝ (Fin n)
local notation "C" n:max => (Fin n → ℝ)

theorem isClosed_scalarCriticalJet (n s : ℕ) :
    IsClosed (critical n s : Set (OrdinaryJet n 1 s)) :=
  isClosed_eq (restriction n s).toContinuousLinearMap.continuous continuous_const

def chartScalarJet {n : ℕ} {M : Type*} [TopologicalSpace M] (f : M → V 1)
    (e : OpenPartialHomeomorph M (V n)) (x : M) : OrdinaryJet n 1 2 :=
  jetAt 2 (fun y a => f (ordinaryChartParam e y) a) (WithLp.ofLp (e x))

private theorem column_coordinates {n : ℕ} (h : V n → V 1) (y : C n) (w : List (Fin n))
    (hw : w.length = 1 ∨ w.length = 2) :
    ∃ d : V n ⊕ V n × V n, coordinatePartials (fun z => h (WithLp.toLp 2 z) 0) w y =
      (directionalColumn d h (WithLp.toLp 2 y)) 0 := by
  let A := (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin n => ℝ)).symm
  let B := PiLp.equivOfUnique 2 ℝ (fun _ : Fin 1 => ℝ)
  have hfirst (g : V n → V 1) (v : C n) (z : C n) :
      fderiv ℝ (fun t => g (WithLp.toLp 2 t) 0) z v =
        (fderiv ℝ g (WithLp.toLp 2 z) (A v)) 0 := by
    change fderiv ℝ (B ∘ (g ∘ A)) z v = _
    rw [B.comp_fderiv, A.comp_right_fderiv]
    rfl
  rcases w with _ | ⟨i,w⟩
  · simp at hw
  rcases w with _ | ⟨j,w⟩
  · exact ⟨.inl (A (Pi.single i 1)),hfirst h _ _⟩
  rcases w with _ | ⟨k,w⟩
  · refine ⟨.inr (A (Pi.single i 1), A (Pi.single j 1)),?_⟩
    change fderiv ℝ (fun z => fderiv ℝ _ z (Pi.single i 1)) y (Pi.single j 1) = _
    simp_rw [hfirst]
    exact hfirst (fun t => fderiv ℝ h t (A (Pi.single i 1))) _ _
  · simp at hw

theorem span_directionalColumn_of_chartScalarJet {n : ℕ} {M : Type*} [TopologicalSpace M]
    (f : M → V 1) (e : OpenPartialHomeomorph M (V n)) (x : M)
    (h : chartScalarJet f e x ∉ critical n 2) :
    Submodule.span ℝ (range (fun d : V n ⊕ V n × V n =>
      directionalColumn d (f ∘ e.symm) (e x))) = ⊤ := by
  let B := PiLp.equivOfUnique 2 ℝ (fun _ : Fin 1 => ℝ)
  apply (Submodule.map_eq_top_iff (e := B.toLinearEquiv)).mp
  rw [Submodule.map_span]
  have hs := not_imp_not.mpr (span_ne_top_iff_mem_critical (chartScalarJet f e x)).mp h
  apply top_unique
  rw [← not_not.mp hs]
  apply Submodule.span_mono
  rintro _ ⟨j,rfl⟩
  have hw : j.val.val.toMultiset.toList.length = 1 ∨ j.val.val.toMultiset.toList.length = 2 := by
    rw [Multiset.length_toList, Finsupp.card_toMultiset]
    exact j.property
  obtain ⟨d,hd⟩ := column_coordinates (f ∘ e.symm) (WithLp.ofLp (e x)) j.val.val.toMultiset.toList hw
  exact ⟨_,⟨d,rfl⟩,hd.symm⟩

theorem euclideanScalar_motion_of_chartJet_avoidance {n : ℕ} {M : Type*}
    [TopologicalSpace M] [ChartedSpace (V n) M] [IsManifold 𝓘(ℝ,V n) ∞ M] [PreconnectedSpace M]
    (f g : C^∞⟮𝓘(ℝ,V n), M; 𝓘(ℝ,V 1), V 1⟯) (hgf : pullbackMetric g = pullbackMetric f)
    (h : ∀ x : M, chartScalarJet f (chartAt (V n) x) x ∉ critical n 2) :
    ∃ (Q : V 1 ≃ₗᵢ[ℝ] V 1) (b : V 1), ∀ x, g x = Q (f x) + b :=
  euclideanScalar_motion_of_spanning_derivatives f g hgf.symm
    (fun x => span_directionalColumn_of_chartScalarJet f _ x (h x))

end GenericRigidity
