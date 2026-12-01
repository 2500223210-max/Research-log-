module

public import GenericRigidity.Jets.Basic

/-! # Strict incidence-dimension inequality for ordinary jet parameters -/

@[expose] public section

namespace GenericRigidity.Exceptional

open GenericRigidity.Jets

/-- The value and the n first partials occupy different ordinary jet coordinates. -/
noncomputable def valueFirstJetEmbedding (n s : ℕ) : Option (Fin n) ↪ JetIndex n (s+1) where
  toFun
    | none => ⟨0, by simp [order]⟩
    | some i => ⟨Finsupp.single i 1, by simp [order]⟩
  inj' := by
    rintro ( _ | i ) ( _ | j ) h
    · rfl
    · have h' := congrArg (fun x : JetIndex n (s+1) => x.val j) h
      simp at h'
    · have h' := congrArg (fun x : JetIndex n (s+1) => x.val i) h
      simp at h'
    · by_contra hne
      have hij : i ≠ j := fun he => hne (congrArg some he)
      have h' := congrArg (fun x : JetIndex n (s+1) => x.val j) h
      simp [hij] at h'

/-- One positive target component supplies the value slot and all n directional slots. -/
theorem nextJet_card_ge_succ (n s : ℕ) {q : ℕ} (hq : 0 < q) :
    n + 1 ≤ Fintype.card (Fin q × JetIndex n (s+1)) := by
  let e : Option (Fin n) ↪ Fin q × JetIndex n (s+1) :=
    ⟨fun j => (⟨0, hq⟩, valueFirstJetEmbedding n s j),
      fun _ _ h => (valueFirstJetEmbedding n s).injective (congrArg Prod.snd h)⟩
  simpa only [Fintype.card_option, Fintype.card_fin] using Fintype.card_le_of_embedding e

/-- Adding n source parameters to the closed-fiber bound leaves a strict deficit. -/
theorem nextJet_incidence_lt_card (n s : ℕ) {q : ℕ} (hq : 0 < q) :
    n + (Fintype.card (Fin q × JetIndex n (s+1)) - (n+1)) <
      Fintype.card (Fin q × JetIndex n (s+1)) := by
  have := nextJet_card_ge_succ n s hq
  omega

/-- Numerical form in the same binomial notation as the closed critical-fiber theorem. -/
theorem nextJet_incidence_lt_ambient (n s : ℕ) {q : ℕ} (hq : 0 < q) :
    n + (q * (n + (s+1)).choose n - (n+1)) < q * (n + (s+1)).choose n := by
  simpa only [Fintype.card_prod, Fintype.card_fin, card_jetIndex] using
    nextJet_incidence_lt_card n s hq

end GenericRigidity.Exceptional
