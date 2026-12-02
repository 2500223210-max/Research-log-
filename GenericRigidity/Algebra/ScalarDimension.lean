module

public import GenericRigidity.Algebra.ScalarModel
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.LinearAlgebra.Dimension.StrongRankCondition

/-! Exact dimension of the polynomial graph solution space. -/

@[expose] public noncomputable section

namespace GenericRigidity.Algebra.ScalarModel

variable {k : ℕ}

/-- Exponents of A, B, and the horizontal degree of each of the seven graph families. -/
private def signature : Fin 7 → ℕ × ℕ × ℕ
  | 0 => (0, 0, 0)
  | 1 => (0, 1, 0)
  | 2 => (0, 0, 1)
  | 3 => (0, 1, 1)
  | 4 => (1, 0, 0)
  | 5 => (1, 0, 2)
  | 6 => (1, 1, 1)

private def pack (s : Finset (Fin k)) (a b : ℕ) : Exp k :=
  Finsupp.equivFunOnFinite.symm (fun v => match v with
    | .inl i => if i ∈ s then 1 else 0
    | .inr false => a
    | .inr true => b)

private theorem pack_x (s : Finset (Fin k)) (a b : ℕ) (i : Fin k) :
    pack s a b (x i) = if i ∈ s then 1 else 0 := by rfl

private theorem pack_A (s : Finset (Fin k)) (a b : ℕ) : pack s a b A = a := by rfl
private theorem pack_B (s : Finset (Fin k)) (a b : ℕ) : pack s a b B = b := by rfl

private theorem degree_pack (s : Finset (Fin k)) (a b : ℕ) :
    degreeX (pack s a b) = s.card := by
  classical
  simp [degreeX, pack_x]

private abbrev Family (k : ℕ) := (t : Fin 7) × {s : Finset (Fin k) // s.card = (signature t).2.2}

private def toExponent (c : Family k) : graphExponents (k := k) := by
  let z := signature c.1
  refine ⟨pack c.2.val z.1 z.2.1, ?_, ?_⟩
  · intro v
    rcases v with i | b
    · change (if i ∈ c.2.val then 1 else 0) ≤ 1
      split <;> decide
    · cases b
      · change (signature c.1).1 ≤ 1
        exact (show ∀ t : Fin 7, (signature t).1 ≤ 1 by decide) c.1
      · change (signature c.1).2.1 ≤ 1
        exact (show ∀ t : Fin 7, (signature t).2.1 ≤ 1 by decide) c.1
  · simp only [graphIndex, pack_A, pack_B, degree_pack, c.2.property]
    rcases c with ⟨t,s⟩
    fin_cases t <;> simp [z, signature]

private def profile (m : Exp k) : ℕ × ℕ × ℕ := (m A, m B, degreeX m)

private theorem profile_toExponent (c : Family k) :
    profile (toExponent c).val = signature c.1 := by
  change (pack _ _ _ A, pack _ _ _ B, degreeX (pack _ _ _)) = _
  rw [pack_A, pack_B, degree_pack, c.2.property]

private theorem toExponent_injective : Function.Injective (toExponent (k := k)) := by
  rintro ⟨t,s⟩ ⟨u,r⟩ he
  have hp := congrArg (fun m => profile m.val) he
  simp only [profile_toExponent] at hp
  have hinj : Function.Injective signature := by decide
  obtain rfl := hinj hp
  congr 1
  apply Subtype.ext
  ext i
  have hi := congrArg (fun m : graphExponents (k := k) => m.val (x i)) he
  change (if i ∈ s.val then 1 else 0 : ℕ) = (if i ∈ r.val then 1 else 0) at hi
  split_ifs at hi <;> simp_all

private theorem toExponent_surjective : Function.Surjective (toExponent (k := k)) := by
  rintro ⟨m, hm, hg⟩
  let s := Finset.univ.filter fun i : Fin k => m (x i) = 1
  have hrep : pack s (m A) (m B) = m := by
    ext v
    rcases v with i | b
    · change (if i ∈ s then 1 else 0) = m (x i)
      have hi := hm (x i)
      simp only [s, Finset.mem_filter, Finset.mem_univ, true_and]
      split <;> omega
    · cases b <;> rfl
  have hd : s.card = degreeX m := by rw [← degree_pack s (m A) (m B), hrep]
  have ht : ∃ t : Fin 7, signature t = profile m := by
    rcases hg with ⟨ha,hd' | hd'⟩ | ⟨ha,hb,hd' | hd'⟩ | ⟨ha,hb,hd'⟩
    · have hb := hm B
      rcases (show m B = 0 ∨ m B = 1 by omega) with hb | hb
      · exact ⟨0, by simp [signature, profile, ha, hb, hd']⟩
      · exact ⟨1, by simp [signature, profile, ha, hb, hd']⟩
    · have hb := hm B
      rcases (show m B = 0 ∨ m B = 1 by omega) with hb | hb
      · exact ⟨2, by simp [signature, profile, ha, hb, hd']⟩
      · exact ⟨3, by simp [signature, profile, ha, hb, hd']⟩
    · exact ⟨4, by simp [signature, profile, ha, hb, hd']⟩
    · exact ⟨5, by simp [signature, profile, ha, hb, hd']⟩
    · exact ⟨6, by simp [signature, profile, ha, hb, hd']⟩
  obtain ⟨t, ht⟩ := ht
  refine ⟨⟨t, s, ?_⟩, ?_⟩
  · simpa [ht, profile] using hd
  · apply Subtype.ext
    change pack s (signature t).1 (signature t).2.1 = m
    rwa [ht]

/-- The admissible squarefree exponent indices consist of three constants in x,
three singleton families, and one unordered-pair family. -/
theorem card_graphExponents (k : ℕ) :
    Nat.card (graphExponents (k := k)) = 3 + 3*k + k.choose 2 := by
  classical
  let e := Equiv.ofBijective (toExponent (k := k)) ⟨toExponent_injective, toExponent_surjective⟩
  rw [← Nat.card_congr e, Nat.card_eq_fintype_card, Fintype.card_sigma]
  simp only [Fintype.card_finset_len, Fintype.card_fin, Fin.sum_univ_succ,
    Finset.univ_eq_empty, Finset.sum_empty]
  simp [signature]
  omega

theorem finrank_solutionSpace (k : ℕ) :
    Module.finrank ℝ (solutionSpace k) = 3 + 3*k + k.choose 2 := by
  rw [← card_graphExponents]
  exact Module.finrank_eq_nat_card_basis (MvPolynomial.basisRestrictSupport ℝ graphExponents)

/-- For n=k+2 and target N=n(n+1)/2−1, the exact dimension is N+1. -/
theorem finrank_solutionSpace_eq_target_succ (k : ℕ) :
    Module.finrank ℝ (solutionSpace k) = (k+2)*(k+3)/2 := by
  rw [finrank_solutionSpace]
  have he : (k+3).choose 2 = k.choose 2 + 3*k + 3 := by
    simp [Nat.choose_succ_succ]
    omega
  calc
    _ = (k+3).choose 2 := by omega
    _ = _ := by rw [Nat.choose_two_right]; simp [Nat.mul_comm]

end GenericRigidity.Algebra.ScalarModel
