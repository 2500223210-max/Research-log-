module

public import GenericRigidity.Jets.Truncation
public import GenericRigidity.Local.PolynomialRank
public import GenericRigidity.Topology.TaylorTranslation

/-! # A single finite-order polynomial for simultaneous ordinary-jet conditions -/

@[expose] public section
noncomputable section

open MvPolynomial GenericRigidity.Jets GenericRigidity.Whitney
open scoped BigOperators ContDiff

namespace GenericRigidity.LocalRigidity

variable {ι : Type*} [Fintype ι] {n q s : ℕ} {ord : ι → ℕ}

/-- Place each condition at a common order by retaining its derivative multi-indices. -/
def commonJetPolynomial (hs : ∀ i, ord i ≤ s)
    (P : ∀ i, MvPolynomial (JetVariable n q (ord i)) ℝ) : MvPolynomial (JetVariable n q s) ℝ :=
  ∏ i, rename (includeJetVariable (hs i)) (P i)

omit [Fintype ι] in
private theorem lifted_ne_zero (hs : ∀ i, ord i ≤ s)
    (P : ∀ i, MvPolynomial (JetVariable n q (ord i)) ℝ) (hP : ∀ i, P i ≠ 0) (i : ι) :
    rename (includeJetVariable (hs i)) (P i) ≠ 0 :=
  (rename_eq_zero_iff_of_injective _ (includeJetVariable_injective (hs i))).not.mpr (hP i)

theorem commonJetPolynomial_ne_zero (hs : ∀ i, ord i ≤ s)
    (P : ∀ i, MvPolynomial (JetVariable n q (ord i)) ℝ) (hP : ∀ i, P i ≠ 0) :
    commonJetPolynomial hs P ≠ 0 :=
  Finset.prod_ne_zero_iff.mpr fun i _ => lifted_ne_zero hs P hP i

/-- Evaluation on the actual common-order jet is exactly the product evaluated
on the actual individual lower-order jets of the same map at the same mark. -/
theorem eval_commonJetPolynomial_jetAt (hs : ∀ i, ord i ≤ s)
    (P : ∀ i, MvPolynomial (JetVariable n q (ord i)) ℝ)
    (f : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) :
    eval (Function.uncurry (jetAt s f x)) (commonJetPolynomial hs P) =
      ∏ i, eval (Function.uncurry (jetAt (ord i) f x)) (P i) := by
  simp only [commonJetPolynomial, map_prod, eval_rename, jetAt_includeVariable]

theorem eval_commonJetPolynomial_jetAt_ne_zero_iff (hs : ∀ i, ord i ≤ s)
    (P : ∀ i, MvPolynomial (JetVariable n q (ord i)) ℝ)
    (f : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) :
    eval (Function.uncurry (jetAt s f x)) (commonJetPolynomial hs P) ≠ 0 ↔
      ∀ i, eval (Function.uncurry (jetAt (ord i) f x)) (P i) ≠ 0 := by
  rw [eval_commonJetPolynomial_jetAt]
  simp [Finset.prod_ne_zero_iff]

/-- One polynomial map realizes all the nonvanishing conditions at any specified mark. -/
theorem exists_simultaneous_taylorJet (hs : ∀ i, ord i ≤ s)
    (P : ∀ i, MvPolynomial (JetVariable n q (ord i)) ℝ) (hP : ∀ i, P i ≠ 0) (x : Fin n → ℝ) :
    ∃ u : OrdinaryJet n q s,
      ∀ i, eval (Function.uncurry (jetAt (ord i) (taylorValue u) x)) (P i) ≠ 0 := by
  obtain ⟨_, ⟨a, ha⟩, _⟩ :=
    exists_simultaneous_nonvanishing _ (lifted_ne_zero hs P hP)
  obtain ⟨u, hu⟩ := surjective_jetAt_taylorValue n q s x (Function.curry a)
  refine ⟨u, fun i => ?_⟩
  have he := ha i
  rw [eval_rename] at he
  change jetAt s (taylorValue u) x = Function.curry a at hu
  rw [← jetAt_includeVariable (hs i), hu]
  exact he

/-- Individual conditions may be witnessed at unrelated maps and marks. Their
combined witness is a single globally smooth Taylor polynomial at the prescribed mark. -/
theorem exists_simultaneous_taylorJet_of_separate_witnesses (hs : ∀ i, ord i ≤ s)
    (P : ∀ i, MvPolynomial (JetVariable n q (ord i)) ℝ)
    (hw : ∀ i, ∃ (f : (Fin n → ℝ) → Fin q → ℝ) (y : Fin n → ℝ),
      eval (Function.uncurry (jetAt (ord i) f y)) (P i) ≠ 0) (x : Fin n → ℝ) :
    ∃ u : OrdinaryJet n q s, ContDiff ℝ ∞ (taylorValue u) ∧
      ∀ i, eval (Function.uncurry (jetAt (ord i) (taylorValue u) x)) (P i) ≠ 0 := by
  have hP (i : ι) : P i ≠ 0 := by
    obtain ⟨f, y, hy⟩ := hw i
    intro hz
    exact hy (by rw [hz, map_zero])
  obtain ⟨u, hu⟩ := exists_simultaneous_taylorJet hs P hP x
  exact ⟨u, contDiff_pi.mpr (fun a => contDiff_eval (taylorPolynomial u a)), hu⟩

end GenericRigidity.LocalRigidity
