module

public import GenericRigidity.Exceptional.MatrixRankDimension
public import GenericRigidity.Jets.Basic
public import Mathlib.Data.Finsupp.Weight

/-! # The deficient first/second derivative matrix in the ordinary jet fiber -/

@[expose] public section

open Set GenericRigidity.Jets
open scoped Classical ContDiff ENNReal

namespace GenericRigidity.Exceptional

variable {n s r d : ℕ}

/-- The free block consists of all coefficients outside the selected derivative rows. -/
abbrev UnselectedJet (d : ℕ) (pick : Fin r ↪ JetIndex n s) :=
  Fin (d + 1) → {j : JetIndex n s // j ∉ range pick} → ℝ

/-- Assemble a jet from the off-row coefficients and an independently prescribed row matrix. -/
noncomputable def assembleSelectedJet (pick : Fin r ↪ JetIndex n s)
    (p : UnselectedJet d pick × (Fin r → Fin (d+1) → ℝ)) : OrdinaryJet n (d+1) s :=
  fun a j => if hj : j ∈ range pick then p.2 (Classical.choose hj) a else p.1 a ⟨j,hj⟩

theorem contDiff_assembleSelectedJet (pick : Fin r ↪ JetIndex n s) :
    ContDiff ℝ ∞ (assembleSelectedJet (d := d) pick) := by
  apply contDiff_pi.mpr
  intro a
  apply contDiff_pi.mpr
  intro j
  by_cases hj : j ∈ range pick <;> simp only [assembleSelectedJet, hj, ↓reduceDIte] <;> fun_prop

/-- Rank dimension estimate for arbitrary independent coordinate selections in the actual
jet. The codimension bound in the full jet space is r−d when d≤r. -/
theorem dimH_selectedJetRank_le (d : ℕ) (pick : Fin r ↪ JetIndex n s) :
    dimH {u : OrdinaryJet n (d+1) s | (Matrix.of (fun i a => u a (pick i))).rank < d+1} ≤
      ↑((d+1)*((n+s).choose n - r) + (r+1)*d : ℕ) := by
  let S := {p : UnselectedJet d pick × (Fin r → Fin (d+1) → ℝ) | (Matrix.of p.2).rank < d+1}
  have hsub : {u : OrdinaryJet n (d+1) s | (Matrix.of (fun i a => u a (pick i))).rank < d+1} ⊆
      assembleSelectedJet pick '' S := by
    intro u hu
    refine ⟨(fun a j => u a j.val, fun i a => u a (pick i)), hu, ?_⟩
    funext a j
    by_cases hj : j ∈ range pick
    · simp [assembleSelectedJet, hj, Classical.choose_spec hj]
    · simp [assembleSelectedJet, hj]
  have hcard : Fintype.card {j : JetIndex n s // j ∉ range pick} = (n+s).choose n - r := by
    rw [Fintype.card_subtype_compl, Fintype.card_range pick, card_jetIndex, Fintype.card_fin]
  have hdim : Module.finrank ℝ (UnselectedJet d pick) = (d+1)*((n+s).choose n-r) := by
    simp [UnselectedJet, Module.finrank_pi_fintype]
    simpa using hcard
  calc
    _ ≤ dimH (assembleSelectedJet pick '' S) := dimH_mono hsub
    _ ≤ dimH S := ((contDiff_assembleSelectedJet pick).differentiable (by simp)).differentiableOn.dimH_image_le
    _ ≤ _ := by simpa only [hdim] using dimH_free_rankDeficient_le (UnselectedJet d pick) r d

/-- The zero exponent, the only jet slot of order zero. -/
def secondJetZero (n : ℕ) : JetIndex n 2 := ⟨0, by simp [order]⟩

abbrev FirstSecondIndex (n : ℕ) := {j : JetIndex n 2 // j ≠ secondJetZero n}

/-- Number of first derivatives and distinct symmetric second derivatives, counting each
mixed derivative once. -/
theorem card_firstSecondIndex (n : ℕ) :
    Fintype.card (FirstSecondIndex n) = n + n*(n+1)/2 := by
  change Fintype.card {j : JetIndex n 2 // ¬ j = secondJetZero n} = _
  rw [Fintype.card_subtype_compl, Fintype.card_subtype_eq, card_jetIndex, Nat.choose_symm_add,
    Nat.choose_succ_succ (n+1) 1, Nat.choose_one_right, Nat.choose_two_right]
  simp [Nat.mul_comm]

/-- Include first and second indices into a fiber of any higher order. -/
def embedFirstSecondIndex (hs : 2 ≤ s) : FirstSecondIndex n ↪ JetIndex n s where
  toFun j := ⟨j.val.val, j.val.property.trans hs⟩
  inj' _ _ h := Subtype.ext (Subtype.ext (congrArg (fun j : JetIndex n s => j.val) h))

/-- Enumerate exactly the ordinary first/second multiindices with no repetitions. -/
noncomputable def firstSecondSelector (n : ℕ) {s : ℕ} (hs : 2 ≤ s) :
    Fin (n + n*(n+1)/2) ↪ JetIndex n s :=
  (Fintype.equivFinOfCardEq (card_firstSecondIndex n)).symm.toEmbedding.trans (embedFirstSecondIndex hs)

theorem mem_range_firstSecondSelector_iff (hs : 2 ≤ s) (j : JetIndex n s) :
    j ∈ range (firstSecondSelector n hs) ↔ order j.val = 1 ∨ order j.val = 2 := by
  let e := Fintype.equivFinOfCardEq (card_firstSecondIndex n)
  have hpos (a : FirstSecondIndex n) : order a.val.val ≠ 0 := by
    intro h
    apply a.property
    apply Subtype.ext
    exact (Finsupp.degree_eq_zero_iff a.val.val).mp h
  constructor
  · rintro ⟨i, rfl⟩
    change order (e.symm i).val.val = 1 ∨ order (e.symm i).val.val = 2
    have hn := hpos (e.symm i)
    have hb := (e.symm i).val.property
    omega
  · intro h
    let b : JetIndex n 2 := ⟨j.val, by omega⟩
    have hb : b ≠ secondJetZero n := by
      intro he
      have hz : j.val = 0 := congrArg Subtype.val he
      simp [hz, order] at h
    refine ⟨e ⟨b,hb⟩, ?_⟩
    change embedFirstSecondIndex hs (e.symm (e ⟨b,hb⟩)) = j
    rw [e.symm_apply_apply]
    rfl

/-- The actual first/second-coordinate rank-deficiency locus, in every order at least two. -/
theorem dimH_firstSecondJetRank_le (n d : ℕ) {s : ℕ} (hs : 2 ≤ s) :
    dimH {u : OrdinaryJet n (d+1) s |
      (Matrix.of (fun i a => u a (firstSecondSelector n hs i))).rank < d+1} ≤
      ↑((d+1)*((n+s).choose n - (n+n*(n+1)/2)) + (n+n*(n+1)/2+1)*d : ℕ) :=
  dimH_selectedJetRank_le d (firstSecondSelector n hs)

/-- Adding the codimension lower bound to the exceptional dimension stays within
the ambient jet dimension. This version has no truncated subtraction of jet dimensions. -/
theorem dimH_selectedJetRank_add_codim_le (d : ℕ) (hd : d ≤ r) (pick : Fin r ↪ JetIndex n s) :
    dimH {u : OrdinaryJet n (d+1) s | (Matrix.of (fun i a => u a (pick i))).rank < d+1} +
      ↑(r-d : ℕ) ≤ ↑((d+1)*(n+s).choose n : ℕ) := by
  have hr : r ≤ (n+s).choose n := by
    simpa [card_jetIndex] using Fintype.card_le_of_injective pick pick.injective
  have hN := congrArg ((d+1) * ·) (Nat.sub_add_cancel hr)
  have hD := Nat.sub_add_cancel hd
  have he : (d+1)*((n+s).choose n - r) + (r+1)*d + (r-d) = (d+1)*(n+s).choose n := by
    nlinarith
  calc
    _ ≤ (((d+1)*((n+s).choose n - r) + (r+1)*d : ℕ) : ℝ≥0∞) + ↑(r-d : ℕ) :=
      add_le_add (dimH_selectedJetRank_le d pick) le_rfl
    _ = _ := by exact_mod_cast he

/-- In the manuscript's maximal target q = p−1, the exceptional jet dimension
has a deficit of at least n+2. Write q = d+1 and p = n(n+1)/2. -/
theorem dimH_firstSecondJetRank_add_n_add_two_le (n d : ℕ) {s : ℕ} (hs : 2 ≤ s)
    (htarget : d+2 = n*(n+1)/2) :
    dimH {u : OrdinaryJet n (d+1) s |
      (Matrix.of (fun i a => u a (firstSecondSelector n hs i))).rank < d+1} +
      ↑(n+2 : ℕ) ≤ ↑((d+1)*(n+s).choose n : ℕ) := by
  have hd : d ≤ n + n*(n+1)/2 := by omega
  have h := dimH_selectedJetRank_add_codim_le d hd (firstSecondSelector n hs)
  rwa [show n + n*(n+1)/2 - d = n+2 by omega] at h

end GenericRigidity.Exceptional
