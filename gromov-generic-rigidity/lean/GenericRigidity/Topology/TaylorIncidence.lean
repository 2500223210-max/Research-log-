module

public import GenericRigidity.Topology.TaylorTranslation
public import GenericRigidity.Topology.ParametricAvoidance

/-! # Avoidance of parametrized exceptional jet fibers by Taylor perturbations -/

@[expose] public section

open Set
open scoped ContDiff

namespace GenericRigidity.Whitney

/-- Whenever a bad jet fiber is covered by countably many differentiable images of
codimension greater than the source dimension, a dense set of Taylor parameters
avoids it at every point of a prescribed coordinate set. The base jet is allowed to
vary differentiably with the source point. -/
theorem dense_taylorParameters_avoiding {n q s : ℕ} {ι : Type*} [Countable ι]
    {D : ι → Type*} [∀ i, NormedAddCommGroup (D i)] [∀ i, NormedSpace ℝ (D i)]
    [∀ i, FiniteDimensional ℝ (D i)]
    (K : Set (Fin n → ℝ)) (base : (Fin n → ℝ) → Jets.OrdinaryJet n q s)
    (hbase : DifferentiableOn ℝ base K) (bad : Set (Jets.OrdinaryJet n q s))
    (U : ∀ i, Set (D i)) (φ : ∀ i, D i → Jets.OrdinaryJet n q s)
    (hφ : ∀ i, DifferentiableOn ℝ (φ i) (U i)) (hcover : bad ⊆ ⋃ i, φ i '' U i)
    (hcodim : ∀ i, n + Module.finrank ℝ (D i) < Module.finrank ℝ (Jets.OrdinaryJet n q s)) :
    Dense {a : Jets.OrdinaryJet n q s | ∀ x ∈ K, base x + translateJet x a ∉ bad} := by
  cases isEmpty_or_nonempty ι with
  | inl hempty =>
    let : IsEmpty ι := hempty
    have hbad : bad = ∅ := subset_empty_iff.mp (by simpa only [iUnion_of_empty] using hcover)
    simp [hbad]
  | inr hnonempty =>
    obtain ⟨i₀⟩ := hnonempty
    let d := Module.finrank ℝ (Jets.OrdinaryJet n q s) - 1
    let Φ (i : ι) (p : (Fin n → ℝ) × D i) := translateJet (-p.1) (φ i p.2 - base p.1)
    have hΦ (i : ι) : DifferentiableOn ℝ (Φ i) (K ×ˢ U i) := by
      have hb : DifferentiableOn ℝ (fun p : (Fin n → ℝ) × D i => base p.1) (K ×ˢ U i) :=
        hbase.comp differentiable_fst.differentiableOn fun _ hp => hp.1
      have hv : DifferentiableOn ℝ (fun p : (Fin n → ℝ) × D i => φ i p.2) (K ×ˢ U i) :=
        (hφ i).comp differentiable_snd.differentiableOn fun _ hp => hp.2
      let input (p : (Fin n → ℝ) × D i) := (-p.1, φ i p.2 - base p.1)
      have hi : DifferentiableOn ℝ input (K ×ˢ U i) :=
        differentiable_fst.neg.differentiableOn.prodMk (hv.sub hb)
      change DifferentiableOn ℝ ((fun p : (Fin n → ℝ) × Jets.OrdinaryJet n q s =>
        translateJet p.1 p.2) ∘ input) (K ×ˢ U i)
      exact ((contDiff_translateJet n q s).differentiable (by simp)).comp_differentiableOn hi
    have hdim (i : ι) : Module.finrank ℝ ((Fin n → ℝ) × D i) ≤ d := by
      simpa only [Module.finrank_prod, Module.finrank_pi, Fintype.card_fin, Nat.pred_eq_sub_one, d]
        using Nat.le_pred_of_lt (hcodim i)
    have hd : d < Module.finrank ℝ (Jets.OrdinaryJet n q s) :=
      Nat.sub_lt (lt_of_le_of_lt (Nat.zero_le _) (hcodim i₀)) (by decide)
    apply (dense_compl_iUnion_image_of_finrank_le (fun i => K ×ˢ U i) Φ d hΦ hdim hd).mono
    intro a ha x hx hbad
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover hbad)
    obtain ⟨t, ht, hit⟩ := hi
    apply ha
    apply mem_iUnion.mpr
    refine ⟨i, (x,t), ⟨hx,ht⟩, ?_⟩
    simp [Φ, hit]

end GenericRigidity.Whitney
