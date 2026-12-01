module

public import GenericRigidity.Local.ModelPivot
public import GenericRigidity.Local.JetCoordinateEquiv
public import GenericRigidity.Local.OrdinaryToWord
public import GenericRigidity.Jets.PolynomialDetermination

/-! # The finite scalar-kernel chart in primary ordinary jet coordinates -/

@[expose] public noncomputable section

namespace GenericRigidity.LocalRigidity

open MvPolynomial Matrix Submodule
open scoped ContDiff

variable {d q D s : ℕ} {t : Type*} [Fintype t] [DecidableEq t]

/-- Primary parameters use bounded Finsupp indices for the differentiations. -/
abbrev PrimaryParameter (d q D : ℕ) := Fin q × Jets.JetIndex d D

def parameterIndexEquiv (d q D : ℕ) : JetParameter d q D ≃ PrimaryParameter d q D :=
  (Equiv.refl (Fin q)).prodCongr (ordinaryIndexEquiv d D)

/-- View a primary jet as a specialization of the bounded-function polynomial variables. -/
def boundedParameters (J : Jets.OrdinaryJet d q D) : JetParameter d q D → ℝ :=
  Function.uncurry J ∘ parameterIndexEquiv d q D

/-- Express the same polynomial in the selected primary variables. -/
def primaryPolynomial (P : MvPolynomial (JetParameter d q D) ℝ) :
    MvPolynomial (PrimaryParameter d q D) ℝ := rename (parameterIndexEquiv d q D) P

theorem eval_primaryPolynomial (J : Jets.OrdinaryJet d q D) (P : MvPolynomial (JetParameter d q D) ℝ) :
    eval (Function.uncurry J) (primaryPolynomial P) = eval (boundedParameters J) P :=
  eval_rename _ _ _

/-- Reindex both matrix axes and rename the entries of the concrete prolonged system. -/
def primaryProlongation (s : ℕ) (rows : Fin q ⊕ t → DerivativeRow d) :
    Matrix (t × Jets.JetIndex d s) (Jets.JetIndex d (s+2))
      (MvPolynomial (PrimaryParameter d q (s+2)) ℝ) :=
  ((polynomialProlongation s rows).map primaryPolynomial).submatrix
    (Prod.map id (ordinaryIndexEquiv d s).symm) (ordinaryIndexEquiv d (s+2)).symm

theorem eval_primaryProlongation_mulVec (rows : Fin q ⊕ t → DerivativeRow d)
    (J : Jets.OrdinaryJet d q (s+2)) (u : Jets.JetIndex d (s+2) → ℝ) :
    evalMatrix (primaryProlongation s rows) (Function.uncurry J) *ᵥ u =
      ((evalMatrix (polynomialProlongation s rows) (boundedParameters J)) *ᵥ
        (u ∘ ordinaryIndexEquiv d (s+2))) ∘ Prod.map id (ordinaryIndexEquiv d s).symm := by
  have he : evalMatrix (primaryProlongation s rows) (Function.uncurry J) =
      (evalMatrix (polynomialProlongation s rows) (boundedParameters J)).submatrix
        (Prod.map id (ordinaryIndexEquiv d s).symm) (ordinaryIndexEquiv d (s+2)).symm := by
    ext i a
    exact eval_primaryPolynomial _ _
  rw [he, Matrix.submatrix_mulVec_equiv, Equiv.symm_symm]

/-- The linear equivalence for one scalar jet only changes its multiindex argument. -/
def scalarIndexEquiv (d D : ℕ) :
    (Jets.Ordinary.MultiIndex d D → ℝ) ≃ₗ[ℝ] (Jets.JetIndex d D → ℝ) :=
  LinearEquiv.funCongrLeft ℝ ℝ (ordinaryIndexEquiv d D).symm

private theorem constant_coordinatePartials (l : List (Fin d)) (c : ℝ) :
    Jets.coordinatePartials (fun _ ↦ c) l = fun _ ↦ if l = [] then c else 0 := by
  induction l generalizing c with
  | nil => rfl
  | cons i l ih =>
    change Jets.coordinatePartials (fun x ↦ fderiv ℝ (fun _ : Fin d → ℝ ↦ c) x (Pi.single i 1)) l = _
    have hz : (fun x ↦ fderiv ℝ (fun _ : Fin d → ℝ ↦ c) x (Pi.single i 1)) = fun _ ↦ (0 : ℝ) := by
      funext x
      simp
    rw [hz, ih]
    simp

/-- The distinguished degree-zero generator is the primary jet of the constant one,
independently of the center. -/
theorem scalarIndexEquiv_oneScalarJet (x : Fin d → ℝ) :
    scalarIndexEquiv d D (oneScalarJet d D) = Jets.jetAt D (fun _ ↦ fun _ : Fin 1 ↦ (1 : ℝ)) x 0 := by
  classical
  funext α
  change (Pi.single (M := fun _ : Jets.Ordinary.MultiIndex d D ↦ ℝ) (valueMultiIndex d D) 1) ((ordinaryIndexEquiv d D).symm α) =
    Jets.coordinatePartials (fun _ ↦ (1 : ℝ)) α.val.toMultiset.toList x
  rw [constant_coordinatePartials]
  by_cases ha : α.val = 0
  · have h : (ordinaryIndexEquiv d D).symm α = valueMultiIndex d D := by
      apply Subtype.ext
      funext i
      change α.val i = 0
      simp [ha]
    simp [h, ha]
  · have h : (ordinaryIndexEquiv d D).symm α ≠ valueMultiIndex d D := by
      intro e
      apply ha
      ext i
      exact congrFun (congrArg Subtype.val e) i
    have hlist : α.val.toMultiset.toList ≠ [] := by
      intro e
      have he : α.val.toMultiset = 0 := by simpa using e
      exact ha (by simpa using congrArg Multiset.toFinsupp he)
    simp [Pi.single_eq_of_ne h, hlist]

/-- Reindexing the algebraic generators recovers the constant jet and all component jets. -/
theorem map_affineScalarJets_span (J : Jets.OrdinaryJet d q D) (x : Fin d → ℝ) :
    (span ℝ (Set.range (affineScalarJets (boundedParameters J)))).map
      (scalarIndexEquiv d D).toLinearMap =
      span ℝ (insert (Jets.jetAt D (fun _ ↦ fun _ : Fin 1 ↦ (1 : ℝ)) x 0) (Set.range J)) := by
  rw [Submodule.map_span, ← Set.range_comp]
  congr 1
  have hc (a : Fin q) : scalarIndexEquiv d D (affineScalarJets (boundedParameters J) (some a)) = J a := by
    funext α
    change J a ((ordinaryIndexEquiv d D) ((ordinaryIndexEquiv d D).symm α)) = _
    rw [Equiv.apply_symm_apply]
  ext u
  constructor
  · rintro ⟨a, rfl⟩
    cases a with
    | none => exact Or.inl (scalarIndexEquiv_oneScalarJet x)
    | some a => exact Or.inr ⟨a, (hc a).symm⟩
  · rintro (rfl | ⟨a, rfl⟩)
    · exact ⟨none, scalarIndexEquiv_oneScalarJet x⟩
    · exact ⟨some a, hc a⟩


/-- Transport the entire kernel, since both the residual and the unknown indices are permuted. -/
theorem primaryProlongation_ker (rows : Fin q ⊕ t → DerivativeRow d)
    (J : Jets.OrdinaryJet d q (s+2)) :
    (evalMatrix (primaryProlongation s rows) (Function.uncurry J)).mulVecLin.ker =
    (evalMatrix (polynomialProlongation s rows) (boundedParameters J)).mulVecLin.ker.map
      (scalarIndexEquiv d (s+2)).toLinearMap := by
  ext u
  constructor
  · intro hu
    change _ *ᵥ u = 0 at hu
    rw [eval_primaryProlongation_mulVec] at hu
    refine ⟨u ∘ ordinaryIndexEquiv d (s+2), ?_, ?_⟩
    · change _ *ᵥ _ = 0
      funext ⟨i, β⟩
      simpa only [Function.comp_apply, Prod.map_apply, id_eq, Equiv.symm_apply_apply, Pi.zero_apply]
        using congrFun hu (i, ordinaryIndexEquiv d s β)
    · funext α
      change u ((ordinaryIndexEquiv d (s+2)) ((ordinaryIndexEquiv d (s+2)).symm α)) = _
      rw [Equiv.apply_symm_apply]
  · rintro ⟨v, hv, rfl⟩
    change _ *ᵥ v = 0 at hv
    change _ *ᵥ _ = 0
    rw [eval_primaryProlongation_mulVec]
    have hc : (scalarIndexEquiv d (s+2) v) ∘ ordinaryIndexEquiv d (s+2) = v := by
      funext α
      change v ((ordinaryIndexEquiv d (s+2)).symm ((ordinaryIndexEquiv d (s+2)) α)) = _
      rw [Equiv.symm_apply_apply]
    change (_ *ᵥ ((scalarIndexEquiv d (s+2) v) ∘ ordinaryIndexEquiv d (s+2))) ∘ _ = _
    rw [hc, hv]
    rfl

private theorem eval_taylor_primary_word {m : ℕ} (hm : m ≤ D) (w : Fin m → Fin d)
    {F : (Fin d → ℝ) → Fin q → ℝ} {U : Set (Fin d → ℝ)} (hU : IsOpen U)
    (hF : ContDiffOn ℝ ∞ F U) {x : Fin d → ℝ} (hx : x ∈ U) (a : Fin q) :
    eval 0 (Jets.partials (Jets.taylorPolynomial (Jets.jetAt D F x) a) (List.ofFn w)) =
      iteratedFDeriv ℝ m F x (fun i ↦ Pi.single (w i) (1 : ℝ)) a := by
  let h : Fin (D+1) := ⟨m, by omega⟩
  rw [Jets.partials_taylorPolynomial_at_zero _ _ _ (indexOfBasisWord h w).property]
  have hw := congrFun (congrFun (ordinaryToWord_jetAt_on (D := D) hU hF hx a) h) w
  change Jets.jetAt D F x a (indexOfBasisWord h w) = iteratedFDeriv ℝ m (fun y ↦ F y a) x
    (fun i ↦ Pi.basisFun ℝ (Fin d) (w i)) at hw
  rw [show (⟨_, _⟩ : Jets.JetIndex d D) = indexOfBasisWord h w from rfl, hw]
  let proj := ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin q ↦ ℝ) a
  change iteratedFDeriv ℝ m (proj ∘ F) x _ = _
  rw [proj.iteratedFDeriv_comp_left (hF.contDiffAt (hU.mem_nhds hx)) (by simp)]
  simp [proj]

omit [Fintype t] [DecidableEq t] in
/-- On an actual smooth germ, each selected polynomial derivative entry gives the
corresponding component of the actual first or second Fréchet derivative column. -/
theorem eval_primaryPivot_eq_derivativeColumn_det (rows : Fin q ⊕ t → DerivativeRow d)
    (hD : 2 ≤ D) {F : (Fin d → ℝ) → Fin q → ℝ} {U : Set (Fin d → ℝ)} (hU : IsOpen U)
    (hF : ContDiffOn ℝ ∞ F U) {x : Fin d → ℝ} (hx : x ∈ U) :
    eval (Function.uncurry (Jets.jetAt D F x)) (primaryPolynomial (pivotJetPolynomial D rows)) =
      (Matrix.of fun i a ↦ Globalization.derivativeColumn (fun v ↦ Pi.single v (1 : ℝ))
        F x (rows (.inl i)) a).det := by
  rw [eval_primaryPolynomial, eval_pivotJetPolynomial]
  congr 1
  ext i a
  let J := Jets.jetAt D F x
  have hp : Jets.Ordinary.taylorPolynomial (fun b γ ↦ boundedParameters J (b,γ)) a =
      Jets.taylorPolynomial J a := by
    change Jets.Ordinary.taylorPolynomial ((ordinaryJetEquiv d q D).symm J) a = _
    rw [← taylorPolynomial_ordinaryJetEquiv, (ordinaryJetEquiv d q D).apply_symm_apply]
  change eval 0 (applyDerivativeRow (rows (.inl i)) _) = _
  rw [hp]
  cases he : rows (.inl i) with
  | inl v =>
    have hh := eval_taylor_primary_word (D := D) (by omega : 1 ≤ D) ![v] hU hF hx a
    simpa [applyDerivativeRow, Jets.partials, List.ofFn_succ, Globalization.derivativeColumn,
      Matrix.of_apply, he, iteratedFDeriv_one_apply, J] using hh
  | inr ij =>
    rcases ij with ⟨v,w⟩
    have hh := eval_taylor_primary_word (D := D) hD ![v,w] hU hF hx a
    have heq : (fun i : Fin 2 ↦ Pi.single (![v,w] i) (1 : ℝ)) =
        ![Pi.single v (1 : ℝ), Pi.single w (1 : ℝ)] := by
      funext j
      fin_cases j <;> rfl
    simpa [applyDerivativeRow, Jets.partials, List.ofFn_succ, Globalization.derivativeColumn,
      Matrix.of_apply, he, heq, J] using hh

omit [Fintype t] [DecidableEq t] in
/-- A surviving pivot at the primary jet forces the span of the actual first/second
derivative columns in standard coordinate directions to be the full target. -/
theorem derivativeColumn_span_of_primaryPivot (rows : Fin q ⊕ t → DerivativeRow d)
    (hD : 2 ≤ D) {F : (Fin d → ℝ) → Fin q → ℝ} {U : Set (Fin d → ℝ)} (hU : IsOpen U)
    (hF : ContDiffOn ℝ ∞ F U) {x : Fin d → ℝ} (hx : x ∈ U)
    (hdet : eval (Function.uncurry (Jets.jetAt D F x)) (primaryPolynomial (pivotJetPolynomial D rows)) ≠ 0) :
    span ℝ (Set.range (Globalization.derivativeColumn (fun i ↦ Pi.single i (1 : ℝ)) F x)) = ⊤ := by
  let col := Globalization.derivativeColumn (fun i ↦ Pi.single i (1 : ℝ)) F x
  let M : Matrix (Fin q) (Fin q) ℝ := Matrix.of fun i a ↦ col (rows (.inl i)) a
  have hM : M.det ≠ 0 := (eval_primaryPivot_eq_derivativeColumn_det rows hD hU hF hx).symm.trans_ne hdet
  have hrows : LinearIndependent ℝ M.row := Matrix.linearIndependent_row_iff_isUnit.mpr
    ((Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr hM))
  have ht := hrows.span_eq_top_of_card_eq_finrank' (by simp)
  apply top_unique
  rw [← ht]
  exact span_mono (fun _ ⟨i, hi⟩ ↦ ⟨rows (.inl i), hi⟩)

namespace GraphRows

/-- The actual graph specialization in the selected primary jet variables. -/
def primaryModelJet (k : ℕ) : Jets.OrdinaryJet (k+2) (modelTarget k) (k+4) :=
  ordinaryJetEquiv _ _ _ (Function.curry (modelParameterJet (k+4) (fun _ ↦ 1) (coordinateFamily k)))

private theorem partials_shift (x : Fin d → ℝ) (p : MvPolynomial (Fin d) ℝ) (l : List (Fin d)) :
    Jets.partials (Jets.shift x p) l = Jets.shift x (Jets.partials p l) := by
  induction l generalizing p with
  | nil => rfl
  | cons i l ih => rw [Jets.partials, Jets.pderiv_shift, ih, Jets.partials]

/-- The primary marked parameter jet is extracted from the original graph map at ones. -/
theorem primaryModelJet_eq_jetAt (k : ℕ) :
    primaryModelJet k = Jets.jetAt (k+4)
      (fun x a ↦ eval x (rename (Jets.Ordinary.graphCoordinates k) (coordinateFamily k a)))
      (fun _ ↦ 1) := by
  let f := coordinateFamily k
  let c : Fin (k+2) → ℝ := fun _ ↦ 1
  let J := Function.curry (modelParameterJet (k+4) c f)
  have hd (a) : (f a).totalDegree ≤ k+4 :=
    Jets.Ordinary.degree_solution_le ⟨f a, coordinateFamily_mem_solutionSpace k a⟩
  have hT (a) : Jets.Ordinary.taylorPolynomial J a = centerGraphPolynomial c (f a) :=
    taylor_modelParameterJet c f hd a
  change ordinaryJetEquiv _ _ _ J = _
  rw [← jetAt_ordinaryTaylorPolynomial]
  simp_rw [hT]
  funext a α
  change Jets.coordinatePartials (fun x ↦ eval x (centerGraphPolynomial c (f a))) _ 0 =
    Jets.coordinatePartials (fun x ↦ eval x (rename (Jets.Ordinary.graphCoordinates k) (f a))) _ c
  rw [Jets.coordinatePartials_eval, Jets.coordinatePartials_eval]
  change eval 0 (Jets.partials (Jets.shift c _) _) = _
  rw [partials_shift, Jets.eval_zero_shift]
  rfl

/-- The exact primary finite scalar kernel on a chart containing the marked graph jet. -/
theorem exists_primary_graph_scalar_kernel_chart (k : ℕ) :
    ∃ e : Fin (modelTarget k) ⊕ Equation k ≃ PackedDerivativeRow (k+2),
      ∃ P : MvPolynomial (PrimaryParameter (k+2) (modelTarget k) (k+4)) ℝ, P ≠ 0 ∧
        eval (Function.uncurry (primaryModelJet k)) P ≠ 0 ∧
        ∀ J : Jets.OrdinaryJet (k+2) (modelTarget k) (k+4), eval (Function.uncurry J) P ≠ 0 →
          eval (Function.uncurry J) (primaryPolynomial (pivotJetPolynomial (k+4) (unpackDerivativeRow ∘ e))) ≠ 0 ∧
          ∀ x : Fin (k+2) → ℝ,
            (evalMatrix (primaryProlongation (k+2) (unpackDerivativeRow ∘ e))
              (Function.uncurry J)).mulVecLin.ker =
            span ℝ (insert (Jets.jetAt (k+4) (fun _ ↦ fun _ : Fin 1 ↦ (1 : ℝ)) x 0) (Set.range J)) := by
  obtain ⟨e, P, hP, hmodel, hchart⟩ := exists_graph_scalar_kernel_chart k
  have hmodel' : boundedParameters (primaryModelJet k) =
      modelParameterJet (k+4) (fun _ ↦ 1) (coordinateFamily k) := by
    funext ⟨a, α⟩
    exact ordinaryJetEquiv_apply_index _ _ _
  refine ⟨e, primaryPolynomial P, ?_, ?_, ?_⟩
  · exact fun h ↦ hP ((rename_eq_zero_iff_of_injective P (parameterIndexEquiv _ _ _).injective).mp h)
  · rwa [eval_primaryPolynomial, hmodel']
  · intro J hJ
    rw [eval_primaryPolynomial] at hJ
    obtain ⟨hp, hk⟩ := hchart (boundedParameters J) hJ
    refine ⟨(eval_primaryPolynomial J _).trans_ne hp, fun x ↦ ?_⟩
    rw [primaryProlongation_ker, hk, map_affineScalarJets_span J x]

end GraphRows
end GenericRigidity.LocalRigidity
