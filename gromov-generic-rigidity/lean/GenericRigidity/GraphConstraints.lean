module

public import GenericRigidity.GraphDerivatives

@[expose] public section
noncomputable section
namespace GenericRigidity.Graph
open MvPolynomial ScalarModel
variable {k : ℕ}

theorem pair_exists (s : Selection k 2) :
    ∃ t : Fin k × Fin k, t.1 ≠ t.2 ∧ s.val = {t.1,t.2} := by
  obtain ⟨i,j,hij,h⟩ := Finset.card_eq_two.mp s.property
  exact ⟨(i,j),hij,h⟩

def orient (s : Selection k 2) : Fin k × Fin k := (pair_exists s).choose

theorem orient_spec (s : Selection k 2) :
    (orient s).1 ≠ (orient s).2 ∧ s.val = {(orient s).1, (orient s).2} := (pair_exists s).choose_spec

def pivotRow : Vertical k → Var k × Var k
  | .inl s => (.inl (orient s).1, .inl (orient s).2)
  | .inr (.inl i) => (.inr true, .inl i)
  | .inr (.inr i) => (.inr false, .inl i)

def pivotHessian (p : Poly k) (v : Vertical k) : ℝ :=
  hessian p (pivotRow v).1 (pivotRow v).2

def pivotMap (k : ℕ) : (Vertical k → ℝ) →ₗ[ℝ] (Vertical k → ℝ) :=
  Fintype.linearCombination ℝ (fun v => pivotHessian (verticalPolynomial v))

def hessianAt (x : Var k → ℝ) (P : Poly k) (i j : Var k) : ℝ := eval x (pderiv i (pderiv j P))

def weighted (x : Var k → ℝ) (H : Var k → Var k → ℝ) : ℝ :=
  (∑ i : Fin k, ∑ j ∈ Finset.univ.erase i, x (.inl i) * x (.inl j) * H (.inl i) (.inl j)) -
  (∑ i : Fin k, x (.inr false) * x (.inl i) * H (.inr false) (.inl i)) +
  x (.inr false) * x (.inr true) * H (.inr false) (.inr true)

theorem eval_operator (x : Var k → ℝ) (P : Poly k) :
    eval x (operator P) = weighted x (hessianAt x P) := by
  classical
  have he (i j : Var k) (h : j ≠ i) :
      eval x (euler i (euler j P)) = x i * x j * hessianAt x P i j := by
    simp [euler_euler_of_ne h, hessianAt]
  simp only [operator, weighted, map_add, map_sub, map_sum]
  congr 2
  · apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j hj
    exact he _ _ (by simpa using Finset.ne_of_mem_erase hj)
  · exact Finset.sum_congr rfl fun i _ => he _ _ (by simp)
  · exact he _ _ (by simp)

theorem hessianAt_symmetric (x : Var k → ℝ) (P : Poly k) (i j : Var k) :
    hessianAt x P i j = hessianAt x P j i := by
  simp only [hessianAt, pderiv_comm i j]

theorem vertical_scalar_constraints (x : Var k → ℝ) (v : Vertical k) :
    (∀ i, hessianAt x (verticalPolynomial v) i i = 0) ∧
      weighted x (hessianAt x (verticalPolynomial v)) = 0 := by
  obtain ⟨hd,hL⟩ := (scalar_equations_iff_mem_graphSpace _).mpr (verticalPolynomial_mem_graphSpace v)
  exact ⟨fun i => by simp [hessianAt, hd i], by rw [← eval_operator, hL, map_zero]⟩

private theorem weighted_sum_smul (x : Var k → ℝ) (c : Vertical k → ℝ)
    (H : Vertical k → Var k → Var k → ℝ) :
    weighted x (∑ v, c v • H v) = ∑ v, c v * weighted x (H v) := by
  simp only [weighted, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Finset.mul_sum,
    mul_add, mul_sub, Finset.sum_add_distrib, Finset.sum_sub_distrib]
  congr 2
  · rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro v _
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    ring
  · rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro v _
    apply Finset.sum_congr rfl
    intro i _
    ring
  · funext v
    ring


theorem symmetric_form_determined (x : Var k → ℝ) (ha : x (.inr false) ≠ 0)
    (hb : x (.inr true) ≠ 0) {H G : Var k → Var k → ℝ}
    (hH : ∀ i j, H i j = H j i) (hG : ∀ i j, G i j = G j i)
    (hd : ∀ i, H i i = G i i)
    (hp : ∀ v : Vertical k, H (pivotRow v).1 (pivotRow v).2 = G (pivotRow v).1 (pivotRow v).2)
    (hw : weighted x H = weighted x G) : H = G := by
  classical
  have hxx (i j : Fin k) : H (.inl i) (.inl j) = G (.inl i) (.inl j) := by
    by_cases hij : i = j
    · subst j; exact hd _
    let s : Selection k 2 := ⟨{i,j}, by simp [hij]⟩
    have hs := (orient_spec s).2
    change ({i,j} : Finset _) = {(orient s).1, (orient s).2} at hs
    have ho : ((orient s).1 = i ∧ (orient s).2 = j) ∨
        ((orient s).1 = j ∧ (orient s).2 = i) := by
      have hi : i ∈ ({(orient s).1, (orient s).2} : Finset _) := hs ▸ (by simp)
      have hj : j ∈ ({(orient s).1, (orient s).2} : Finset _) := hs ▸ (by simp)
      simp at hi hj
      grind
    have h := hp (.inl s)
    change H (.inl (orient s).1) (.inl (orient s).2) = G (.inl (orient s).1) (.inl (orient s).2) at h
    rcases ho with ⟨h₁,h₂⟩ | ⟨h₁,h₂⟩
    · simpa [h₁,h₂] using h
    · simpa [h₁,h₂,hH (.inl j) (.inl i),hG (.inl j) (.inl i)] using h
  have hai (i : Fin k) : H (.inr false) (.inl i) = G (.inr false) (.inl i) := hp (.inr (.inr i))
  have hbi (i : Fin k) : H (.inr true) (.inl i) = G (.inr true) (.inl i) := hp (.inr (.inl i))
  have hab : H (.inr false) (.inr true) = G (.inr false) (.inr true) := by
    simpa [weighted, hxx, hai, mul_eq_mul_left_iff, ha, hb] using hw
  funext i j
  rcases i with i | (_ | _) <;> rcases j with j | (_ | _)
  all_goals first | exact hd _ | exact hxx _ _ | exact hai _ | exact hbi _ | exact hab | (rw [hH, hG]; first | exact hai _ | exact hbi _ | exact hab)


private theorem combination_constraints (x : Var k → ℝ) (c : Vertical k → ℝ) :
    let H := ∑ v : Vertical k, c v • hessianAt x (verticalPolynomial v)
    (∀ i j, H i j = H j i) ∧ (∀ i, H i i = 0) ∧ weighted x H = 0 := by
  classical
  refine ⟨?_, ?_, ?_⟩
  · intro i j
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
    exact Finset.sum_congr rfl fun v _ => congrArg (c v * ·) (hessianAt_symmetric x _ i j)
  · intro i
    simp [Finset.sum_apply, (vertical_scalar_constraints x _).1]
  · rw [weighted_sum_smul]
    simp only [(vertical_scalar_constraints x _).2, mul_zero, Finset.sum_const_zero]

theorem pivotMap_bijective (k : ℕ) : Function.Bijective (pivotMap k) := by
  classical
  suffices hinj : Function.Injective (pivotMap k) from ⟨hinj, LinearMap.surjective_of_injective hinj⟩
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro c hc
  let H := ∑ v : Vertical k, c v • hessian (verticalPolynomial v)
  have hp (v : Vertical k) : H (pivotRow v).1 (pivotRow v).2 = 0 := by
    simpa [H, pivotMap, Fintype.linearCombination_apply, Finset.sum_apply, pivotHessian] using congrFun hc v
  obtain ⟨hs,hd,hw⟩ := combination_constraints (k := k) 1 c
  have hz : H = 0 := symmetric_form_determined 1 (by simp) (by simp) hs (fun _ _ => rfl) hd hp
    (hw.trans (by simp [weighted]))
  exact funext (Fintype.linearIndependent_iff.mp (verticalHessian_linearIndependent k) c hz)

private theorem scaled_hessian_monomial (x : Var k → ℝ) (m : Exp k) {i j : Var k} (h : i ≠ j) :
    (x i * x j) * hessianAt x (monomial m 1) i j =
      eval x (monomial m 1) * hessian (monomial m 1) i j := by
  classical
  have hd := congrArg (eval x) (euler_euler_of_ne h.symm (monomial m (1 : ℝ)))
  have he (r : Var k) : euler r (monomial m 1) = m r • monomial m (1 : ℝ) :=
    X_mul_pderiv_monomial
  have hes (r : Var k) (n : ℕ) (P : Poly k) : euler r (n • P) = n • euler r P := by
    simp [euler]; ring
  rw [he j, hes, he i] at hd
  simp only [nsmul_eq_mul, map_mul, eval_X, map_natCast] at hd
  have hmono : hessian (monomial m 1) i j = (m i : ℝ) * m j := by
    simp [hessian, pderiv_monomial, eval_monomial, Finsupp.prod, Finsupp.tsub_apply,
      Finsupp.single_eq_of_ne h, mul_comm]
  rw [hmono]
  change _ * eval x (pderiv i (pderiv j (monomial m 1))) = _
  rw [← hd]
  ring

private theorem pivots_distinct (v : Vertical k) : (pivotRow v).1 ≠ (pivotRow v).2 := by
  rcases v with s | (i | i)
  · simpa [pivotRow] using (orient_spec s).1
  · simp [pivotRow]
  · simp [pivotRow]

def pivotMapAt (x : Var k → ℝ) : (Vertical k → ℝ) →ₗ[ℝ] (Vertical k → ℝ) :=
  Fintype.linearCombination ℝ
    (fun v r => hessianAt x (verticalPolynomial v) (pivotRow r).1 (pivotRow r).2)

private theorem eval_vertical_ne_zero (x : Var k → ℝ) (hx : ∀ i, x i ≠ 0) (v : Vertical k) :
    eval x (verticalPolynomial v) ≠ 0 := by
  classical
  simp only [verticalPolynomial, eval_monomial, one_mul, Finsupp.prod]
  exact Finset.prod_ne_zero_iff.mpr fun i _ => pow_ne_zero _ (hx i)

theorem pivotMapAt_bijective (x : Var k → ℝ) (hx : ∀ i, x i ≠ 0) :
    Function.Bijective (pivotMapAt x) := by
  classical
  suffices hinj : Function.Injective (pivotMapAt x) from ⟨hinj, LinearMap.surjective_of_injective hinj⟩
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  intro c hc
  let d (v : Vertical k) := c v * eval x (verticalPolynomial v)
  have hd : pivotMap k d = 0 := by
    funext r
    have hr := congrFun hc r
    change _ = (0 : ℝ) at hr
    change _ = (0 : ℝ)
    simp only [pivotMapAt, pivotMap, Fintype.linearCombination_apply, Pi.smul_apply,
      smul_eq_mul, Finset.sum_apply, pivotHessian] at hr ⊢
    calc
      _ = ∑ v : Vertical k, (x (pivotRow r).1 * x (pivotRow r).2) *
          (c v * hessianAt x (verticalPolynomial v) (pivotRow r).1 (pivotRow r).2) := by
        apply Finset.sum_congr rfl
        intro v _
        have h := scaled_hessian_monomial x (graphExponent (verticalIndex v)) (pivots_distinct r)
        change (x _ * x _) * hessianAt x (verticalPolynomial v) _ _ =
          eval x (verticalPolynomial v) * hessian (verticalPolynomial v) _ _ at h
        dsimp only [d]
        linear_combination -c v * h
      _ = 0 := by rw [← Finset.mul_sum, hr, mul_zero]
  have hd0 := (pivotMap_bijective k).1 (hd.trans (map_zero (pivotMap k)).symm)
  funext v
  exact (mul_eq_zero.mp (congrFun hd0 v)).resolve_right (eval_vertical_ne_zero x hx v)


theorem hessian_span_iff (x : Var k → ℝ) (hx : ∀ i, x i ≠ 0) (H : Var k → Var k → ℝ)
    (hs : ∀ i j, H i j = H j i) :
    H ∈ Submodule.span ℝ (Set.range (fun v : Vertical k => hessianAt x (verticalPolynomial v))) ↔
      (∀ i, H i i = 0) ∧ weighted x H = 0 := by
  classical
  rw [Submodule.mem_span_range_iff_exists_fun]
  constructor
  · rintro ⟨c,rfl⟩
    exact (combination_constraints x c).2
  · rintro ⟨hd,hw⟩
    obtain ⟨c,hc⟩ := (pivotMapAt_bijective x hx).2 (fun r => H (pivotRow r).1 (pivotRow r).2)
    obtain ⟨hs',hd',hw'⟩ := combination_constraints x c
    refine ⟨c,symmetric_form_determined x (hx _) (hx _) hs' hs
      (fun i => (hd' i).trans (hd i).symm) (fun r => ?_) (hw'.trans hw.symm)⟩
    simpa only [pivotMapAt, Fintype.linearCombination_apply, Finset.sum_apply, Pi.smul_apply,
      smul_eq_mul] using congrFun hc r

def gradientAt (x : Var k → ℝ) (P : Poly k) (i : Var k) : ℝ := eval x (pderiv i P)

def columnAt (x : Var k → ℝ) (P : Poly k) : (Var k → ℝ) × (Var k → Var k → ℝ) :=
  (gradientAt x P, hessianAt x P)

private theorem gradientAt_X (x : Var k → ℝ) (i j : Var k) :
    gradientAt x (X i : Poly k) j = if i = j then 1 else 0 := by
  classical
  by_cases h : i = j <;> simp [gradientAt, pderiv_X, h]

private theorem hessianAt_X (x : Var k → ℝ) (i : Var k) : hessianAt x (X i : Poly k) = 0 := by
  classical
  funext j l
  by_cases h : i = l <;> simp [hessianAt, pderiv_X, h]

theorem graphColumn_span_iff (x : Var k → ℝ) (hx : ∀ i, x i ≠ 0) (g : Var k → ℝ)
    (H : Var k → Var k → ℝ) (hs : ∀ i j, H i j = H j i) :
    (g,H) ∈ Submodule.span ℝ (Set.range (fun v : Var k ⊕ Vertical k => columnAt x (coordinatePolynomial v))) ↔
      (∀ i, H i i = 0) ∧ weighted x H = 0 := by
  classical
  rw [← hessian_span_iff x hx H hs, Submodule.mem_span_range_iff_exists_fun,
    Submodule.mem_span_range_iff_exists_fun]
  constructor
  · rintro ⟨c,hc⟩
    refine ⟨fun v => c (.inr v), ?_⟩
    simpa [Fintype.sum_sum_type, Prod.snd_sum, columnAt,
      coordinatePolynomial, hessianAt_X, smul_zero, Finset.sum_const_zero, zero_add] using congrArg Prod.snd hc
  · rintro ⟨c,hc⟩
    let w := ∑ v : Vertical k, c v • gradientAt x (verticalPolynomial v)
    refine ⟨Sum.elim (fun i => g i - w i) c, Prod.ext ?_ ?_⟩
    ·
      rw [Fintype.sum_sum_type, Prod.fst_add, Prod.fst_sum, Prod.fst_sum]
      change (∑ i : Var k, (g i - w i) • gradientAt x (X i)) + w = g
      funext j
      simp only [Pi.add_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, gradientAt_X,
        mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true, sub_add_cancel]
    · simpa [Fintype.sum_sum_type, Prod.snd_sum, columnAt,
        coordinatePolynomial, hessianAt_X, smul_zero, Finset.sum_const_zero, zero_add, Sum.elim_inr] using hc


/-- On the open coordinate torus, membership of the scalar first/second derivative column
in the actual graph-column image is exactly the model differential system. -/
theorem scalar_column_mem_iff (x : Var k → ℝ) (hx : ∀ i, x i ≠ 0) (P : Poly k) :
    columnAt x P ∈ Submodule.span ℝ (Set.range (fun v : Var k ⊕ Vertical k => columnAt x (coordinatePolynomial v))) ↔
      (∀ i, eval x (pderiv i (pderiv i P)) = 0) ∧ eval x (operator P) = 0 := by
  rw [eval_operator]
  exact graphColumn_span_iff x hx _ _ (hessianAt_symmetric x P)

end GenericRigidity.Graph
