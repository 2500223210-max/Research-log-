module

public import GenericRigidity.Local.ProlongedElimination
public import GenericRigidity.Local.KernelTransfer

/-! The actual prolonged matrix kills the constant jet and every component jet. -/
@[expose] public section
noncomputable section
namespace GenericRigidity.Local

open GenericRigidity.Jets Matrix MvPolynomial Filter Set
open scoped ContDiff Topology

variable {n q : ℕ}

theorem coordinatePartials_zero_fun (l : List (Fin n)) :
    coordinatePartials (fun _ : Fin n → ℝ => (0 : ℝ)) l = 0 := by
  induction l with
  | nil => rfl
  | cons i l ih => simpa [coordinatePartials, fderiv_const] using ih

/-- The coordinate table of the constant-one function is exactly the affine family's
distinguished constant vector. -/
theorem smoothCoordinate_one (s : ℕ) (x : Fin n → ℝ) (α : JetIndex n s) :
    smoothCoordinate (fun _ : Fin n → ℝ => (1 : ℝ)) x α.val = constantOneJet α := by
  classical
  by_cases hz : α.val = 0
  · simp [smoothCoordinate, constantOneJet, hz, coordinatePartials]
  · have hl : α.val.toMultiset.toList ≠ [] := by
      intro hn
      have hm := congrArg (fun w : List (Fin n) => (w : Multiset (Fin n))) hn
      have he : α.val.toMultiset = 0 := by simpa using hm
      apply hz
      have hf : (0 : Multiset (Fin n)).toFinsupp = α.val := Multiset.toFinsupp_eq_iff.mpr he.symm
      simpa using hf.symm
    obtain ⟨i,l,he⟩ := List.exists_cons_of_ne_nil hl
    simp [smoothCoordinate, he, coordinatePartials, coordinatePartials_zero_fun,
      constantOneJet, hz]

/-- The scalar functions whose jets form the affine family. -/
def affineComponent (F : (Fin n → ℝ) → Fin q → ℝ) : Option (Fin q) → (Fin n → ℝ) → ℝ
  | none => fun _ => 1
  | some a => fun z => F z a

theorem affineComponent_jet (F : (Fin n → ℝ) → Fin q → ℝ) (s : ℕ)
    (a : Option (Fin q)) (x : Fin n → ℝ) (α : JetIndex n s) :
    smoothCoordinate (affineComponent F a) x α.val = affineJetFamily (jetAt s F x) a α := by
  cases a with
  | none => exact smoothCoordinate_one s x α
  | some a => rfl

theorem eliminatedOnMaps_affineComponent (I : Fin q ↪ DerivativeRow n)
    (F : (Fin n → ℝ) → Fin q → ℝ) (a : Option (Fin q)) (x : Fin n → ℝ)
    (hI : selectedDet I F x ≠ 0) (r : {r : DerivativeRow n // r ∉ Set.range I}) :
    eliminatedOnMaps I F (affineComponent F a) r x = 0 := by
  let J := derivativeMatrix (by decide : 2 ≤ 2) (jetAt 2 F x)
  let v := derivativeColumn (by decide : 2 ≤ 2) (fun β => smoothCoordinate (affineComponent F a) x β.val)
  have hv : v ∈ Set.range J.mulVec := by
    cases a with
    | none =>
      refine ⟨0, ?_⟩
      rw [Matrix.mulVec_zero]
      funext t
      change 0 = smoothCoordinate (fun _ => 1) x (rowIndex (by decide : 2 ≤ 2) t).val
      rw [smoothCoordinate_one]
      simp [constantOneJet, rowIndex, rowExponent_ne_zero]
    | some b =>
      refine ⟨Pi.single b 1, ?_⟩
      rw [Matrix.mulVec_single_one]
      rfl
  exact congrFun ((rowResidual_eq_zero_iff J I v hI).mpr hv) r

/-- No kernel hypothesis is needed: realize the *arbitrary numerical map jet* by a Taylor
polynomial and use the identically vanishing scalar residuals on its determinant chart. -/
theorem evaluatedProlongation_affineJet (I : Fin q ↪ DerivativeRow n) (d : ℕ)
    (F : OrdinaryJet n q (2+d))
    (hI : ((derivativeMatrix (Nat.le_add_right 2 d) F).submatrix I id).det ≠ 0)
    (a : Option (Fin q)) : evaluatedProlongation I d F *ᵥ affineJetFamily F a = 0 := by
  obtain ⟨G,hG,hjet⟩ := exists_contDiff_jetAt_eq F
  have hx : selectedDet I G 0 ≠ 0 := by
    change ((derivativeMatrix (Nat.le_add_right 2 d) (jetAt (2+d) G 0)).submatrix I id).det ≠ 0
    rwa [hjet]
  let U := {z | selectedDet I G z ≠ 0}
  have hD : ContDiff ℝ ∞ (selectedDet I G) :=
    contDiffOn_univ.mp (contDiffOn_selectedDet isOpen_univ I hG.contDiffOn)
  have hU : IsOpen U := isOpen_ne_fun hD.continuous continuous_const
  have ha : ContDiff ℝ ∞ (affineComponent G a) := by
    cases a with
    | none => exact contDiff_const
    | some b => exact (contDiff_pi.mp hG) b
  have hh := (evaluatedProlongation_kernel_iff_on (u := affineComponent G a) I d hU hx hG.contDiffOn ha.contDiffOn
    (fun _ hz => hz)).mpr
  have hz (r : {r : DerivativeRow n // r ∉ Set.range I}) :
      VanishesToOrder d (eliminatedOnMaps I G (affineComponent G a) r) 0 := by
    apply (vanishesToOrder_congr (g := fun _ => 0)
      (Filter.eventually_of_mem (hU.mem_nhds hx) fun z h => eliminatedOnMaps_affineComponent I G a z h r) d).mpr
    intro α _
    exact congrFun (coordinatePartials_zero_fun α.toMultiset.toList) 0
  simpa only [affineComponent_jet, hjet] using hh hz

/-- The selected chart determinant, expressed in the same parameter ring as the prolonged matrix. -/
def selectedDetPolynomial (I : Fin q ↪ DerivativeRow n) (d : ℕ) :
    MvPolynomial (JetVariable n q (2+d)) ℝ :=
  rename (includeJetVariable (Nat.le_add_right 2 d)) ((universalJ n q).submatrix I id).det

theorem eval_selectedDetPolynomial (I : Fin q ↪ DerivativeRow n) (d : ℕ)
    (F : OrdinaryJet n q (2+d)) :
    eval (Function.uncurry F) (selectedDetPolynomial I d) =
      ((derivativeMatrix (Nat.le_add_right 2 d) F).submatrix I id).det := by
  rw [selectedDetPolynomial, eval_rename, RingHom.map_det]
  congr 1
  ext i j
  simp [Matrix.submatrix, universalJ, derivativeMatrix, RingHom.mapMatrix_apply, Matrix.map_apply,
    Function.comp_apply, includeJetVariable, Function.uncurry_def, rowIndex]

theorem evaluatedProlongation_ker_eq_of_minor {τ : Type*} [Fintype τ] [DecidableEq τ]
    (I : Fin q ↪ DerivativeRow n) (d : ℕ) (F : OrdinaryJet n q (2+d))
    (hI : ((derivativeMatrix (Nat.le_add_right 2 d) F).submatrix I id).det ≠ 0)
    (r : τ → {r : DerivativeRow n // r ∉ Set.range I} × JetIndex n d) (c : τ → JetIndex n (2+d))
    (hm : ((evaluatedProlongation I d F).submatrix r c).det ≠ 0)
    (hd : (n+(2+d)).choose n ≤ Fintype.card τ + (q+1)) :
    LinearMap.ker (evaluatedProlongation I d F).mulVecLin =
      Submodule.span ℝ (Set.range (affineJetFamily F)) :=
  ker_eq_affineJetSpan_of_minor _ F I hI _ r c hm (evaluatedProlongation_affineJet I d F hI) hd

end GenericRigidity.Local
