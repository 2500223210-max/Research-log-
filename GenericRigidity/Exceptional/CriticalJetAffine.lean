module

public import GenericRigidity.Exceptional.CriticalJetSymbol
public import GenericRigidity.Exceptional.ChartTrdeg
public import Mathlib.Algebra.MvPolynomial.Variables

@[expose] public section

open scoped BigOperators Matrix

namespace GenericRigidity.Exceptional

set_option backward.isDefEq.respectTransparency false

open Jets MvPolynomial

variable {n q s : ℕ}

/-- The upper-order coordinates of the distinguished component. -/
abbrev CriticalUpperIndex (n r : ℕ) := {γ : MultiIndex n // order γ = r + 1}

/-- All extended jet coordinates outside that upper block. -/
abbrev CriticalRetainedIndex (n q s : ℕ) (a : Fin q) (r : ℕ) :=
  {w : Fin q × JetIndex n (s + 1) // w ∉ componentOrderBlock a r}

noncomputable instance (n r : ℕ) : Fintype (CriticalUpperIndex n r) :=
  Fintype.ofInjective
    (fun γ : CriticalUpperIndex n r => (⟨γ.val, γ.property.le⟩ : JetIndex n (r + 1)))
    (fun _ _ h => Subtype.ext (congrArg (fun δ : JetIndex n (r + 1) => δ.val) h))

/-- An upper-coordinate index specifies an actual extended-jet variable. -/
def criticalUpperVariable (a : Fin q) {r : ℕ} (hr : r ≤ s)
    (γ : CriticalUpperIndex n r) : Fin q × JetIndex n (s + 1) :=
  ⟨a, γ.val, γ.property.le.trans (Nat.succ_le_succ hr)⟩

theorem criticalUpperVariable_mem_block (a : Fin q) {r : ℕ} (hr : r ≤ s)
    (γ : CriticalUpperIndex n r) : criticalUpperVariable a hr γ ∈ componentOrderBlock a r :=
  ⟨rfl, γ.property⟩

/-- Read an extended-jet variable as an upper index when it lies in the block. -/
noncomputable def criticalReadUpper (a : Fin q) (r : ℕ)
    (w : Fin q × JetIndex n (s + 1)) : Option (CriticalUpperIndex n r) :=
  if w.1 = a then if h : order w.2.val = r + 1 then some ⟨w.2.val, h⟩ else none else none

theorem criticalReadUpper_eq_none_iff (a : Fin q) (r : ℕ)
    (w : Fin q × JetIndex n (s + 1)) :
    criticalReadUpper a r w = none ↔ w ∉ componentOrderBlock a r := by
  by_cases h₁ : w.1 = a <;> by_cases h₂ : order w.2.val = r + 1 <;>
    simp [criticalReadUpper, componentOrderBlock, h₁, h₂]

theorem criticalReadUpper_eq_some_iff (a : Fin q) {r : ℕ} (hr : r ≤ s)
    (w : Fin q × JetIndex n (s + 1)) (γ : CriticalUpperIndex n r) :
    criticalReadUpper a r w = some γ ↔ criticalUpperVariable a hr γ = w := by
  constructor
  · intro h
    by_cases h₁ : w.1 = a
    · by_cases h₂ : order w.2.val = r + 1
      · have hγ : (⟨w.2.val, h₂⟩ : CriticalUpperIndex n r) = γ := by
          simpa [criticalReadUpper, h₁, h₂] using h
        exact Prod.ext h₁.symm (Subtype.ext (congrArg (fun δ : CriticalUpperIndex n r => δ.val) hγ.symm))
      · simp [criticalReadUpper, h₁, h₂] at h
    · simp [criticalReadUpper, h₁] at h
  · rintro rfl
    simp [criticalReadUpper, criticalUpperVariable, γ.property]

/-- A polynomial whose variables avoid the upper block can be written exactly
over the retained variables. -/
noncomputable def criticalRetainedPolynomial (a : Fin q) (r : ℕ)
    (P : MvPolynomial (Fin q × JetIndex n (s + 1)) ℝ)
    (hP : ∀ w ∈ P.vars, w ∉ componentOrderBlock a r) :
    MvPolynomial (CriticalRetainedIndex n q s a r) ℝ :=
  Classical.choose (exists_rename_eq_of_vars_subset_range P Subtype.val Subtype.val_injective
    (fun w hw => ⟨⟨w, hP w hw⟩, rfl⟩))

theorem rename_criticalRetainedPolynomial (a : Fin q) (r : ℕ)
    (P : MvPolynomial (Fin q × JetIndex n (s + 1)) ℝ)
    (hP : ∀ w ∈ P.vars, w ∉ componentOrderBlock a r) :
    rename Subtype.val (criticalRetainedPolynomial a r P hP) = P :=
  Classical.choose_spec (exists_rename_eq_of_vars_subset_range P Subtype.val Subtype.val_injective
    (fun w hw => ⟨⟨w, hP w hw⟩, rfl⟩))

theorem criticalRetainedPolynomial_ne_zero (a : Fin q) (r : ℕ)
    (P : MvPolynomial (Fin q × JetIndex n (s + 1)) ℝ)
    (hP : ∀ w ∈ P.vars, w ∉ componentOrderBlock a r) (h : P ≠ 0) :
    criticalRetainedPolynomial a r P hP ≠ 0 := by
  intro hzero
  have hrename := rename_criticalRetainedPolynomial a r P hP
  rw [hzero, map_zero] at hrename
  exact h hrename.symm

theorem aeval_criticalRetainedPolynomial {K : Type*} [CommRing K] [Algebra ℝ K]
    (u : Fin q × JetIndex n (s + 1) → K) (a : Fin q) (r : ℕ)
    (P : MvPolynomial (Fin q × JetIndex n (s + 1)) ℝ)
    (hP : ∀ w ∈ P.vars, w ∉ componentOrderBlock a r) :
    aeval (u ∘ Subtype.val) (criticalRetainedPolynomial a r P hP) = aeval u P := by
  rw [← aeval_rename, rename_criticalRetainedPolynomial]

/-- A coefficient of the total derivative expressed in retained coordinates. -/
noncomputable def criticalJetCoefficient
    (R : MvPolynomial (Fin q × JetIndex n s) ℝ) (a : Fin q) (r : ℕ)
    (hmax : ∀ z ∈ R.vars, z.1 = a → order z.2.val ≤ r)
    (z : Fin q × JetIndex n s) : MvPolynomial (CriticalRetainedIndex n q s a r) ℝ :=
  criticalRetainedPolynomial a r (rename liftJetVariable (pderiv z R))
    (vars_lifted_pderiv_disjoint_componentOrderBlock R a r hmax z)

private theorem aeval_criticalJetCoefficient {K : Type*} [CommRing K] [Algebra ℝ K]
    (u : Fin q × JetIndex n (s + 1) → K)
    (R : MvPolynomial (Fin q × JetIndex n s) ℝ) (a : Fin q) (r : ℕ)
    (hmax : ∀ z ∈ R.vars, z.1 = a → order z.2.val ≤ r) (z : Fin q × JetIndex n s) :
    aeval (u ∘ Subtype.val) (criticalJetCoefficient R a r hmax z) =
      aeval u (rename liftJetVariable (pderiv z R)) :=
  aeval_criticalRetainedPolynomial u a r _ _

/-- Group terms of the formal total derivative by the upper variable that
they multiply. The entries are polynomials in retained variables only. -/
noncomputable def criticalAffineMatrix
    (R : MvPolynomial (Fin q × JetIndex n s) ℝ) (a : Fin q) (r : ℕ)
    (hmax : ∀ z ∈ R.vars, z.1 = a → order z.2.val ≤ r) :
    Matrix (Fin n) (CriticalUpperIndex n r) (MvPolynomial (CriticalRetainedIndex n q s a r) ℝ) :=
  fun i γ => ∑ z, if criticalReadUpper a r (nextJetVariable i z) = some γ
    then criticalJetCoefficient R a r hmax z else 0

/-- Terms multiplying retained variables form the offset of the upper block. -/
noncomputable def criticalAffineOffset
    (R : MvPolynomial (Fin q × JetIndex n s) ℝ) (a : Fin q) (r : ℕ)
    (hmax : ∀ z ∈ R.vars, z.1 = a → order z.2.val ≤ r) (i : Fin n) :
    MvPolynomial (CriticalRetainedIndex n q s a r) ℝ := by
  classical
  exact ∑ z, if h : nextJetVariable i z ∉ componentOrderBlock a r
    then criticalJetCoefficient R a r hmax z * X ⟨nextJetVariable i z, h⟩ else 0

theorem criticalAffineMatrix_mulVec {K : Type*} [CommRing K] [Algebra ℝ K]
    (u : Fin q × JetIndex n (s + 1) → K) (R : MvPolynomial (Fin q × JetIndex n s) ℝ)
    (a : Fin q) (r : ℕ) (hmax : ∀ z ∈ R.vars, z.1 = a → order z.2.val ≤ r)
    (v : CriticalUpperIndex n r → K) (i : Fin n) :
    ((criticalAffineMatrix R a r hmax).map (aeval (u ∘ Subtype.val)) *ᵥ v) i =
      ∑ z, aeval u (rename liftJetVariable (pderiv z R)) *
        (criticalReadUpper a r (nextJetVariable i z)).elim 0 v := by
  classical
  change (∑ γ, aeval (u ∘ Subtype.val) (∑ z, if criticalReadUpper a r (nextJetVariable i z) =
      some γ then criticalJetCoefficient R a r hmax z else 0) * v γ) = _
  simp only [map_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro z _
  cases h : criticalReadUpper a r (nextJetVariable i z) with
  | none => simp
  | some γ =>
    simp [apply_ite, ite_mul, aeval_criticalJetCoefficient]

/-- The grouped matrix really is the highest-block map from the symbol proof. -/
theorem criticalAffineMatrix_represents_totalDerivativeBlock {K : Type*} [Field K] [Algebra ℝ K]
    (u : Fin q × JetIndex n (s + 1) → K) (R : MvPolynomial (Fin q × JetIndex n s) ℝ)
    (a : Fin q) (r : ℕ) (hmax : ∀ z ∈ R.vars, z.1 = a → order z.2.val ≤ r)
    (v : CriticalUpperIndex n r → K) :
    (criticalAffineMatrix R a r hmax).map (aeval (u ∘ Subtype.val)) *ᵥ v =
      totalDerivativeBlock R u a r v := by
  classical
  funext i
  rw [criticalAffineMatrix_mulVec]
  apply Finset.sum_congr rfl
  intro z _
  congr 1
  generalize nextJetVariable i z = w
  by_cases h₁ : w.1 = a <;> by_cases h₂ : order w.2.val = r + 1 <;>
    simp [criticalReadUpper, blockVariation, h₁, h₂]

/-- Evaluation of the grouped offset and matrix gives precisely the
total-derivative equations in the original jet coordinates. -/
theorem aeval_totalDerivative_affine {K : Type*} [CommRing K] [Algebra ℝ K]
    (u : Fin q × JetIndex n (s + 1) → K) (R : MvPolynomial (Fin q × JetIndex n s) ℝ)
    (a : Fin q) {r : ℕ} (hr : r ≤ s) (hmax : ∀ z ∈ R.vars, z.1 = a → order z.2.val ≤ r)
    (i : Fin n) :
    aeval u (totalDerivative i R) =
      ((criticalAffineMatrix R a r hmax).map (aeval (u ∘ Subtype.val)) *ᵥ
        (u ∘ criticalUpperVariable a hr)) i +
        aeval (u ∘ Subtype.val) (criticalAffineOffset R a r hmax i) := by
  classical
  rw [criticalAffineMatrix_mulVec]
  simp only [totalDerivative, criticalAffineOffset, map_sum, map_mul, aeval_X,
    ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro z _
  cases h : criticalReadUpper a r (nextJetVariable i z) with
  | none =>
    have hn := (criticalReadUpper_eq_none_iff a r _).mp h
    simp [hn]
    exact congrArg (fun b => b * u (nextJetVariable i z))
      (aeval_criticalJetCoefficient u R a r hmax z).symm
  | some γ =>
    have he := (criticalReadUpper_eq_some_iff a hr _ γ).mp h
    have hh := he ▸ criticalUpperVariable_mem_block a hr γ
    simp [hh, he]


/-- The upper index type is equivalent to the corresponding set of extended variables. -/
def criticalUpperBlockEquiv (a : Fin q) {r : ℕ} (hr : r ≤ s) :
    CriticalUpperIndex n r ≃ (componentOrderBlock (n := n) (s := s) a r) where
  toFun γ := ⟨criticalUpperVariable a hr γ, criticalUpperVariable_mem_block a hr γ⟩
  invFun w := ⟨w.val.2.val, w.property.2⟩
  left_inv _ := Subtype.ext rfl
  right_inv w := Subtype.ext (Prod.ext w.property.1.symm (Subtype.ext rfl))

/-- The retained coordinates and the chosen upper block partition all the
coordinates of the extended ordinary jet. -/
noncomputable def criticalCoordinateSplit (a : Fin q) {r : ℕ} (hr : r ≤ s) :
    (CriticalRetainedIndex n q s a r ⊕ CriticalUpperIndex n r) ≃
      (Fin q × JetIndex n (s + 1)) := by
  classical
  exact (Equiv.sumComm _ _).trans
    ((Equiv.sumCongr (criticalUpperBlockEquiv a hr) (Equiv.refl _)).trans
      (Equiv.Set.sumCompl (componentOrderBlock a r)))

set_option maxHeartbeats 800000 in
/-- Prime-coordinate version of the critical chart bound. The equations are
the actual lifted scalar relation and its total derivatives; only the highest
partial is inverted. The scalar relation and (n) eliminated upper variables
give the strict bound below the extended jet dimension minus (n). -/
theorem criticalChart_trdeg_lt_card {A : Type} [CommRing A] [IsDomain A] [Algebra ℝ A]
    (R : MvPolynomial (Fin q × JetIndex n s) ℝ) (z₀ : Fin q × JetIndex n s)
    (hz₀ : z₀ ∈ R.vars)
    (hmax : ∀ z ∈ R.vars, z.1 = z₀.1 → order z.2.val ≤ order z₀.2.val)
    (u : Fin q × JetIndex n (s + 1) → A) (inv : A)
    (hgen : Algebra.adjoin ℝ (Set.range u ∪ {inv}) = ⊤)
    (hrel : aeval u (rename liftJetVariable R) = 0)
    (htot : ∀ i, aeval u (totalDerivative i R) = 0)
    (hinv : aeval u (rename liftJetVariable (pderiv z₀ R)) * inv = 1) :
    Algebra.trdeg ℝ A < ((Fintype.card (Fin q × JetIndex n (s + 1)) - n : ℕ) : Cardinal) := by
  classical
  let a := z₀.1
  let r := order z₀.2.val
  have hr : r ≤ s := z₀.2.property
  let I := CriticalRetainedIndex n q s a r
  let J := CriticalUpperIndex n r
  let : Fintype I := Fintype.ofFinite I
  let lower : I → A := u ∘ Subtype.val
  let upper : J → A := u ∘ criticalUpperVariable a hr
  let C := criticalAffineMatrix R a r hmax
  let c := criticalAffineOffset R a r hmax
  let d := criticalJetCoefficient R a r hmax z₀
  let P := criticalRetainedPolynomial a r (rename liftJetVariable R)
    (vars_rename_liftJetVariable_disjoint_componentOrderBlock R a r hmax)
  have hR : R ≠ 0 := by
    intro h
    simp [h] at hz₀
  have hLiftP : rename liftJetVariable R ≠ 0 := by
    intro hp
    apply hR
    apply MvPolynomial.rename_injective liftJetVariable liftJetVariable_injective
    simpa only [map_zero] using hp
  have hP : P ≠ 0 := criticalRetainedPolynomial_ne_zero a r _ _ hLiftP
  have hrel' : aeval lower P = 0 :=
    (aeval_criticalRetainedPolynomial u a r _ _).trans hrel
  have hD : aeval u (rename liftJetVariable (pderiv z₀ R)) ≠ 0 := by
    intro h
    simp [h] at hinv
  have hd : aeval lower d ≠ 0 := by
    rw [aeval_criticalJetCoefficient]
    exact hD
  have hinv' : aeval lower d * inv = 1 := by
    rw [aeval_criticalJetCoefficient]
    exact hinv
  have hgen' : Algebra.adjoin ℝ
      (Set.range lower ∪ Set.range (fun j : Option J => j.elim inv upper)) = ⊤ := by
    apply top_unique
    rw [← hgen]
    apply Algebra.adjoin_mono
    rintro x (⟨w, rfl⟩ | hx)
    · by_cases hw : w ∈ componentOrderBlock a r
      · let γ := (criticalUpperBlockEquiv a hr).symm ⟨w, hw⟩
        have hγ : criticalUpperVariable a hr γ = w :=
          congrArg Subtype.val ((criticalUpperBlockEquiv a hr).apply_symm_apply ⟨w, hw⟩)
        exact Or.inr ⟨some γ, congrArg u hγ⟩
      · exact Or.inl ⟨⟨w, hw⟩, rfl⟩
    · rcases Set.mem_singleton_iff.mp hx with rfl
      exact Or.inr ⟨none, rfl⟩
  have hsys : C.map (aeval lower) *ᵥ upper + (fun i => aeval lower (c i)) = 0 := by
    funext i
    exact (aeval_totalDerivative_affine u R a hr hmax i).symm.trans (htot i)
  let F := FractionRing A
  let φ : A →ₐ[ℝ] F := IsScalarTower.toAlgHom ℝ A F
  let uF : Fin q × JetIndex n (s + 1) → F := φ ∘ u
  have hD_F : aeval uF (rename liftJetVariable (pderiv z₀ R)) ≠ 0 := by
    have hh : φ (aeval u (rename liftJetVariable (pderiv z₀ R))) =
        aeval uF (rename liftJetVariable (pderiv z₀ R)) :=
      MvPolynomial.comp_aeval_apply u φ _
    rw [← hh]
    intro hz
    have hφ : Function.Injective φ := by
      change Function.Injective (algebraMap A F)
      exact IsFractionRing.injective A F
    exact hD (hφ (hz.trans (map_zero φ).symm))
  have hMap : (C.map (aeval lower)).map (algebraMap A F) =
      C.map (aeval (uF ∘ Subtype.val)) := by
    ext i j
    exact MvPolynomial.comp_aeval_apply lower φ (C i j)
  have hSurj : Function.Surjective ((C.map (aeval lower)).map (algebraMap A F)).mulVec := by
    rw [hMap]
    intro y
    obtain ⟨v, hv⟩ := totalDerivativeBlock_surjective R uF z₀ hz₀ hD_F y
    exact ⟨v, (criticalAffineMatrix_represents_totalDerivativeBlock uF R a r hmax v).trans hv⟩
  have ht := chart_trdeg_lt_card_of_surjective_affine_block lower upper inv hgen' C c hSurj
    hsys d hd hinv' hP hrel'
  have hCard : Fintype.card (I ⊕ J) = Fintype.card (Fin q × JetIndex n (s + 1)) :=
    Fintype.card_congr (criticalCoordinateSplit a hr)
  rw [Fintype.card_sum] at hCard
  obtain ⟨columns, _⟩ := chart_exists_evaluated_square_minor C lower hSurj
  have hle : Fintype.card (Fin n) ≤ Fintype.card J :=
    Fintype.card_le_of_injective columns columns.injective
  have hCount : Fintype.card I + (Fintype.card J - Fintype.card (Fin n)) =
      Fintype.card (Fin q × JetIndex n (s + 1)) - n := by
    rw [Fintype.card_fin] at hle ⊢
    omega
  simpa only [hCount] using ht

end GenericRigidity.Exceptional





