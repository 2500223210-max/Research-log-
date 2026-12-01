module

public import GenericRigidity.Exceptional.TotalDerivative
public import GenericRigidity.Exceptional.AugmentedSymbol

@[expose] public section

namespace GenericRigidity.Exceptional

open MvPolynomial Jets

variable {n q s : ℕ}
variable {K : Type*} [Field K] [Algebra ℝ K]

/-- The highest coordinates in one component of the jet. -/
def componentOrderBlock (a : Fin q) (r : ℕ) :
    Set (Fin q × JetIndex n (s + 1)) :=
  {z | z.1 = a ∧ order z.2.val = r + 1}

/-- Changing a jet by the indicated order block changes no other coordinates. -/
noncomputable def blockVariation (a : Fin q) (r : ℕ)
    (v : {β : MultiIndex n // order β = r + 1} → K)
    (z : Fin q × JetIndex n (s + 1)) : K :=
  if z.1 = a then if h : order z.2.val = r + 1 then v ⟨z.2.val, h⟩ else 0 else 0

/-- The rows of the total derivatives restricted to a component's highest
order block, at the coefficient values of an arbitrary field-valued jet. -/
noncomputable def totalDerivativeBlock (R : MvPolynomial (Fin q × JetIndex n s) ℝ)
    (u : (Fin q × JetIndex n (s + 1)) → K) (a : Fin q) (r : ℕ)
    (v : {β : MultiIndex n // order β = r + 1} → K) (i : Fin n) : K :=
  ∑ z, aeval u (rename liftJetVariable (pderiv z R)) * blockVariation a r v (nextJetVariable i z)

private theorem order_nextJetVariable (i : Fin n) (z : Fin q × JetIndex n s) :
    order (nextJetVariable i z).2.val = order z.2.val + 1 := by
  change (z.2.val + Finsupp.single i 1).degree = z.2.val.degree + 1
  simp [Finsupp.degree_single]

theorem liftJetVariable_injective :
    Function.Injective (liftJetVariable (n := n) (q := q) (s := s)) := by
  intro x y h
  exact Prod.ext (congrArg (fun z : Fin q × JetIndex n (s + 1) => z.1) h)
    (Subtype.ext (congrArg (fun z : Fin q × JetIndex n (s + 1) => z.2.val) h))

private theorem vars_pderiv_subset {V : Type*} (R : MvPolynomial V ℝ) (z : V) :
    (pderiv z R).vars ⊆ R.vars := by
  classical
  by_cases h : z ∈ R.vars
  · obtain ⟨P, hP⟩ := exists_rename_coe_vars_eq R
    have hder : pderiv z R = rename Subtype.val (pderiv (⟨z, h⟩ : R.vars) P) := by
      conv_lhs => rw [← hP]
      exact pderiv_rename Subtype.val_injective ⟨z, h⟩ P
    intro w hw
    rw [hder] at hw
    obtain ⟨i, _, rfl⟩ := mem_vars_rename _ _ hw
    exact i.property
  · simp [pderiv_eq_zero_of_notMem_vars h]

/-- The lifted equation and every lifted coefficient only involve the
coordinates outside the chosen highest block. -/
theorem vars_rename_liftJetVariable_disjoint_componentOrderBlock
    (R : MvPolynomial (Fin q × JetIndex n s) ℝ) (a : Fin q) (r : ℕ)
    (hmax : ∀ z ∈ R.vars, z.1 = a → order z.2.val ≤ r) :
    ∀ w ∈ (rename liftJetVariable R).vars, w ∉ componentOrderBlock a r := by
  intro w hw
  obtain ⟨z, hz, rfl⟩ := mem_vars_rename _ _ hw
  intro h
  rcases (show z.1 = a ∧ order z.2.val = r + 1 from h) with ⟨ha, ho⟩
  have hl := hmax z hz ha
  omega

theorem vars_lifted_pderiv_disjoint_componentOrderBlock
    (R : MvPolynomial (Fin q × JetIndex n s) ℝ) (a : Fin q) (r : ℕ)
    (hmax : ∀ z ∈ R.vars, z.1 = a → order z.2.val ≤ r)
    (z : Fin q × JetIndex n s) :
    ∀ w ∈ (rename liftJetVariable (pderiv z R)).vars,
      w ∉ componentOrderBlock a r :=
  vars_rename_liftJetVariable_disjoint_componentOrderBlock (pderiv z R) a r
    (fun w hw => hmax w (vars_pderiv_subset R z hw))

/-- If the remaining coordinates agree, the lifted equation and the
coefficients of its total derivatives agree over any real algebra. -/
theorem aeval_eq_of_eq_outside_componentOrderBlock
    {L : Type*} [CommRing L] [Algebra ℝ L]
    (P : MvPolynomial (Fin q × JetIndex n (s + 1)) ℝ)
    {a : Fin q} {r : ℕ} (hP : ∀ w ∈ P.vars, w ∉ componentOrderBlock a r)
    {u u' : (Fin q × JetIndex n (s + 1)) → L}
    (hu : ∀ w ∉ componentOrderBlock a r, u w = u' w) :
    aeval u P = aeval u' P := by
  apply MvPolynomial.hom_congr_vars (f₁ := (aeval u).toRingHom)
    (f₂ := (aeval u').toRingHom) _ _ rfl
  · ext a
    simp
  · intro w hw _
    change aeval u (X w) = aeval u' (X w)
    simpa only [aeval_X] using hu w (hP w hw)

/-- Subtracting two jets with the same remaining coordinates changes each
total derivative by its linear highest-block row. -/
theorem aeval_totalDerivative_add_blockVariation
    (R : MvPolynomial (Fin q × JetIndex n s) ℝ) (a : Fin q) (r : ℕ)
    (hmax : ∀ z ∈ R.vars, z.1 = a → order z.2.val ≤ r)
    (u : (Fin q × JetIndex n (s + 1)) → K)
    (v : {β : MultiIndex n // order β = r + 1} → K) (i : Fin n) :
    aeval (u + blockVariation a r v) (totalDerivative i R) =
      aeval u (totalDerivative i R) + totalDerivativeBlock R u a r v i := by
  have he (z : Fin q × JetIndex n s) :
      aeval (u + blockVariation a r v) (rename liftJetVariable (pderiv z R)) =
        aeval u (rename liftJetVariable (pderiv z R)) := by
    apply aeval_eq_of_eq_outside_componentOrderBlock _
      (vars_lifted_pderiv_disjoint_componentOrderBlock R a r hmax z)
    intro w hw
    classical
    change ¬ (w.1 = a ∧ order w.2.val = r + 1) at hw
    change u w + blockVariation a r v w = u w
    by_cases h₁ : w.1 = a
    · have h₂ : order w.2.val ≠ r + 1 := fun h => hw ⟨h₁, h⟩
      simp [blockVariation, h₁, h₂]
    · simp [blockVariation, h₁]
  simp only [totalDerivative, totalDerivativeBlock, map_sum, map_mul, aeval_X, he,
    Pi.add_apply, mul_add, Finset.sum_add_distrib]

/-- The total derivative rows in a component's highest block are onto whenever
one highest partial derivative is nonzero. The statement works over fraction
fields of prime chart rings as well as real-valued jets. -/
theorem totalDerivativeBlock_surjective (R : MvPolynomial (Fin q × JetIndex n s) ℝ)
    (u : (Fin q × JetIndex n (s + 1)) → K) (z₀ : Fin q × JetIndex n s)
    (hz : z₀ ∈ R.vars)
    (h₀ : aeval u (rename liftJetVariable (pderiv z₀ R)) ≠ 0) :
    Function.Surjective (totalDerivativeBlock R u z₀.1 (order z₀.2.val)) := by
  classical
  let r := order z₀.2.val
  let a := z₀.1
  let T := R.vars.filter (fun z => z.1 = a ∧ order z.2.val = r)
  have hzT : z₀ ∈ T := Finset.mem_filter.mpr ⟨hz, rfl, rfl⟩
  have hT (z : Fin q × JetIndex n s) (hz' : z ∈ T) :
      z.1 = a ∧ order z.2.val = r := (Finset.mem_filter.mp hz').2
  let S := T.image (fun z => z.2.val)
  let c (β : MultiIndex n) : K :=
    if h : order β ≤ s then aeval u (rename liftJetVariable (pderiv (a, ⟨β, h⟩) R)) else 0
  have hc (z : Fin q × JetIndex n s) (hz' : z ∈ T) :
      c z.2.val = aeval u (rename liftJetVariable (pderiv z R)) := by
    have h := (hT z hz').1
    rcases z with ⟨b, β⟩
    change b = a at h
    subst b
    simp [c, β.property]
  let A := symbolOfCoefficients S c
  have hcoef (β : MultiIndex n) (hb : β ∈ S) : A.coeff β = c β := by
    simp [A, coeff_symbolOfCoefficients, hb]
  have hA : A ≠ 0 := by
    intro he
    have he' := hcoef z₀.2.val (Finset.mem_image_of_mem _ hzT)
    rw [he, AddMonoidAlgebra.coeff_zero, hc z₀ hzT] at he'
    exact h₀ he'.symm
  have hsub : A.support ⊆ S := by
    intro β hb
    by_contra h
    exact (MvPolynomial.mem_support_iff.mp hb) (by simp [A, coeff_symbolOfCoefficients, h])
  have hdeg (β : MultiIndex n) (hb : β ∈ S) : β.degree = r := by
    obtain ⟨z, hz', rfl⟩ := Finset.mem_image.mp hb
    exact (hT z hz').2
  intro y
  obtain ⟨v, hv⟩ := orderSymbolContraction_surjective hA
    (fun β hb => hdeg β (hsub hb)) y
  refine ⟨v, ?_⟩
  funext i
  rw [← congrFun hv i, orderSymbolContraction_apply]
  symm
  calc
    _ = ∑ β ∈ S, A.coeff β *
        (if h : (β + Finsupp.single i 1).degree = r + 1
          then v ⟨β + Finsupp.single i 1, h⟩ else 0) := by
      apply Finset.sum_subset hsub
      intro β _ hb
      simp [MvPolynomial.notMem_support_iff.mp hb]
    _ = ∑ z ∈ T, A.coeff z.2.val *
        (if h : (z.2.val + Finsupp.single i 1).degree = r + 1
          then v ⟨z.2.val + Finsupp.single i 1, h⟩ else 0) := by
      rw [Finset.sum_image]
      intro z hz' w hw he
      exact Prod.ext ((hT z hz').1.trans (hT w hw).1.symm) (Subtype.ext he)
    _ = ∑ z ∈ T, aeval u (rename liftJetVariable (pderiv z R)) *
          blockVariation a r v (nextJetVariable i z) := by
      apply Finset.sum_congr rfl
      intro z hz'
      rw [hcoef _ (Finset.mem_image_of_mem _ hz'), hc z hz']
      have hnext : order (nextJetVariable i z).2.val = r + 1 := by
        rw [order_nextJetVariable, (hT z hz').2]
      have hsum : (z.2.val + Finsupp.single i 1).degree = r + 1 := hnext
      have hfirst : (nextJetVariable i z).1 = a := (hT z hz').1
      simp only [blockVariation, hfirst, if_true, dif_pos hsum, dif_pos hnext] <;> rfl
    _ = _ := by
      unfold totalDerivativeBlock
      apply Finset.sum_subset (Finset.subset_univ T)
      intro z _ hz'
      by_cases hv' : z ∈ R.vars
      · have h : ¬ (z.1 = a ∧ order z.2.val = r) :=
          fun hh => hz' (Finset.mem_filter.mpr ⟨hv', hh⟩)
        by_cases ha : z.1 = a
        · have hr : order z.2.val ≠ r := fun hr => h ⟨ha, hr⟩
          have hn : order (nextJetVariable i z).2.val ≠ r + 1 := by
            rw [order_nextJetVariable]
            exact fun he => hr (Nat.add_right_cancel he)
          simp [blockVariation, hn]
        · simp [blockVariation, nextJetVariable, ha]
      · simp [pderiv_eq_zero_of_notMem_vars hv']

end GenericRigidity.Exceptional
