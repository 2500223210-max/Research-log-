module

public import GenericRigidity.Jets.Truncation
public import GenericRigidity.Local.PolynomialRank

@[expose] public section
noncomputable section
namespace GenericRigidity.Jets

open MvPolynomial
open scoped ContDiff

variable {n q k s : ℕ} {ι : Type*} [Fintype ι] {t : ι → ℕ}

def jetPolynomialLift (h : k ≤ s) (P : MvPolynomial (JetVariable n q k) ℝ) :
    MvPolynomial (JetVariable n q s) ℝ :=
  rename (includeJetVariable h) P

theorem jetPolynomialLift_ne_zero_iff (h : k ≤ s) (P : MvPolynomial (JetVariable n q k) ℝ) :
    jetPolynomialLift h P ≠ 0 ↔ P ≠ 0 := by
  exact not_congr (rename_eq_zero_iff_of_injective P (includeJetVariable_injective h))

theorem eval_jetPolynomialLift (h : k ≤ s) (P : MvPolynomial (JetVariable n q k) ℝ)
    (w : JetVariable n q s → ℝ) :
    eval w (jetPolynomialLift h P) = eval (w ∘ includeJetVariable h) P := by
  rw [jetPolynomialLift, eval_rename]

theorem eval_jetPolynomialLift_jetAt (h : k ≤ s) (P : MvPolynomial (JetVariable n q k) ℝ)
    (F : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) :
    eval (Function.uncurry (jetAt s F x)) (jetPolynomialLift h P) =
      eval (Function.uncurry (jetAt k F x)) P := by
  rw [eval_jetPolynomialLift, jetAt_includeVariable]

def jointJetPolynomial (hs : ∀ i, t i ≤ s) (p : (i : ι) → MvPolynomial (JetVariable n q (t i)) ℝ) :
    MvPolynomial (JetVariable n q s) ℝ :=
  ∏ i, jetPolynomialLift (hs i) (p i)

theorem jointJetPolynomial_ne_zero_iff (hs : ∀ i, t i ≤ s) (p : (i : ι) → MvPolynomial (JetVariable n q (t i)) ℝ) :
    jointJetPolynomial hs p ≠ 0 ↔ ∀ i, p i ≠ 0 := by
  simp [jointJetPolynomial, Finset.prod_ne_zero_iff, jetPolynomialLift_ne_zero_iff]

theorem eval_jointJetPolynomial_ne_zero_iff (hs : ∀ i, t i ≤ s)
    (p : (i : ι) → MvPolynomial (JetVariable n q (t i)) ℝ) (w : JetVariable n q s → ℝ) :
    eval w (jointJetPolynomial hs p) ≠ 0 ↔ ∀ i, eval (w ∘ includeJetVariable (hs i)) (p i) ≠ 0 := by
  simp [jointJetPolynomial, jetPolynomialLift, map_prod, Finset.prod_ne_zero_iff, eval_rename]

theorem eval_jointJetPolynomial_jetAt_ne_zero_iff (hs : ∀ i, t i ≤ s)
    (p : (i : ι) → MvPolynomial (JetVariable n q (t i)) ℝ) (F : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) :
    eval (Function.uncurry (jetAt s F x)) (jointJetPolynomial hs p) ≠ 0 ↔
      ∀ i, eval (Function.uncurry (jetAt (t i) F x)) (p i) ≠ 0 := by
  simp only [eval_jointJetPolynomial_ne_zero_iff, jetAt_includeVariable]

theorem exists_smooth_jointJet_nonzero (hs : ∀ i, t i ≤ s)
    (p : (i : ι) → MvPolynomial (JetVariable n q (t i)) ℝ) (hp : ∀ i, p i ≠ 0) :
    ∃ F : (Fin n → ℝ) → Fin q → ℝ, ContDiff ℝ ∞ F ∧
      eval (Function.uncurry (jetAt s F 0)) (jointJetPolynomial hs p) ≠ 0 ∧
      ∀ i, eval (Function.uncurry (jetAt (t i) F 0)) (p i) ≠ 0 := by
  obtain ⟨_, ⟨w,hw⟩, hall⟩ := LocalRigidity.exists_simultaneous_nonvanishing
    (fun i => jetPolynomialLift (hs i) (p i)) (fun i => (jetPolynomialLift_ne_zero_iff _ _).mpr (hp i))
  obtain ⟨F,hF,hj⟩ := exists_contDiff_jetAt_eq (Function.curry w)
  have he : eval (Function.uncurry (jetAt s F 0)) (jointJetPolynomial hs p) ≠ 0 := by
    rw [hj]
    exact (hall w).mpr hw
  exact ⟨F,hF,he,(eval_jointJetPolynomial_jetAt_ne_zero_iff hs p F 0).mp he⟩

end GenericRigidity.Jets
