module

public import GenericRigidity.Pullback.Projection
public import GenericRigidity.Statement
public import GenericRigidity.Topology.Projection

public section

open Set
open scoped Manifold ContDiff Topology

namespace GenericRigidity

/-- Generic metric rigidity in an admissible ambient dimension descends to every
smaller positive dimension. The good set is the image under coordinate projection
of the good set in the larger target. Each lift supplies its own common padding. -/
theorem genericMetricRigidity_mono {n q N : ℕ} {M : Type*} [TopologicalSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    [IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M]
    [T2Space M] [SecondCountableTopology M] [PreconnectedSpace M]
    (hqN : q ≤ N) (hN : N < n * (n + 1) / 2) (h : GenericMetricRigidity n N M) :
    GenericMetricRigidity n q M := by
  obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le hqN
  let E := EuclideanSpace ℝ (Fin n)
  let F := EuclideanSpace ℝ (Fin q)
  let H := EuclideanSpace ℝ (Fin r)
  let K := EuclideanSpace ℝ (Fin (q + r))
  let _ := Whitney.strongTopology E M F
  let _ := Whitney.strongTopology E M K
  intro hn hq _
  obtain ⟨O, hO, hdense, hrigid⟩ := h hn (hq.trans hqN) hN
  let e := euclideanFinAddIsometry q r
  let L : K →L[ℝ] F := (WithLp.fstL 2 ℝ F H).comp e.toLinearIsometry.toContinuousLinearMap
  let S : F →L[ℝ] K := e.symm.toLinearIsometry.toContinuousLinearMap.comp
    ((WithLp.prodContinuousLinearEquiv 2 ℝ F H).symm.toContinuousLinearMap.comp
      (ContinuousLinearMap.inl ℝ F H))
  have hS : Function.RightInverse S L := by
    intro y
    change (e (e.symm (WithLp.toLp 2 (y, 0)))).fst = y
    rw [e.apply_symm_apply]
    rfl
  let P := Whitney.postcomposeLinear (E := E) (M := M) L
  have hP_open : IsOpenMap P := Whitney.isOpenMap_postcomposeLinear_strong S hS
  have hP_cont : Continuous P := Whitney.continuous_postcomposeLinear_strong L
  have hP_surj : Function.Surjective P := Whitney.surjective_postcomposeLinear S hS
  refine ⟨P '' O, hP_open O hO, hP_surj.denseRange.dense_image hP_cont hdense, ?_⟩
  rintro _ ⟨u, hu, rfl⟩ g hg
  let snd : K →L[ℝ] H := (WithLp.sndL 2 ℝ F H).comp e.toLinearIsometry.toContinuousLinearMap
  let pad := Whitney.postcomposeLinear (E := E) (M := M) snd u
  exact exists_motion_of_rigid_lift e u (P u) pad (fun _ => rfl) (hrigid u hu) g hg

/-- It suffices to prove the theorem at the largest admissible target dimension. -/
theorem genericMetricRigidity_of_maximal {n : ℕ} {M : Type*} [TopologicalSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    [IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M]
    [T2Space M] [SecondCountableTopology M] [PreconnectedSpace M]
    (h : GenericMetricRigidity n (n * (n + 1) / 2 - 1) M) (q : ℕ) :
    GenericMetricRigidity n q M := by
  intro hn hq hq_lt
  exact genericMetricRigidity_mono (q := q) (by omega) (by omega) h hn hq hq_lt

end GenericRigidity
