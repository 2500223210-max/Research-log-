module

public import GenericRigidity.Jets.RelationDerivative
public import GenericRigidity.Jets.Truncation

@[expose] public section

namespace GenericRigidity.Jets

open MvPolynomial

/-- Over the reals every variable occurring in a polynomial has nonzero derivative. -/
theorem pderiv_ne_zero_of_mem_vars {ι : Type} {P : MvPolynomial ι ℝ} {i : ι}
    (hi : i ∈ P.vars) : pderiv i P ≠ 0 := by
  classical
  obtain ⟨m, hm, him⟩ := (mem_vars_iff_mem_support i).mp hi
  have hle : Finsupp.single i 1 ≤ m := by
    intro k
    by_cases hk : k = i
    · subst k
      simpa using Nat.one_le_iff_ne_zero.mpr (Finsupp.mem_support_iff.mp him)
    · simp [Finsupp.single_eq_of_ne hk]
  intro hz
  have hh := congrArg (fun Q : MvPolynomial ι ℝ => Q.coeff (m - Finsupp.single i 1)) hz
  simp only [coeff_pderiv, tsub_add_cancel_of_le hle] at hh
  exact (mem_support_iff.mp hm) ((mul_eq_zero.mp hh).resolve_right (by positivity))

/-- Under independence on the lower variables a relation of smallest total degree
has a surviving derivative outside the lower block. -/
theorem exists_relation_pderiv_outside_range {ι κ L : Type}
    (f : ι → MvPolynomial κ ℝ) (e : L → ι) (he : Function.Injective e)
    (hlow : AlgebraicIndependent ℝ (f ∘ e))
    (h : ∃ P : MvPolynomial ι ℝ, P ≠ 0 ∧ aeval f P = 0) :
    ∃ (P : MvPolynomial ι ℝ) (i : ι), i ∉ Set.range e ∧
      P ≠ 0 ∧ aeval f P = 0 ∧ aeval f (pderiv i P) ≠ 0 := by
  classical
  let rel (d : ℕ) := ∃ P : MvPolynomial ι ℝ, P.totalDegree = d ∧ P ≠ 0 ∧ aeval f P = 0
  have hex : ∃ d, rel d := by
    obtain ⟨P, hP, heval⟩ := h
    exact ⟨_, P, rfl, hP, heval⟩
  obtain ⟨P, hd, hP, heval⟩ := Nat.find_spec hex
  obtain ⟨i, hi, hout⟩ : ∃ i ∈ P.vars, i ∉ Set.range e := by
    by_contra! hall
    obtain ⟨Q, hQ⟩ := exists_rename_eq_of_vars_subset_range P e he hall
    rw [← hQ, aeval_rename] at heval
    have hz := algebraicIndependent_iff.mp hlow Q heval
    exact hP (by rw [← hQ, hz, map_zero])
  have hder := pderiv_ne_zero_of_mem_vars hi
  have hpos : 0 < P.totalDegree := by
    apply Nat.pos_of_ne_zero
    intro hz
    exact hder (by rw [totalDegree_eq_zero_iff_eq_C.mp hz, pderiv_C])
  refine ⟨P, i, hout, hP, heval, ?_⟩
  intro hz
  have hmin := Nat.find_min' hex (show rel (pderiv i P).totalDegree from ⟨_, rfl, hder, hz⟩)
  exact (Nat.not_le_of_gt (totalDegree_pderiv_lt P i hpos)) (hd ▸ hmin)

/-- The same symmetric metric coordinate, viewed at a larger truncation order. -/
def metricVariableLift {n s t : ℕ} (h : s ≤ t) : MetricVariable n s → MetricVariable n t :=
  fun v => (v.1, ⟨v.2.val, v.2.property.trans h⟩)

theorem metricVariableLift_injective {n s t : ℕ} (h : s ≤ t) :
    Function.Injective (metricVariableLift (n := n) h) := by
  rintro ⟨u, α⟩ ⟨v, β⟩ he
  exact Prod.ext (Prod.mk.inj he).1 (Subtype.ext (congrArg (fun x : JetIndex n t => x.val) (Prod.mk.inj he).2))

theorem metricJetFamily_lift {n s t : ℕ} (q : ℕ) (h : s ≤ t) (v : MetricVariable n s) :
    metricJetFamily q t (metricVariableLift h v) =
      rename (includeJetVariable (Nat.add_le_add_right h 1)) (metricJetFamily q s v) := by
  classical
  obtain ⟨z, α⟩ := v
  induction z using Sym2.inductionOn with
  | _ i j =>
    simp only [metricVariableLift, metricJetFamily_mk, metricJetPoly, map_sum, map_mul, rename_C]
    apply Finset.sum_congr rfl
    intro a _
    apply Finset.sum_congr rfl
    intro u hu
    obtain ⟨h₁, h₂⟩ := metricSplit_order_le α (Finset.mem_antidiagonal.mp hu) i j
    have hst := Nat.add_le_add_right h 1
    simp [jetCoord, h₁, h₂, h₁.trans hst, h₂.trans hst, includeJetVariable]

/-- A nonzero formal relation for the symmetric metric variables through order s. -/
def HasMetricRelation (n q s : ℕ) : Prop :=
  ∃ P : MvPolynomial (MetricVariable n s) ℝ, P ≠ 0 ∧ aeval (metricJetFamily q s) P = 0

/-- Substitution into lower-order metric coordinates commutes with increasing
the input truncation order. In particular absent relations stay absent there. -/
theorem metric_low_independent {n q s t : ℕ} (h : s ≤ t) (hn : ¬ HasMetricRelation n q s) :
    AlgebraicIndependent ℝ (metricJetFamily (n := n) q t ∘ metricVariableLift h) := by
  classical
  apply algebraicIndependent_iff.mpr
  intro P hP
  by_contra hp
  apply hn
  refine ⟨P, hp, ?_⟩
  let E := includeJetVariable (n := n) (q := q) (Nat.add_le_add_right h 1)
  apply rename_injective (R := ℝ) E (includeJetVariable_injective _)
  rw [map_zero, comp_aeval_apply]
  convert hP using 2
  congr 1
  funext v
  exact (metricJetFamily_lift q h v).symm

/-- A relation at the least possible order has a surviving partial derivative
in that order's block of independent symmetric metric coordinates. -/
theorem exists_least_metricRelation_top_partial {n q : ℕ}
    (h : ∃ s, HasMetricRelation n q s) :
    ∃ K, (∀ k < K, ¬ HasMetricRelation n q k) ∧
      ∃ (P : MvPolynomial (MetricVariable n K) ℝ) (v : MetricVariable n K),
        order v.2.val = K ∧ P ≠ 0 ∧ aeval (metricJetFamily q K) P = 0 ∧
          aeval (metricJetFamily q K) (pderiv v P) ≠ 0 := by
  classical
  let K := Nat.find h
  have hK : HasMetricRelation n q K := Nat.find_spec h
  have hmin : ∀ k < K, ¬ HasMetricRelation n q k := fun _ hk => Nat.find_min h hk
  refine ⟨K, hmin, ?_⟩
  generalize hEq : K = k at hmin hK ⊢
  cases k with
  | zero =>
    obtain ⟨P, v, hp, he, hd⟩ := exists_relation_pderiv_ne_zero _ hK
    exact ⟨P, v, Nat.eq_zero_of_le_zero v.2.property, hp, he, hd⟩
  | succ k =>
    have hle := Nat.le_succ k
    obtain ⟨P, v, hv, hp, he, hd⟩ := exists_relation_pderiv_outside_range
      (metricJetFamily (n := n) q (k+1)) (metricVariableLift hle)
      (metricVariableLift_injective hle) (metric_low_independent hle (hmin k (Nat.lt_succ_self k))) hK
    refine ⟨P, v, ?_, hp, he, hd⟩
    have hbound := v.2.property
    by_contra hne
    have hvlow : order v.2.val ≤ k := by omega
    exact hv ⟨(v.1, ⟨v.2.val, hvlow⟩), rfl⟩

end GenericRigidity.Jets
