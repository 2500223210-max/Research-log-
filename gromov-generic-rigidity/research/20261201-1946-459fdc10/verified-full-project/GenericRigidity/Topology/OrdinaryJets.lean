module

public import GenericRigidity.Topology.JetConditions
public import GenericRigidity.Jets.Basic

/-!
# Finite coordinate readouts of the Whitney derivative tuple

Evaluation on specified tangent directions and projection to a target coordinate
are continuous linear operations on the ambient derivative tuple. In particular
closed exceptional sets in ordinary multi-index coordinate arrays give open
avoidance conditions. The algebraic indices here are those of Jets.Basic.
-/

@[expose] public section

open Set
open scoped Manifold ContDiff Topology

namespace GenericRigidity.Whitney

variable {E M F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace M] [ChartedSpace E M] [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Evaluate each specified derivative on a tuple of source directions, then
apply the chosen target linear functional. -/
def derivativeReadout {α : Type*} {r : ℕ} (k : α → Fin (r+1))
    (v : ∀ a, Fin (k a).val → E) (L : α → F →L[ℝ] ℝ)
    (D : DerivativeTuple E F r) : α → ℝ :=
  fun a => L a (D (k a) (v a))

theorem continuous_derivativeReadout {α : Type*} {r : ℕ} (k : α → Fin (r+1))
    (v : ∀ a, Fin (k a).val → E) (L : α → F →L[ℝ] ℝ) :
    Continuous (derivativeReadout k v L) := by
  apply continuous_pi
  intro a
  exact (L a).continuous.comp
    ((ContinuousMultilinearMap.apply ℝ (fun _ : Fin (k a).val => E) F (v a)).continuous.comp
      (continuous_apply (k a)))

/-- Evaluate each multi-index at its total derivative order and project to each
of the target coordinates. Choosing standard coordinate directions repeated
according to the multi-index gives the usual coordinate readout. -/
def ordinaryJetReadout {n q r : ℕ}
    (v : ∀ α : Jets.JetIndex n r, Fin (Jets.order α.val) → E)
    (L : Fin q → F →L[ℝ] ℝ) (D : DerivativeTuple E F r) : Jets.OrdinaryJet n q r :=
  fun a α => L a (D ⟨Jets.order α.val, Nat.lt_succ_of_le α.prop⟩ (v α))

theorem continuous_ordinaryJetReadout {n q r : ℕ}
    (v : ∀ α : Jets.JetIndex n r, Fin (Jets.order α.val) → E)
    (L : Fin q → F →L[ℝ] ℝ) : Continuous (ordinaryJetReadout v L) := by
  apply continuous_pi
  intro a
  exact continuous_derivativeReadout
    (fun α : Jets.JetIndex n r => ⟨Jets.order α.val, Nat.lt_succ_of_le α.prop⟩)
    v (fun _ => L a)

/-- Closed conditions on ordinary-coordinate readouts can be simultaneously
avoided on a locally finite family of compact chart sets. This statement proves
openness of avoidance; density requires separate geometric arguments. -/
theorem isOpen_avoid_closed_ordinaryJetReadout {ι : Type*} {n q r : ℕ}
    (e : ι → OpenPartialHomeomorph M E) (he : ∀ i, e i ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M)
    (K : ι → Set M) (hK : ∀ i, IsCompact (K i)) (hdom : ∀ i, K i ⊆ (e i).source)
    (hlf : LocallyFinite K) (v : ∀ α : Jets.JetIndex n r, Fin (Jets.order α.val) → E)
    (L : Fin q → F →L[ℝ] ℝ) (Z : ι → Set (Jets.OrdinaryJet n q r)) (hZ : ∀ i, IsClosed (Z i)) :
    (strongTopology E M F).IsOpen
      {f | ∀ i, ∀ x ∈ K i, ordinaryJetReadout v L (derivativesInChart (e i) r f x).2 ∉ Z i} :=
  isOpen_avoid_closed_of_continuous r e he K hK hdom hlf
    (fun _ p => ordinaryJetReadout v L p.2)
    (fun _ => (continuous_ordinaryJetReadout v L).comp continuous_snd) Z hZ

end GenericRigidity.Whitney
