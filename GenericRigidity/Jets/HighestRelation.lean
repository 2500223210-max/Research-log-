module

public import GenericRigidity.Jets.RelationDerivative
public import Mathlib.Algebra.MvPolynomial.Variables

public section

namespace GenericRigidity.Jets

open MvPolynomial

/-- Degree counted using only the variables in a designated block. -/
noncomputable def blockDegree {ι : Type} (B : Finset ι) (P : MvPolynomial ι ℝ) : ℕ :=
  P.support.sup fun m => ∑ i ∈ B, m i

private theorem blockDegree_pderiv_lt {ι : Type} {B : Finset ι}
    (P : MvPolynomial ι ℝ) {i : ι} (hi : i ∈ B) (hP : 0 < blockDegree B P) :
    blockDegree B (pderiv i P) < blockDegree B P := by
  classical
  rw [blockDegree, Finset.sup_lt_iff hP]
  intro m hm
  have hcoef := mem_support_iff.mp hm
  rw [coeff_pderiv] at hcoef
  have hmem : m + Finsupp.single i 1 ∈ P.support :=
    mem_support_iff.mpr (left_ne_zero_of_mul hcoef)
  have hdeg : (∑ j ∈ B, (m + Finsupp.single i 1 : ι →₀ ℕ) j) ≤ blockDegree B P :=
    Finset.le_sup (f := fun v : ι →₀ ℕ => ∑ j ∈ B, v j) hmem
  simp [Finsupp.add_apply, Finsupp.single_apply, Finset.sum_add_distrib, hi] at hdeg
  omega

private theorem pderiv_ne_zero_of_mem_vars {ι : Type} (P : MvPolynomial ι ℝ)
    {i : ι} (hi : i ∈ P.vars) : pderiv i P ≠ 0 := by
  classical
  obtain ⟨m, hm, him⟩ := (mem_vars_iff_mem_support i).mp hi
  have hle : Finsupp.single i 1 ≤ m := by
    intro k
    by_cases hk : k = i
    · subst k
      simpa using Nat.one_le_iff_ne_zero.mpr (Finsupp.mem_support_iff.mp him)
    · simp [Finsupp.single_eq_of_ne hk]
  intro hz
  have hc := congrArg (fun Q : MvPolynomial ι ℝ => Q.coeff (m - Finsupp.single i 1)) hz
  change (pderiv i P).coeff (m - Finsupp.single i 1) = 0 at hc
  rw [coeff_pderiv, tsub_add_cancel_of_le hle] at hc
  exact (mem_support_iff.mp hm) ((mul_eq_zero.mp hc).resolve_right (by positivity))

/-- If substitution is injective on the complementary variables, a relation
of least block degree has a partial derivative in the block surviving substitution. -/
theorem exists_relation_pderiv_ne_zero_in_block {ι τ : Type} {A : Type*}
    [CommSemiring A] [Algebra ℝ A]
    (B : Finset ι) (lift : τ → ι) (hlift : Function.Injective lift)
    (hcover : ∀ i, i ∉ B → i ∈ Set.range lift)
    (f : ι → A) (hinj : Function.Injective (aeval (R := ℝ) (f ∘ lift)))
    (h : ∃ P : MvPolynomial ι ℝ, P ≠ 0 ∧ aeval f P = 0) :
    ∃ (P : MvPolynomial ι ℝ) (i : ι),
      i ∈ B ∧ P ≠ 0 ∧ aeval f P = 0 ∧ aeval f (pderiv i P) ≠ 0 := by
  classical
  let rel (d : ℕ) := ∃ P : MvPolynomial ι ℝ, blockDegree B P = d ∧ P ≠ 0 ∧ aeval f P = 0
  have hex : ∃ d, rel d := by
    obtain ⟨P, hP, he⟩ := h
    exact ⟨_, P, rfl, hP, he⟩
  obtain ⟨P, hd, hP, he⟩ := Nat.find_spec hex
  have hmem : ∃ i ∈ B, i ∈ P.vars := by
    by_contra! hall
    have hsub : (↑P.vars : Set ι) ⊆ Set.range lift := by
      intro i hi
      exact hcover i (fun hb => hall i hb hi)
    obtain ⟨Q, hQ⟩ := exists_rename_eq_of_vars_subset_range P lift hlift hsub
    have he' : aeval (f ∘ lift) Q = 0 := by
      rw [← aeval_rename, hQ, he]
    have hQ0 : Q = 0 := hinj (he'.trans (map_zero _).symm)
    exact hP (by rw [← hQ, hQ0, map_zero])
  obtain ⟨i, hi, hiv⟩ := hmem
  have hpos : 0 < blockDegree B P := by
    obtain ⟨m, hm, him⟩ := (mem_vars_iff_mem_support i).mp hiv
    have h₁ : m i ≤ ∑ j ∈ B, m j := Finset.single_le_sum (fun j _ => Nat.zero_le (m j)) hi
    have h₂ : (∑ j ∈ B, m j) ≤ blockDegree B P :=
      Finset.le_sup (f := fun v : ι →₀ ℕ => ∑ j ∈ B, v j) hm
    exact lt_of_lt_of_le (Nat.pos_of_ne_zero (Finsupp.mem_support_iff.mp him)) (h₁.trans h₂)
  refine ⟨P, i, hi, hP, he, ?_⟩
  intro hi₀
  have hmin := Nat.find_min' hex
    (show rel (blockDegree B (pderiv i P)) from ⟨_, rfl, pderiv_ne_zero_of_mem_vars P hiv, hi₀⟩)
  exact (Nat.not_le_of_gt (blockDegree_pderiv_lt P hi hpos)) (hd ▸ hmin)

private def raiseMetricVariable {n k : ℕ} (i : MetricVariable n k) :
    MetricVariable n (k + 1) :=
  (i.1, ⟨i.2.val, i.2.property.trans (Nat.le_succ k)⟩)

private def raiseJetVariable {n N k : ℕ} (i : JetVariable n N k) :
    JetVariable n N (k + 1) :=
  (i.1, ⟨i.2.val, i.2.property.trans (Nat.le_succ k)⟩)

private theorem raiseMetricVariable_injective {n k : ℕ} :
    Function.Injective (raiseMetricVariable (n := n) (k := k)) := by
  intro i j h
  have h₁ := congrArg Prod.fst h
  have h₂ := congrArg (fun z => z.2.val) h
  exact Prod.ext h₁ (Subtype.ext h₂)

private theorem raiseJetVariable_injective {n N k : ℕ} :
    Function.Injective (raiseJetVariable (n := n) (N := N) (k := k)) := by
  intro i j h
  have h₁ := congrArg Prod.fst h
  have h₂ := congrArg (fun z => z.2.val) h
  exact Prod.ext h₁ (Subtype.ext h₂)

private theorem rename_raiseJetVariable_jetCoord {n N k : ℕ} (a : Fin N)
    (β : MultiIndex n) (h : order β ≤ k) :
    rename raiseJetVariable (jetCoord (s := k) (X (R := ℝ)) a β) =
      jetCoord (s := k + 1) X a β := by
  simp [jetCoord, h, h.trans (Nat.le_succ k), raiseJetVariable]

private theorem rename_metricJetPoly {n k : ℕ} (N : ℕ) (i j : Fin n) (α : JetIndex n k) :
    rename raiseJetVariable (metricJetPoly N k i j α) =
      metricJetPoly N (k + 1) i j ⟨α.val, α.property.trans (Nat.le_succ k)⟩ := by
  classical
  simp only [metricJetPoly, map_sum]
  apply Finset.sum_congr rfl
  intro a _
  apply Finset.sum_congr rfl
  intro t ht
  obtain ⟨h₁, h₂⟩ := metricSplit_order_le α (Finset.mem_antidiagonal.mp ht) i j
  rw [map_mul, map_mul, rename_C, rename_raiseJetVariable_jetCoord a _ h₁,
    rename_raiseJetVariable_jetCoord a _ h₂]

private theorem aeval_metricJetFamily_raise {n N k : ℕ} :
    aeval (metricJetFamily (n := n) N (k+1) ∘ raiseMetricVariable) =
      (rename raiseJetVariable).comp (aeval (metricJetFamily (n := n) N k)) := by
  rw [comp_aeval]
  congr 1
  funext z
  obtain ⟨a, α⟩ := z
  induction a using Sym2.inductionOn with
  | _ i j =>
    simpa only [Function.comp_apply, raiseMetricVariable, metricJetFamily_mk] using
      (rename_metricJetPoly N i j α).symm

private theorem aeval_injective_of_no_relation {ι κ : Type} (f : ι → MvPolynomial κ ℝ)
    (h : ¬ ∃ P : MvPolynomial ι ℝ, P ≠ 0 ∧ aeval f P = 0) :
    Function.Injective (aeval (R := ℝ) f) := by
  intro P Q hpq
  by_contra hn
  exact h ⟨P - Q, sub_ne_zero.mpr hn, by rw [map_sub, hpq, sub_self]⟩

/-- The least metric relation order is positive if order zero has no relation.
At that order, minimizing degree in the top block yields a top-order partial
derivative that remains nonzero after metric substitution. -/
theorem exists_metricJet_highest_relation (n N : ℕ)
    (hex : ∃ s, ∃ P : MvPolynomial (MetricVariable n s) ℝ,
      P ≠ 0 ∧ aeval (metricJetFamily (n := n) N s) P = 0)
    (hzero : Function.Injective (aeval (R := ℝ) (metricJetFamily (n := n) N 0))) :
    ∃ (k : ℕ) (P : MvPolynomial (MetricVariable n (k+1)) ℝ) (i : MetricVariable n (k+1)),
      (∀ s ≤ k, Function.Injective (aeval (R := ℝ) (metricJetFamily (n := n) N s))) ∧
      order i.2.val = k+1 ∧ P ≠ 0 ∧ aeval (metricJetFamily (n := n) N (k+1)) P = 0 ∧
      aeval (metricJetFamily (n := n) N (k+1)) (pderiv i P) ≠ 0 := by
  classical
  have hzero' : Nat.find hex ≠ 0 := by
    intro h
    have hr := Nat.find_spec hex
    rw [h] at hr
    obtain ⟨P, hP, he⟩ := hr
    exact hP (hzero (he.trans (map_zero _).symm))
  obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero hzero'
  have hprev (s : ℕ) (hs : s ≤ k) :
      Function.Injective (aeval (R := ℝ) (metricJetFamily (n := n) N s)) :=
    aeval_injective_of_no_relation _ (Nat.find_min hex (by omega))
  let B : Finset (MetricVariable n (k+1)) :=
    Finset.univ.filter fun i => order i.2.val = k+1
  have hcover (i : MetricVariable n (k+1)) (hi : i ∉ B) :
      i ∈ Set.range (raiseMetricVariable (k := k)) := by
    have hneq : order i.2.val ≠ k+1 := by simpa [B] using hi
    have hle := i.2.property
    exact ⟨(i.1, ⟨i.2.val, by omega⟩), rfl⟩
  have hinj : Function.Injective
      (aeval (R := ℝ) (metricJetFamily (n := n) N (k+1) ∘ raiseMetricVariable)) := by
    rw [aeval_metricJetFamily_raise]
    exact (rename_injective _ raiseJetVariable_injective).comp (hprev k le_rfl)
  have hr := Nat.find_spec hex
  rw [hk] at hr
  obtain ⟨P, i, hi, hP, hrel, hderiv⟩ :=
    exists_relation_pderiv_ne_zero_in_block B raiseMetricVariable
      raiseMetricVariable_injective hcover _ hinj hr
  exact ⟨k, P, i, hprev, by simpa [B] using hi, hP, hrel, hderiv⟩

end GenericRigidity.Jets

