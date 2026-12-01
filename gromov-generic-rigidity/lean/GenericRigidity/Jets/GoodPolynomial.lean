module

public import GenericRigidity.Jets.Truncation
public import GenericRigidity.Exceptional.TotalDerivative

/-! # Combining polynomial jet conditions of different orders -/

@[expose] public noncomputable section
namespace GenericRigidity.Jets

open MvPolynomial Set Filter
open scoped ContDiff Topology

variable {ι : Type*} [Fintype ι] {n q S : ℕ} {s : ι → ℕ}

/-- The product of a finite family of polynomial tests after lifting them to
any common jet order. -/
def jetPolynomialProduct (P : (i : ι) → MvPolynomial (JetVariable n q (s i)) ℝ)
    (h : ∀ i, s i ≤ S) : MvPolynomial (JetVariable n q S) ℝ :=
  ∏ i, rename (includeJetVariable (h i)) (P i)

theorem jetPolynomialProduct_ne_zero_iff (P : (i : ι) → MvPolynomial (JetVariable n q (s i)) ℝ)
    (h : ∀ i, s i ≤ S) : jetPolynomialProduct P h ≠ 0 ↔ ∀ i, P i ≠ 0 := by
  classical
  simp [jetPolynomialProduct, Finset.prod_ne_zero_iff, includeJetVariable_injective]

/-- On actual jets the combined polynomial evaluates to the product of
the tests at their original orders, including their original normalization. -/
theorem eval_jetPolynomialProduct_jetAt (P : (i : ι) → MvPolynomial (JetVariable n q (s i)) ℝ)
    (h : ∀ i, s i ≤ S) (f : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) :
    eval (Function.uncurry (jetAt S f x)) (jetPolynomialProduct P h) =
      ∏ i, eval (Function.uncurry (jetAt (s i) f x)) (P i) := by
  simp only [jetPolynomialProduct, map_prod, eval_rename, jetAt_includeVariable]

theorem eval_jetPolynomialProduct_jetAt_ne_zero_iff
    (P : (i : ι) → MvPolynomial (JetVariable n q (s i)) ℝ) (h : ∀ i, s i ≤ S)
    (f : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) :
    eval (Function.uncurry (jetAt S f x)) (jetPolynomialProduct P h) ≠ 0 ↔
      ∀ i, eval (Function.uncurry (jetAt (s i) f x)) (P i) ≠ 0 := by
  simp [eval_jetPolynomialProduct_jetAt, Finset.prod_ne_zero_iff]

/-- A single nonzero polynomial on the maximum jet order imposes all the
original nonvanishing conditions. Each factor can have a different witness. -/
theorem exists_commonOrder_goodPolynomial
    (P : (i : ι) → MvPolynomial (JetVariable n q (s i)) ℝ) (hP : ∀ i, P i ≠ 0) :
    ∃ R : MvPolynomial (JetVariable n q (Finset.univ.sup s)) ℝ, R ≠ 0 ∧
      ∀ (f : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ),
        eval (Function.uncurry (jetAt (Finset.univ.sup s) f x)) R ≠ 0 ↔
          ∀ i, eval (Function.uncurry (jetAt (s i) f x)) (P i) ≠ 0 := by
  let h (i : ι) : s i ≤ Finset.univ.sup s := Finset.le_sup (Finset.mem_univ i)
  exact ⟨jetPolynomialProduct P h, (jetPolynomialProduct_ne_zero_iff P h).mpr hP,
    eval_jetPolynomialProduct_jetAt_ne_zero_iff P h⟩

/-- The simultaneous good locus is open in a smooth coordinate domain. -/
theorem isOpen_simultaneous_jetPolynomial_locus
    (P : (i : ι) → MvPolynomial (JetVariable n q (s i)) ℝ)
    {f : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) :
    IsOpen (U ∩ {x | ∀ i, eval (Function.uncurry (jetAt (s i) f x)) (P i) ≠ 0}) := by
  let h (i : ι) : s i ≤ Finset.univ.sup s := Finset.le_sup (Finset.mem_univ i)
  have he := (Exceptional.contDiffOn_eval_jetAt hU hf (jetPolynomialProduct P h)).continuousOn
  have ho := he.isOpen_inter_preimage hU (isOpen_ne (x := (0 : ℝ)))
  simpa only [preimage_ofPred_eq, eval_jetPolynomialProduct_jetAt_ne_zero_iff] using ho

/-- At a good point the original tests all stay nonzero on one neighborhood
contained in the open coordinate domain, even for maps only smooth there. -/
theorem eventually_simultaneous_good_of_jetPolynomialProduct
    (P : (i : ι) → MvPolynomial (JetVariable n q (s i)) ℝ) (h : ∀ i, s i ≤ S)
    {f : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hgood : eval (Function.uncurry (jetAt S f x)) (jetPolynomialProduct P h) ≠ 0) :
    ∀ᶠ y in 𝓝 x, y ∈ U ∧ ∀ i, eval (Function.uncurry (jetAt (s i) f y)) (P i) ≠ 0 :=
  (isOpen_simultaneous_jetPolynomial_locus P hU hf).mem_nhds
    ⟨hx, (eval_jetPolynomialProduct_jetAt_ne_zero_iff P h f x).mp hgood⟩

end GenericRigidity.Jets
