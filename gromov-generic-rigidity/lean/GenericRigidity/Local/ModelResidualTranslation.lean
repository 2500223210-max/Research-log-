module

public import GenericRigidity.Local.TruncatedRowEquivalence
public import GenericRigidity.Algebra.FiniteJetKernel

/-! # Comparing the absolute graph equations with centered Taylor equations

The published finite graph kernel uses absolute graph coordinates and a marked point c.
Polynomial prolongation uses displacement variables. The translation sends each position
to X_i + c_i and commutes with the ordinary partials. The resulting weighted matrix rows
are identified with the existing finite graph operator.
-/

@[expose] public noncomputable section

namespace GenericRigidity.LocalRigidity

open MvPolynomial Matrix GenericRigidity.Jets.Ordinary
namespace GraphRows

open GenericRigidity.Algebra.ScalarModel

variable {k : ℕ} {ι : Type*}

/-- Original graph polynomials expressed in displacement variables about c. -/
def centerGraphPolynomial (c : Fin (k+2) → ℝ) :
    Poly k →ₐ[ℝ] MvPolynomial (Fin (k+2)) ℝ :=
  (translatePolynomial c).comp (renameEquiv ℝ (graphCoordinates k)).toAlgHom

/-- Absolute value of a graph coordinate as a polynomial in displacement. -/
def position (c : Fin (k+2) → ℝ) (v : Var k) : MvPolynomial (Fin (k+2)) ℝ :=
  X (graphCoordinates k v) + C (c (graphCoordinates k v))

@[simp] theorem centerGraphPolynomial_X (c : Fin (k+2) → ℝ) (v : Var k) :
    centerGraphPolynomial c (X v) = position c v := by
  simp [centerGraphPolynomial, position, translatePolynomial, renameEquiv_apply]

private theorem pderiv_translate {n : ℕ} (c : Fin n → ℝ) (i : Fin n) (p : MvPolynomial (Fin n) ℝ) :
    pderiv i (translatePolynomial c p) = translatePolynomial c (pderiv i p) := by
  induction p using MvPolynomial.induction_on with
  | C a => simp [translatePolynomial]
  | add p q hp hq => simp [hp, hq]
  | mul_X p j h =>
    unfold translatePolynomial at h
    by_cases e : i = j
    · subst j
      simp [h, translatePolynomial]
    · simp [h, translatePolynomial, Ne.symm e]

/-- Translation and renaming intertwine the original graph partial with the
corresponding physical-coordinate derivative. -/
theorem centerGraphPolynomial_pderiv (c : Fin (k+2) → ℝ) (v : Var k) (p : Poly k) :
    centerGraphPolynomial c (pderiv v p) =
      pderiv (graphCoordinates k v) (centerGraphPolynomial c p) := by
  change translatePolynomial c (rename (graphCoordinates k) (pderiv v p)) =
    pderiv _ (translatePolynomial c (rename (graphCoordinates k) p))
  rw [pderiv_translate, pderiv_rename (graphCoordinates k).injective]

/-- The existing absolute-coordinate scalar representative turns back into its
original centered Taylor polynomial. -/
theorem centerGraphPolynomial_representative {D : ℕ} (c : Fin (k+2) → ℝ)
    (J : OrdinaryJet (k+2) 1 D) :
    centerGraphPolynomial c (graphJetRepresentative k D c J) = taylorPolynomial J 0 := by
  change translatePolynomial c
    (renameEquiv ℝ (graphCoordinates k) (renameEquiv ℝ (graphCoordinates k).symm
      (translatePolynomial (-c) (taylorPolynomial J 0)))) = _
  rw [show renameEquiv ℝ (graphCoordinates k).symm = (renameEquiv ℝ (graphCoordinates k)).symm by rfl,
    AlgEquiv.apply_symm_apply]
  simpa using translatePolynomial_cancel (taylorPolynomial J 0) (-c)

/-- Ordinary partials at zero after translation are the absolute graph partials at c. -/
theorem partialWord_centerGraphPolynomial (c : Fin (k+2) → ℝ) (w : List (Fin (k+2))) (p : Poly k) :
    partialWord w (fun z ↦ eval z (centerGraphPolynomial c p)) 0 =
      partialWord w (fun z ↦ eval z (renameEquiv ℝ (graphCoordinates k) p)) c := by
  let f := fun z ↦ eval z (renameEquiv ℝ (graphCoordinates k) p)
  have h z : eval z (centerGraphPolynomial c p) = f (z - (-c)) := by
    simp [f, centerGraphPolynomial, eval_translatePolynomial]
  simp only [h, partialWord_translate, zero_sub, neg_neg]
  rfl

/-- The graph scalar equations have one diagonal row for each coordinate and one
additional weighted row. -/
abbrev Equation (k : ℕ) := Var k ⊕ Unit

/-- A selected physical mixed entry may use either ordering of the two directions. -/
def PicksMixedRows (rows : ι → DerivativeRow (k+2)) (pick : Var k → Var k → ι) : Prop :=
  ∀ v w, rows (pick v w) = Sum.inr (graphCoordinates k w, graphCoordinates k v) ∨
    rows (pick v w) = Sum.inr (graphCoordinates k v, graphCoordinates k w)

private theorem applyDerivativeRow_pick {rows : ι → DerivativeRow (k+2)}
    {pick : Var k → Var k → ι} (hp : PicksMixedRows rows pick) (v w : Var k)
    (p : MvPolynomial (Fin (k+2)) ℝ) :
    applyDerivativeRow (rows (pick v w)) p =
      pderiv (graphCoordinates k v) (pderiv (graphCoordinates k w) p) := by
  rcases hp v w with h|h
  · rw [h]; rfl
  · rw [h]; exact pderiv_comm _ _ _

/-- The row operation matching the graph's mixed term X_v X_w ∂_v∂_w. -/
def mixedRow (c : Fin (k+2) → ℝ) (pick : Var k → Var k → ι) (v w : Var k) :
    (ι → MvPolynomial (Fin (k+2)) ℝ) →ₗ[MvPolynomial (Fin (k+2)) ℝ] MvPolynomial (Fin (k+2)) ℝ :=
  (position c v * position c w) • LinearMap.proj (pick v w)

/-- Centered diagonal and weighted equations applied to a vector of derivative rows.
The horizontal sum uses precisely the ordered pairs appearing in ScalarModel.L. -/
def equationMap (c : Fin (k+2) → ℝ) (pick : Var k → Var k → ι) :
    (ι → MvPolynomial (Fin (k+2)) ℝ) →ₗ[MvPolynomial (Fin (k+2)) ℝ]
      Equation k → MvPolynomial (Fin (k+2)) ℝ :=
  LinearMap.pi <| Sum.elim (fun v ↦ LinearMap.proj (pick v v)) (fun _ : Unit ↦
    (∑ i : Fin k, ∑ j ∈ Finset.univ.erase i, mixedRow c pick (x i) (x j)) -
      (∑ i : Fin k, mixedRow c pick A (x i)) + mixedRow c pick A B)

/-- The matrix of those concrete polynomial-coefficient equations. -/
def modelEquationMatrix [Fintype ι] [DecidableEq ι] (c : Fin (k+2) → ℝ)
    (pick : Var k → Var k → ι) : Matrix (Equation k) ι (MvPolynomial (Fin (k+2)) ℝ) :=
  (equationMap c pick).toMatrix'

private theorem mixedRow_apply_centered (c : Fin (k+2) → ℝ) {rows : ι → DerivativeRow (k+2)}
    {pick : Var k → Var k → ι} (hp : PicksMixedRows rows pick) (v w : Var k) (p : Poly k) :
    mixedRow c pick v w (fun i ↦ applyDerivativeRow (rows i) (centerGraphPolynomial c p)) =
      centerGraphPolynomial c (mixed v w p) := by
  simp [mixedRow, mixed, applyDerivativeRow_pick hp, centerGraphPolynomial_pderiv]

/-- Applying the centered row matrix to derivatives of an absolute graph polynomial
returns the translated original diagonal and weighted differential polynomials. -/
theorem modelEquationMatrix_mulVec [Fintype ι] [DecidableEq ι] (c : Fin (k+2) → ℝ)
    (rows : ι → DerivativeRow (k+2)) (pick : Var k → Var k → ι) (hp : PicksMixedRows rows pick)
    (p : Poly k) :
    modelEquationMatrix c pick *ᵥ (fun i ↦ applyDerivativeRow (rows i) (centerGraphPolynomial c p)) =
      Sum.elim (fun v ↦ centerGraphPolynomial c (pderiv v (pderiv v p)))
        (fun _ : Unit ↦ centerGraphPolynomial c (L p)) := by
  rw [modelEquationMatrix, LinearMap.toMatrix'_mulVec]
  funext eqn
  cases eqn with
  | inl v => simpa [equationMap, centerGraphPolynomial_pderiv] using
      applyDerivativeRow_pick hp v v (centerGraphPolynomial c p)
  | inr u =>
    cases u
    simp [equationMap, L, mixedRow_apply_centered c hp]

/-- The two blocks of the existing finite graph operator are the same genuine tests
as derivatives at zero of the centered model-row polynomials. -/
theorem finiteGraphResidual_eq_centered_rows [Fintype ι] [DecidableEq ι] (c : Fin (k+2) → ℝ)
    (rows : ι → DerivativeRow (k+2)) (pick : Var k → Var k → ι) (hp : PicksMixedRows rows pick)
    (J : OrdinaryJet (k+2) 1 (k+4)) :
    let Y := fun i ↦ applyDerivativeRow (rows i) (taylorPolynomial J 0)
    let test := fun e (β : MultiIndex (k+2) (k+2)) ↦ partialWord (directions β)
      (fun z ↦ eval z ((modelEquationMatrix c pick *ᵥ Y) e)) 0
    finiteGraphResidual k c J = (fun v β ↦ test (Sum.inl v) β, fun β ↦ test (Sum.inr ()) β) := by
  dsimp only
  rw [finiteGraphResidual_apply]
  let p := graphJetRepresentative k (k+4) c J
  have h := modelEquationMatrix_mulVec c rows pick hp p
  rw [centerGraphPolynomial_representative] at h
  rw [h]
  apply Prod.ext
  · exact _root_.funext fun v ↦ _root_.funext fun β ↦ (partialWord_centerGraphPolynomial c _ _).symm
  · exact _root_.funext fun β ↦ (partialWord_centerGraphPolynomial c _ _).symm

/-- Actual ordinary target coordinates of a tuple of absolute graph polynomials,
taken at the marked point. -/
def modelParameterJet {q : ℕ} (D : ℕ) (c : Fin (k+2) → ℝ) (f : Fin q → Poly k) :
    JetParameter (k+2) q D → ℝ :=
  fun a ↦ polynomialJet (renameEquiv ℝ (graphCoordinates k) (f a.1)) D c 0 a.2

/-- Taylor realization of these parameter jets is translation of the original tuple,
provided its component degrees fit into D. -/
theorem taylor_modelParameterJet {q D : ℕ} (c : Fin (k+2) → ℝ) (f : Fin q → Poly k)
    (hf : ∀ a, (f a).totalDegree ≤ D) (a : Fin q) :
    taylorPolynomial (fun b γ ↦ modelParameterJet D c f (b,γ)) a =
      centerGraphPolynomial c (f a) := by
  let p := renameEquiv ℝ (graphCoordinates k) (f a)
  have hd : p.totalDegree ≤ D := by
    unfold p
    rw [totalDegree_renameEquiv]
    exact hf a
  have h := congrArg (translatePolynomial c) (reconstruct_polynomial p D c hd)
  have hcancel (u : MvPolynomial (Fin (k+2)) ℝ) :
      translatePolynomial c (translatePolynomial (-c) u) = u := by
    simpa using translatePolynomial_cancel u (-c)
  rw [hcancel] at h
  exact h

/-- The alternate model equations annihilate the actual Taylor derivative columns of a
tuple of graph solutions; this is an identity of spatial polynomials. -/
theorem modelEquationMatrix_annihilates {q D : ℕ} [Fintype ι] [DecidableEq ι]
    (c : Fin (k+2) → ℝ) (rows : ι → DerivativeRow (k+2)) (pick : Var k → Var k → ι)
    (hp : PicksMixedRows rows pick) (f : Fin q → Poly k)
    (hf : ∀ a, (f a).totalDegree ≤ D) (hsolve : ∀ a, f a ∈ solutionSpace k) :
    modelEquationMatrix c pick * spatialRows rows
      (taylorPolynomial (fun a γ ↦ modelParameterJet D c f (a,γ))) = 0 := by
  apply Matrix.ext
  intro e a
  change (modelEquationMatrix c pick *ᵥ
    (fun i ↦ applyDerivativeRow (rows i) (taylorPolynomial _ a))) e = 0
  rw [taylor_modelParameterJet c f hf, modelEquationMatrix_mulVec c rows pick hp]
  obtain ⟨hdiag, hw⟩ := (mem_solutionSpace (f a)).mp (hsolve a)
  cases e with
  | inl v => simp [hdiag v]
  | inr u => simp [hw]

/-- The actual matrix kernel at a graph-solution parameter jet coincides, after packing
the scalar jet as a one-component jet, with the existing finite graph kernel. -/
theorem mem_prolongation_ker_iff_finiteGraphKernel {q : ℕ} (c : Fin (k+2) → ℝ)
    (rows : Fin q ⊕ Equation k → DerivativeRow (k+2))
    (pick : Var k → Var k → Fin q ⊕ Equation k) (hp : PicksMixedRows rows pick)
    (f : Fin q → Poly k) (hf : ∀ a, (f a).totalDegree ≤ k+4)
    (hsolve : ∀ a, f a ∈ solutionSpace k)
    (hpivot : eval (modelParameterJet (k+4) c f) (pivotJetPolynomial (k+4) rows) ≠ 0)
    (hind : LinearIndependent ℝ ((modelEquationMatrix c pick).map (eval 0)).row)
    (u : MultiIndex (k+2) (k+4) → ℝ) :
    u ∈ (evalMatrix (polynomialProlongation (k+2) rows) (modelParameterJet (k+4) c f)).mulVecLin.ker ↔
      (fun _ : Fin 1 ↦ u) ∈ (finiteGraphResidual k c).ker := by
  let T := modelEquationMatrix c pick
  let left := T.submatrix id Sum.inl
  let right := T.submatrix id Sum.inr
  have he : Matrix.fromCols left right = T := by
    apply Matrix.ext; intro i j; cases j <;> rfl
  have hv := modelEquationMatrix_annihilates c rows pick hp f hf hsolve
  have ht := mem_polynomialProlongation_ker_iff_model_rows rows (modelParameterJet (k+4) c f)
    left right hpivot (he ▸ hv) (he ▸ hind) u
  rw [he] at ht
  rw [ht, LinearMap.mem_ker, finiteGraphResidual_eq_centered_rows c rows pick hp]
  constructor
  · intro h
    exact Prod.ext (_root_.funext fun v ↦ _root_.funext fun β ↦ h (Sum.inl v) β)
      (_root_.funext fun β ↦ h (Sum.inr ()) β)
  · intro h e β
    cases e with
    | inl v => exact congrFun (congrFun (congrArg Prod.fst h) v) β
    | inr u => cases u; exact congrFun (congrArg Prod.snd h) β

/-- The existing graph nullity computes the nullity of the explicitly prolonged matrix
at a model jet satisfying the proved row comparison. -/
theorem finrank_prolongation_model_kernel {q : ℕ} (c : Fin (k+2) → ℝ)
    (rows : Fin q ⊕ Equation k → DerivativeRow (k+2))
    (pick : Var k → Var k → Fin q ⊕ Equation k) (hp : PicksMixedRows rows pick)
    (f : Fin q → Poly k) (hf : ∀ a, (f a).totalDegree ≤ k+4)
    (hsolve : ∀ a, f a ∈ solutionSpace k)
    (hpivot : eval (modelParameterJet (k+4) c f) (pivotJetPolynomial (k+4) rows) ≠ 0)
    (hind : LinearIndependent ℝ ((modelEquationMatrix c pick).map (eval 0)).row) :
    Module.finrank ℝ (evalMatrix (polynomialProlongation (k+2) rows)
      (modelParameterJet (k+4) c f)).mulVecLin.ker = (k+2)*(k+3)/2 := by
  let K := (evalMatrix (polynomialProlongation (k+2) rows) (modelParameterJet (k+4) c f)).mulVecLin.ker
  have h := mem_prolongation_ker_iff_finiteGraphKernel c rows pick hp f hf hsolve hpivot hind
  let e : K ≃ₗ[ℝ] (finiteGraphResidual k c).ker :=
    { toFun := fun u ↦ ⟨fun _ ↦ u.val, (h _).mp u.property⟩
      invFun := fun J ↦ ⟨J.val 0, (h _).mpr (by
        have hj : (fun _ : Fin 1 ↦ J.val 0) = J.val := by
          funext a; exact congrArg J.val (Subsingleton.elim _ _)
        rw [hj]; exact J.property)⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun J ↦ Subtype.ext (_root_.funext fun a ↦ congrArg J.val (Subsingleton.elim _ a))
      map_add' := fun _ _ ↦ rfl
      map_smul' := fun _ _ ↦ rfl }
  exact e.finrank_eq.trans (finrank_finiteGraphKernel k c)

/-- Sharing a selected physical slot forces equality of the unordered graph pairs.
Distinct ordered requests for the transpose pair may use different slots. -/
theorem PicksMixedRows.pair_eq_of_pick_eq {rows : ι → DerivativeRow (k+2)}
    {pick : Var k → Var k → ι} (h : PicksMixedRows rows pick) {v w a b : Var k}
    (he : pick v w = pick a b) : (v = a ∧ w = b) ∨ (v = b ∧ w = a) := by
  have h1 := h v w
  rw [he] at h1
  have h2 := h a b
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2 <;>
    have he := Sum.inr.inj (h1.symm.trans h2) <;>
    simp only [Prod.mk.injEq, Equiv.apply_eq_iff_eq] at he <;> tauto

/-- The columns used as the model-equation pivot: all diagonal entries and the AB entry. -/
def equationPivot (pick : Var k → Var k → ι) : Equation k → ι :=
  Sum.elim (fun v ↦ pick v v) (fun _ : Unit ↦ pick A B)

theorem PicksMixedRows.equationPivot_injective {rows : ι → DerivativeRow (k+2)}
    {pick : Var k → Var k → ι} (h : PicksMixedRows rows pick) : Function.Injective (equationPivot pick) := by
  rintro (v|u) (w|u') he
  · rcases h.pair_eq_of_pick_eq he with ⟨e,_⟩|⟨e,_⟩ <;> rw [e]
  · rcases h.pair_eq_of_pick_eq he with ⟨e,f⟩|⟨e,f⟩ <;> simpa [A,B] using e.symm.trans f
  · rcases h.pair_eq_of_pick_eq he with ⟨e,f⟩|⟨e,f⟩ <;> simpa [A,B] using e.trans f.symm
  · congr 1

private theorem mixedRow_on_single [DecidableEq ι] (c : Fin (k+2) → ℝ) (pick : Var k → Var k → ι)
    (v w : Var k) (j : ι) :
    mixedRow c pick v w (Pi.single j 1) =
      if j = pick v w then position c v * position c w else 0 := by
  by_cases e : j = pick v w <;> simp [mixedRow, e]

/-- At the all-ones center the selected diagonal and AB columns form the identity.
The empty horizontal index type k=0 is covered by the same finite sums. -/
theorem modelEquationMatrix_pivot_at_one [Fintype ι] [DecidableEq ι]
    (rows : ι → DerivativeRow (k+2)) (pick : Var k → Var k → ι) (hp : PicksMixedRows rows pick) :
    ((modelEquationMatrix (fun _ ↦ 1) pick).map (eval 0)).submatrix id (equationPivot pick) = 1 := by
  classical
  have hdd (v w : Var k) : pick v v = pick w w ↔ v = w := by
    refine ⟨fun h ↦ ?_, fun e ↦ e ▸ rfl⟩
    rcases hp.pair_eq_of_pick_eq h with h|h <;> exact h.1
  have hdm (v a b : Var k) (h : a ≠ b) : pick v v ≠ pick a b := by
    intro e
    rcases hp.pair_eq_of_pick_eq e with ⟨f,g⟩|⟨f,g⟩ <;> grind
  have hm (a b : Var k) (h₁ : a ≠ A ∨ b ≠ B) (h₂ : a ≠ B ∨ b ≠ A) :
      pick A B ≠ pick a b := by
    intro e
    rcases hp.pair_eq_of_pick_eq e with ⟨f,g⟩|⟨f,g⟩ <;> grind
  have entry (u : Unit) (j : ι) : modelEquationMatrix (fun _ ↦ 1) pick (.inr u) j =
      (∑ i : Fin k, ∑ b ∈ Finset.univ.erase i, mixedRow (fun _ ↦ 1) pick (x i) (x b) (Pi.single j 1)) -
        (∑ i : Fin k, mixedRow (fun _ ↦ 1) pick A (x i) (Pi.single j 1)) +
          mixedRow (fun _ ↦ 1) pick A B (Pi.single j 1) := by
    simp only [modelEquationMatrix, LinearMap.toMatrix'_apply, equationMap, LinearMap.pi_apply,
      Sum.elim_inr, LinearMap.add_apply, LinearMap.sub_apply, LinearMap.sum_apply]
  apply Matrix.ext
  rintro (v|u) (w|u')
  · simp [modelEquationMatrix, submatrix_apply, equationPivot, LinearMap.toMatrix'_apply,
      equationMap, Pi.single_apply, hdd, Matrix.one_apply]
  · simp [modelEquationMatrix, submatrix_apply, equationPivot, LinearMap.toMatrix'_apply,
      equationMap, hdm v A B (by simp [A,B])]
  · have hh (i j : Fin k) (h : j ∈ Finset.univ.erase i) :
        mixedRow (fun _ ↦ 1) pick (x i) (x j) (Pi.single (pick w w) 1) = 0 := by
      rw [mixedRow_on_single, ite_eq_right]
      apply hdm
      intro e
      exact (Finset.mem_erase.mp h).1 (Sum.inl.inj e).symm
    have ha (i : Fin k) :
        mixedRow (fun _ ↦ 1) pick A (x i) (Pi.single (pick w w) 1) = 0 := by
      rw [mixedRow_on_single, ite_eq_right (hdm _ _ _ (by simp [A,x]))]
    have hb : mixedRow (fun _ ↦ 1) pick A B (Pi.single (pick w w) 1) = 0 := by
      rw [mixedRow_on_single, ite_eq_right (hdm _ _ _ (by simp [A,B]))]
    have hz (i : Fin k) : (∑ j ∈ Finset.univ.erase i,
        mixedRow (fun _ ↦ 1) pick (x i) (x j) (Pi.single (pick w w) 1)) = 0 :=
      Finset.sum_eq_zero (hh i)
    change eval 0 (modelEquationMatrix (fun _ ↦ 1) pick (.inr u) (pick w w)) = 0
    rw [entry]
    simp only [hz, ha, hb, Finset.sum_const_zero, sub_zero, add_zero, map_zero]
  · have hh (i j : Fin k) :
        mixedRow (fun _ ↦ 1) pick (x i) (x j) (Pi.single (pick A B) 1) = 0 := by
      rw [mixedRow_on_single, ite_eq_right]
      exact hm _ _ (Or.inl (by simp [A,x])) (Or.inl (by simp [B,x]))
    have ha (i : Fin k) :
        mixedRow (fun _ ↦ 1) pick A (x i) (Pi.single (pick A B) 1) = 0 := by
      rw [mixedRow_on_single, ite_eq_right]
      exact hm _ _ (Or.inr (by simp [B,x])) (Or.inl (by simp [A,B]))
    have hb : eval (0 : Fin (k+2) → ℝ)
        (mixedRow (fun _ ↦ 1) pick A B (Pi.single (pick A B) 1)) = 1 := by
      simp [mixedRow_on_single, position]
    cases u; cases u'
    change eval 0 (modelEquationMatrix (fun _ ↦ 1) pick (.inr ()) (pick A B)) = 1
    rw [entry]
    simpa only [hh, ha, Finset.sum_const_zero, sub_zero, zero_add] using hb

/-- Independence of the actual model equations follows from their identity minor. -/
theorem modelEquationMatrix_rows_independent_at_one [Fintype ι] [DecidableEq ι]
    (rows : ι → DerivativeRow (k+2)) (pick : Var k → Var k → ι) (hp : PicksMixedRows rows pick) :
    LinearIndependent ℝ ((modelEquationMatrix (fun _ ↦ 1) pick).map (eval 0)).row := by
  let T := (modelEquationMatrix (fun _ ↦ 1) pick).map (eval 0)
  have hminor := modelEquationMatrix_pivot_at_one rows pick hp
  rw [Fintype.linearIndependent_iff]
  intro a ha e
  have hv := congrFun ha (equationPivot pick e)
  have h (v : Equation k) : T v (equationPivot pick e) = (1 : Matrix (Equation k) (Equation k) ℝ) v e :=
    congrFun (congrFun hminor v) e
  change (∑ v, a v • T.row v) (equationPivot pick e) = 0 at hv
  simpa [Finset.sum_apply, Pi.smul_apply, Matrix.row, h, Matrix.one_apply] using hv


/-- On the all-ones graph chart, a solution tuple with an invertible derivative pivot
gives a nonempty polynomial exactness locus in the full parameter jet space. The graph
nullity, membership, independence, and row change are derived internally. -/
theorem exists_prolongation_kernel_locus_at_graph_model {q : ℕ}
    (rows : Fin q ⊕ Equation k → DerivativeRow (k+2))
    (pick : Var k → Var k → Fin q ⊕ Equation k) (hp : PicksMixedRows rows pick)
    (f : Fin q → Poly k) (hsolve : ∀ a, f a ∈ solutionSpace k)
    (hpivot : eval (modelParameterJet (k+4) (fun _ ↦ 1) f) (pivotJetPolynomial (k+4) rows) ≠ 0)
    (hcard : (k+2)*(k+3)/2 = q+1) :
    ∃ P : MvPolynomial (JetParameter (k+2) q (k+4)) ℝ, P ≠ 0 ∧
      eval (modelParameterJet (k+4) (fun _ ↦ 1) f) P ≠ 0 ∧
      ∀ J, eval J P ≠ 0 → eval J (pivotJetPolynomial (k+4) rows) ≠ 0 ∧
        (evalMatrix (polynomialProlongation (k+2) rows) J).mulVecLin.ker =
          Submodule.span ℝ (Set.range (affineScalarJets J)) := by
  apply exists_prolongation_locus_of_model_nullity rows _ hpivot
  rw [finrank_prolongation_model_kernel _ rows pick hp f (fun a ↦ degree_solution_le ⟨f a, hsolve a⟩)
    hsolve hpivot (modelEquationMatrix_rows_independent_at_one rows pick hp), hcard]

end GraphRows
end GenericRigidity.LocalRigidity
