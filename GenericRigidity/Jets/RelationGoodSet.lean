module

public import GenericRigidity.Jets.OrderZero
public import Mathlib.Topology.Algebra.MvPolynomial

public section

namespace GenericRigidity.Jets

open MvPolynomial

/-- A nonzero real polynomial in finitely many variables is nonzero on an
open dense subset of its coordinate space. -/
theorem isOpen_dense_eval_ne_zero {ι : Type} [Fintype ι]
    (P : MvPolynomial ι ℝ) (hP : P ≠ 0) :
    IsOpen {x | eval x P ≠ 0} ∧ Dense {x | eval x P ≠ 0} := by
  refine ⟨isOpen_ne_fun P.continuous_eval continuous_const, dense_iff_inter_open.mpr ?_⟩
  intro U hU hne
  by_contra h
  apply hP
  apply eq_zero_of_eval_on_open P hU hne
  intro x hx
  by_contra hpx
  exact h ⟨x, hx, hpx⟩

/-- The same nonvanishing statement in the curried ordinary jet coordinates. -/
theorem isOpen_dense_ordinaryJet_eval_ne_zero {n N s : ℕ}
    (P : MvPolynomial (JetVariable n N s) ℝ) (hP : P ≠ 0) :
    IsOpen {u : OrdinaryJet n N s | eval (Function.uncurry u) P ≠ 0} ∧
      Dense {u : OrdinaryJet n N s | eval (Function.uncurry u) P ≠ 0} := by
  let e : OrdinaryJet n N s ≃ₜ (JetVariable n N s → ℝ) := Homeomorph.piCurry.symm
  obtain ⟨ho, hd⟩ := isOpen_dense_eval_ne_zero P hP
  exact ⟨ho.preimage e.continuous, hd.preimage e.isOpenMap⟩

/-- Restrict the derivative table of a jet to the given lower order. -/
@[expose] def restrictOrdinaryJet {n N s t : ℕ} (h : s ≤ t)
    (u : OrdinaryJet n N t) : OrdinaryJet n N s :=
  fun a β => u a ⟨β.val, β.property.trans h⟩

private def widenJetVariable {n N s t : ℕ} (h : s ≤ t)
    (z : JetVariable n N s) : JetVariable n N t :=
  (z.1, ⟨z.2.val, z.2.property.trans h⟩)

private theorem widenJetVariable_injective {n N s t : ℕ} (h : s ≤ t) :
    Function.Injective (widenJetVariable (n := n) (N := N) h) := by
  intro i j hij
  have h₁ := congrArg Prod.fst hij
  have h₂ := congrArg (fun z => z.2.val) hij
  exact Prod.ext h₁ (Subtype.ext h₂)

private theorem rename_widenJetVariable_ne_zero {n N s t : ℕ} (h : s ≤ t)
    (P : MvPolynomial (JetVariable n N s) ℝ) (hP : P ≠ 0) :
    rename (widenJetVariable h) P ≠ 0 := by
  intro hz
  exact hP (rename_injective _ (widenJetVariable_injective h) (hz.trans (map_zero _).symm))

private theorem eval_rename_widenJetVariable {n N s t : ℕ} (h : s ≤ t)
    (u : OrdinaryJet n N t) (P : MvPolynomial (JetVariable n N s) ℝ) :
    eval (Function.uncurry u) (rename (widenJetVariable h) P) =
      eval (Function.uncurry (restrictOrdinaryJet h u)) P := by
  rw [eval_rename]
  rfl

/-- Increasing the jet order preserves openness and density of the
nonvanishing condition on the original coordinates. -/
theorem isOpen_dense_restrictOrdinaryJet_eval_ne_zero {n N s t : ℕ} (h : s ≤ t)
    (P : MvPolynomial (JetVariable n N s) ℝ) (hP : P ≠ 0) :
    IsOpen {u : OrdinaryJet n N t | eval (Function.uncurry (restrictOrdinaryJet h u)) P ≠ 0} ∧
      Dense {u : OrdinaryJet n N t | eval (Function.uncurry (restrictOrdinaryJet h u)) P ≠ 0} := by
  simpa only [eval_rename_widenJetVariable] using
    isOpen_dense_ordinaryJet_eval_ne_zero _ (rename_widenJetVariable_ne_zero h P hP)

/-- The pullback of a surviving metric partial derivative gives an open dense
nonvanishing condition, at its own jet order and at every higher order. -/
theorem isOpen_dense_metricJet_pderiv_ne_zero {n N s t : ℕ}
    (h : s+1 ≤ t) (P : MvPolynomial (MetricVariable n s) ℝ) (i : MetricVariable n s)
    (hp : aeval (metricJetFamily (n := n) N s) (pderiv i P) ≠ 0) :
    IsOpen {u : OrdinaryJet n N t | eval
      (fun z => eval (Function.uncurry (restrictOrdinaryJet h u))
        (metricJetFamily (n := n) N s z)) (pderiv i P) ≠ 0} ∧
    Dense {u : OrdinaryJet n N t | eval
      (fun z => eval (Function.uncurry (restrictOrdinaryJet h u))
        (metricJetFamily (n := n) N s z)) (pderiv i P) ≠ 0} := by
  have he (u : OrdinaryJet n N t) :
      eval (Function.uncurry (restrictOrdinaryJet h u))
          (aeval (metricJetFamily (n := n) N s) (pderiv i P)) =
        eval (fun z => eval (Function.uncurry (restrictOrdinaryJet h u))
          (metricJetFamily (n := n) N s z)) (pderiv i P) := by
    simp only [← aeval_eq_eval, comp_aeval_apply]
  simpa only [he] using isOpen_dense_restrictOrdinaryJet_eval_ne_zero h _ hp

/-- A finite family of polynomial jet conditions can be imposed by one
nonzero polynomial on any jet order that contains them all. -/
theorem exists_common_jet_nonvanishing_polynomial {n N t : ℕ} {ι : Type} [Fintype ι]
    (s : ι → ℕ) (h : ∀ i, s i ≤ t)
    (P : (i : ι) → MvPolynomial (JetVariable n N (s i)) ℝ) (hP : ∀ i, P i ≠ 0) :
    ∃ R : MvPolynomial (JetVariable n N t) ℝ, R ≠ 0 ∧
      ∀ u : OrdinaryJet n N t, eval (Function.uncurry u) R ≠ 0 ↔
        ∀ i, eval (Function.uncurry (restrictOrdinaryJet (h i) u)) (P i) ≠ 0 := by
  classical
  let Q (i : ι) := rename (widenJetVariable (h i)) (P i)
  refine ⟨∏ i, Q i, Finset.prod_ne_zero_iff.mpr
    (fun i _ => rename_widenJetVariable_ne_zero (h i) (P i) (hP i)), ?_⟩
  intro u
  simp [Q, map_prod, Finset.prod_ne_zero_iff, eval_rename_widenJetVariable]

end GenericRigidity.Jets

