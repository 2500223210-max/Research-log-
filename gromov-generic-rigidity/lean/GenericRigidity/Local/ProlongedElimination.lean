module

public import GenericRigidity.Local.JetElimination
public import GenericRigidity.Jets.TotalDerivative
public import GenericRigidity.Jets.Prolongation

/-! Polynomial coefficient matrices for the prolonged, determinant-cleared selected-row equations. -/
@[expose] public section
noncomputable section
namespace GenericRigidity.Local

open GenericRigidity.Jets MvPolynomial Matrix
open Filter Set
open scoped ContDiff Topology

variable {n q s t : ℕ}

/-- A homogeneous linear differential expression in the scalar jet; its coefficients
are polynomials in the separate map-jet table. -/
abbrev JetForm (n q s : ℕ) := JetIndex n s → MvPolynomial (JetVariable n q s) ℝ

def evalForm (C : JetForm n q s) (F : OrdinaryJet n q s) (u : JetIndex n s → ℝ) : ℝ :=
  ∑ α, eval (Function.uncurry F) (C α) * u α

def includeIndex (h : s ≤ t) (α : JetIndex n s) : JetIndex n t := ⟨α.val, α.property.trans h⟩

def shiftIndex (i : Fin n) (α : JetIndex n s) : JetIndex n (s+1) :=
  (shiftJetVariable (q := 1) i (0, α)).2

/-- Two product-rule terms for each scalar coordinate: the derivative of the
coefficient retains the scalar index, and differentiating the scalar shifts it. -/
def deriveForm (i : Fin n) (C : JetForm n q s) : JetForm n q (s+1) := fun β =>
  ∑ α : JetIndex n s,
    ((if includeIndex (Nat.le_succ s) α = β then totalDerivative i (C α) else 0) +
    (if shiftIndex i α = β then rename (includeJetVariable (Nat.le_succ s)) (C α) else 0))

def includeForm (h : s ≤ t) (C : JetForm n q s) : JetForm n q t := fun β =>
  ∑ α : JetIndex n s, if includeIndex h α = β then rename (includeJetVariable h) (C α) else 0

theorem eval_deriveForm (i : Fin n) (C : JetForm n q s) (F : OrdinaryJet n q (s+1))
    (u : JetIndex n (s+1) → ℝ) :
    evalForm (deriveForm i C) F u =
      ∑ α : JetIndex n s,
        (eval (Function.uncurry F) (totalDerivative i (C α)) * u (includeIndex (Nat.le_succ s) α) +
        eval (Function.uncurry F ∘ includeJetVariable (Nat.le_succ s)) (C α) * u (shiftIndex i α)) := by
  classical
  unfold evalForm deriveForm
  simp only [map_sum, map_add, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro α _
  have pick (a : JetIndex n (s+1)) (P : MvPolynomial (JetVariable n q (s+1)) ℝ) :
      (∑ b : JetIndex n (s+1), eval (Function.uncurry F) (if a = b then P else 0) * u b) =
        eval (Function.uncurry F) P * u a := by
    rw [Finset.sum_eq_single_of_mem a (Finset.mem_univ _)]
    · simp
    · intro b _ hba
      simp [Ne.symm hba]
  simp only [add_mul, Finset.sum_add_distrib, pick, eval_rename]

theorem eval_includeForm (h : s ≤ t) (C : JetForm n q s) (F : OrdinaryJet n q t)
    (u : JetIndex n t → ℝ) :
    evalForm (includeForm h C) F u =
      evalForm C (fun a α => F a (includeIndex h α)) (u ∘ includeIndex h) := by
  classical
  unfold evalForm includeForm
  simp only [map_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro α _
  simp [apply_ite, ite_mul, eval_rename, Function.comp_apply]
  exact Or.inl rfl

def formOnMaps (C : JetForm n q s) (F : (Fin n → ℝ) → Fin q → ℝ)
    (u : (Fin n → ℝ) → ℝ) (z : Fin n → ℝ) : ℝ :=
  evalForm C (jetAt s F z) (fun α => smoothCoordinate u z α.val)

theorem formOnMaps_derive (i : Fin n) (C : JetForm n q s)
    {F : (Fin n → ℝ) → Fin q → ℝ} {u : (Fin n → ℝ) → ℝ}
    (hF : ContDiff ℝ ∞ F) (hu : ContDiff ℝ ∞ u) :
    formOnMaps (deriveForm i C) F u = coordDeriv i (formOnMaps C F u) := by
  funext z
  have hc (α : JetIndex n s) := contDiff_eval_jetAt (C α) hF
  have hs (α : JetIndex n s) : ContDiff ℝ ∞ (fun y => smoothCoordinate u y α.val) :=
    contDiff_coordinatePartials hu _
  let U (y : Fin n → ℝ) (_ : Fin 1) := u y
  have hU : ContDiff ℝ ∞ U := contDiff_pi.mpr fun _ => hu
  have hshift (α : JetIndex n s) : coordDeriv i (fun y => smoothCoordinate u y α.val) z =
      smoothCoordinate u z (shiftIndex i α).val :=
    jetAt_coordinate_shift hU z 0 α i (shiftIndex i α).property
  rw [formOnMaps, eval_deriveForm]
  change _ = fderiv ℝ (fun y => ∑ α : JetIndex n s,
    eval (Function.uncurry (jetAt s F y)) (C α) * smoothCoordinate u y α.val) z (Pi.single i 1)
  rw [fderiv_fun_sum (fun α _ => ((hc α).mul (hs α)).differentiable (by simp) z)]
  simp only [sum_apply]
  apply Finset.sum_congr rfl
  intro α _
  rw [fderiv_fun_mul ((hc α).differentiable (by simp) z) ((hs α).differentiable (by simp) z)]
  simp only [add_apply, smul_apply, smul_eq_mul, totalDerivative_eq_fderiv_jetAt _ _ hF,
    jetAt_includeVariable]
  change _ = _ * coordDeriv i (fun y => smoothCoordinate u y α.val) z + _
  rw [hshift]
  simp only [includeIndex]
  ring

def raisedOrder (s : ℕ) : List (Fin n) → ℕ
  | [] => s
  | _ :: l => raisedOrder (s+1) l

theorem raisedOrder_eq (s : ℕ) (l : List (Fin n)) : raisedOrder s l = s + l.length := by
  induction l generalizing s with
  | nil => rfl
  | cons i l ih => simp [raisedOrder, ih, Nat.add_comm, Nat.add_left_comm]

def prolongFormAux : (l : List (Fin n)) → {s : ℕ} → JetForm n q s → JetForm n q (raisedOrder s l)
  | [], _, C => C
  | i :: l, _, C => prolongFormAux l (deriveForm i C)

def prolongForm (C : JetForm n q s) (l : List (Fin n)) : JetForm n q (raisedOrder s l) :=
  prolongFormAux l C

theorem formOnMaps_prolong (C : JetForm n q s) (l : List (Fin n))
    {F : (Fin n → ℝ) → Fin q → ℝ} {u : (Fin n → ℝ) → ℝ}
    (hF : ContDiff ℝ ∞ F) (hu : ContDiff ℝ ∞ u) :
    formOnMaps (prolongForm C l) F u = coordinatePartials (formOnMaps C F u) l := by
  induction l generalizing s with
  | nil => rfl
  | cons i l ih =>
    change formOnMaps (prolongForm (deriveForm i C) l) F u = _
    rw [ih, formOnMaps_derive i C hF hu]
    rfl

/-- Universal matrix J in the polynomial ring of second-order map jets. -/
def universalJ (n q : ℕ) : Matrix (DerivativeRow n) (Fin q) (MvPolynomial (JetVariable n q 2) ℝ) :=
  fun r a => X (a, rowIndex (by decide) r)

/-- Coefficient of each scalar-jet variable in det(B)u_r − J_r adj(B)u_I. -/
def clearedForm (I : Fin q ↪ DerivativeRow n) (r : DerivativeRow n) : JetForm n q 2 :=
  fun β =>
    let J := universalJ n q
    let B := J.submatrix I id
    (if rowIndex (by decide) r = β then B.det else 0) -
      ∑ a : Fin q, if rowIndex (by decide) (I a) = β then (J * B.adjugate) r a else 0

/-- Evaluation at a map jet gives the determinant-cleared complementary equation. -/
theorem evalForm_clearedForm (I : Fin q ↪ DerivativeRow n)
    (r : {r : DerivativeRow n // r ∉ Set.range I}) (F : OrdinaryJet n q 2) (u : JetIndex n 2 → ℝ)
    (h : ((derivativeMatrix (by decide) F).submatrix I id).det ≠ 0) :
    evalForm (clearedForm I r.val) F u =
      ((derivativeMatrix (by decide) F).submatrix I id).det * eliminatedJet (by decide) I F u r := by
  classical
  let ev := eval (Function.uncurry F)
  let J := derivativeMatrix (by decide) F
  let B := J.submatrix I id
  let T := universalJ n q
  let S := T.submatrix I id
  have hJ (a : Fin q) (v : DerivativeRow n) : ev (T v a) = J v a := by
    simp [ev, T, J, universalJ, derivativeMatrix]
  have hB : ev.mapMatrix S = B := by
    ext a b
    exact hJ b (I a)
  have hd : ev S.det = B.det := by rw [ev.map_det, hB]
  have ha (a b : Fin q) : ev (S.adjugate a b) = B.adjugate a b :=
    congrFun (congrFun ((ev.map_adjugate S).trans (congrArg Matrix.adjugate hB)) a) b
  have hc (b : Fin q) : ev ((T * S.adjugate) r b) = (J * B.adjugate) r b := by
    simp [Matrix.mul_apply, map_sum, map_mul, hJ, ha]
  let v := derivativeColumn (by decide) u
  have he : evalForm (clearedForm I r.val) F u =
      B.det * v r - ((J * B.adjugate) *ᵥ (v ∘ I)) r := by
    change (∑ β : JetIndex n 2, ev ((if rowIndex (by decide) r.val = β then S.det else 0) -
      ∑ a : Fin q, if rowIndex (by decide) (I a) = β then (T * S.adjugate) r a else 0) * u β) = _
    simp only [map_sub, sub_mul, Finset.sum_sub_distrib, map_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    simp [apply_ite, ite_mul, hd, hc, v, derivativeColumn, Matrix.mulVec, dotProduct, Function.comp_apply]
  rw [he, ← Matrix.mulVec_mulVec, ← Matrix.cramer_eq_adjugate_mulVec,
    ← det_smul_selectedCoeffs J I v h, Matrix.mulVec_smul]
  change B.det * v r - B.det * (J *ᵥ selectedCoeffs J I v) r = B.det * (v r - _)
  ring

/-- Each row uses its multiindex word and is embedded into the common jet order 2+d. -/
def prolongedMatrix (I : Fin q ↪ DerivativeRow n) (d : ℕ) :
    Matrix ({r : DerivativeRow n // r ∉ Set.range I} × JetIndex n d)
      (JetIndex n (2+d)) (MvPolynomial (JetVariable n q (2+d)) ℝ) :=
  fun row => includeForm (by
    rw [raisedOrder_eq, Multiset.length_toList, Finsupp.card_toMultiset]
    exact Nat.add_le_add_left row.2.property 2)
    (prolongForm (clearedForm I row.1.val) row.2.val.toMultiset.toList)

/-- Each coefficient is a polynomial in map jets, and matrix application is linear
in the entire scalar jet, also for all lower orders in the common table. -/
def evaluatedProlongation (I : Fin q ↪ DerivativeRow n) (d : ℕ) (F : OrdinaryJet n q (2+d)) :
    Matrix ({r : DerivativeRow n // r ∉ Set.range I} × JetIndex n d) (JetIndex n (2+d)) ℝ :=
  (prolongedMatrix I d).map (eval (Function.uncurry F))

theorem evaluatedProlongation_apply (I : Fin q ↪ DerivativeRow n) (d : ℕ)
    {F : (Fin n → ℝ) → Fin q → ℝ} {u : (Fin n → ℝ) → ℝ}
    (hF : ContDiff ℝ ∞ F) (hu : ContDiff ℝ ∞ u) (x : Fin n → ℝ)
    (r : {r : DerivativeRow n // r ∉ Set.range I}) (α : JetIndex n d) :
    ((evaluatedProlongation I d (jetAt (2+d) F x)) *ᵥ
      (fun β => smoothCoordinate u x β.val)) (r, α) =
      smoothCoordinate (formOnMaps (clearedForm I r.val) F u) x α.val := by
  change evalForm (includeForm _ (prolongForm (clearedForm I r.val) α.val.toMultiset.toList)) _ _ = _
  rw [eval_includeForm]
  change formOnMaps (prolongForm (clearedForm I r.val) α.val.toMultiset.toList) F u x = _
  rw [formOnMaps_prolong _ _ hF hu]
  rfl

private theorem jetAt_germ {F G : (Fin n → ℝ) → Fin q → ℝ} {x : Fin n → ℝ}
    (h : ∀ a, (fun z => F z a) =ᶠ[𝓝 x] (fun z => G z a)) (s : ℕ) :
    jetAt s F =ᶠ[𝓝 x] jetAt s G := by
  have h' (a : Fin q) (β : JetIndex n s) := coordinatePartials_eventuallyEq (h a) β.val.toMultiset.toList
  filter_upwards [eventually_all.mpr (fun a => eventually_all.mpr (h' a))] with z hz
  exact funext fun a => funext fun β => hz a β

private theorem scalarJet_germ {f g : (Fin n → ℝ) → ℝ} {x : Fin n → ℝ} (h : f =ᶠ[𝓝 x] g) (s : ℕ) :
    (fun z (β : JetIndex n s) => smoothCoordinate f z β.val) =ᶠ[𝓝 x]
    (fun z (β : JetIndex n s) => smoothCoordinate g z β.val) := by
  filter_upwards [eventually_all.mpr (fun β : JetIndex n s => coordinatePartials_eventuallyEq h β.val.toMultiset.toList)]
    with z hz
  exact funext fun β => hz β

theorem evaluatedProlongation_apply_on (I : Fin q ↪ DerivativeRow n) (d : ℕ)
    {F : (Fin n → ℝ) → Fin q → ℝ} {u : (Fin n → ℝ) → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U) (hF : ContDiffOn ℝ ∞ F U)
    (hu : ContDiffOn ℝ ∞ u U) (r : {r : DerivativeRow n // r ∉ Set.range I}) (α : JetIndex n d) :
    ((evaluatedProlongation I d (jetAt (2+d) F x)) *ᵥ
      (fun β => smoothCoordinate u x β.val)) (r, α) =
      smoothCoordinate (formOnMaps (clearedForm I r.val) F u) x α.val := by
  choose g hg eg using fun a : Fin q => exists_contDiff_eventuallyEq_of_contDiffOn hU hx ((contDiffOn_pi.mp hF) a)
  obtain ⟨w,hw,ew⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hx hu
  let G (z : Fin n → ℝ) (a : Fin q) := g a z
  have hG : ContDiff ℝ ∞ G := contDiff_pi.mpr hg
  have eG (s : ℕ) : jetAt s G =ᶠ[𝓝 x] jetAt s F := jetAt_germ eg s
  have eform : formOnMaps (clearedForm I r.val) G w =ᶠ[𝓝 x] formOnMaps (clearedForm I r.val) F u := by
    filter_upwards [eG 2, scalarJet_germ ew 2] with z hz hζ
    exact congrArg₂ (evalForm (clearedForm I r.val)) hz hζ
  rw [← smoothCoordinate_congr eform, ← (eG (2+d)).eq_of_nhds, ← (scalarJet_germ ew (2+d)).eq_of_nhds]
  exact evaluatedProlongation_apply I d hG hw x r α

theorem contDiffOn_formOnMaps {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    (C : JetForm n q s) {F : (Fin n → ℝ) → Fin q → ℝ} {u : (Fin n → ℝ) → ℝ}
    (hF : ContDiffOn ℝ ∞ F U) (hu : ContDiffOn ℝ ∞ u U) :
    ContDiffOn ℝ ∞ (formOnMaps C F u) U := by
  intro x hx
  choose g hg eg using fun a : Fin q => exists_contDiff_eventuallyEq_of_contDiffOn hU hx ((contDiffOn_pi.mp hF) a)
  obtain ⟨w,hw,ew⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hx hu
  let G (z : Fin n → ℝ) (a : Fin q) := g a z
  have hG : ContDiff ℝ ∞ G := contDiff_pi.mpr hg
  have hs : ContDiff ℝ ∞ (formOnMaps C G w) :=
    ContDiff.sum fun α _ => (contDiff_eval_jetAt (C α) hG).mul (contDiff_coordinatePartials hw _)
  have eG : jetAt s G =ᶠ[𝓝 x] jetAt s F := jetAt_germ eg s
  apply (hs.contDiffAt.congr_of_eventuallyEq ?_).contDiffWithinAt
  filter_upwards [eG, scalarJet_germ ew s] with z hz hζ
  exact (congrArg₂ (evalForm C) hz hζ).symm

def selectedDet (I : Fin q ↪ DerivativeRow n) (F : (Fin n → ℝ) → Fin q → ℝ) (z : Fin n → ℝ) : ℝ :=
  ((derivativeMatrix (by decide : 2 ≤ 2) (jetAt 2 F z)).submatrix I id).det

theorem contDiffOn_selectedDet {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    (I : Fin q ↪ DerivativeRow n) {F : (Fin n → ℝ) → Fin q → ℝ} (hF : ContDiffOn ℝ ∞ F U) :
    ContDiffOn ℝ ∞ (selectedDet I F) U := by
  let P := ((universalJ n q).submatrix I id).det
  have hv (G : (Fin n → ℝ) → Fin q → ℝ) (z : Fin n → ℝ) :
      eval (Function.uncurry (jetAt 2 G z)) P = selectedDet I G z := by
    rw [RingHom.map_det]
    congr 1
    ext i j
    simp [universalJ, Matrix.submatrix, derivativeMatrix, RingHom.mapMatrix_apply, Matrix.map_apply]
  intro x hx
  choose g hg eg using fun a : Fin q => exists_contDiff_eventuallyEq_of_contDiffOn hU hx ((contDiffOn_pi.mp hF) a)
  let G (z : Fin n → ℝ) (a : Fin q) := g a z
  have hG : ContDiff ℝ ∞ G := contDiff_pi.mpr hg
  have ee : jetAt 2 G =ᶠ[𝓝 x] jetAt 2 F := jetAt_germ eg 2
  apply ((contDiff_eval_jetAt P hG).contDiffAt.congr_of_eventuallyEq ?_).contDiffWithinAt
  filter_upwards [ee] with z hz
  simpa [hz] using (hv F z).symm

def eliminatedOnMaps (I : Fin q ↪ DerivativeRow n)
    (F : (Fin n → ℝ) → Fin q → ℝ) (u : (Fin n → ℝ) → ℝ)
    (r : {r : DerivativeRow n // r ∉ Set.range I}) (z : Fin n → ℝ) : ℝ :=
  eliminatedJet (by decide : 2 ≤ 2) I (jetAt 2 F z) (fun β => smoothCoordinate u z β.val) r

/-- On the invertible selected-row chart, the evaluated matrix cuts out exactly the
order-d prolongations of the original rational row system. -/
theorem evaluatedProlongation_kernel_iff_on (I : Fin q ↪ DerivativeRow n) (d : ℕ)
    {F : (Fin n → ℝ) → Fin q → ℝ} {u : (Fin n → ℝ) → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U) (hF : ContDiffOn ℝ ∞ F U)
    (hu : ContDiffOn ℝ ∞ u U) (hdet : ∀ z ∈ U, selectedDet I F z ≠ 0) :
    (evaluatedProlongation I d (jetAt (2+d) F x)) *ᵥ (fun β => smoothCoordinate u x β.val) = 0 ↔
      ∀ r, VanishesToOrder d (eliminatedOnMaps I F u r) x := by
  let D := selectedDet I F
  have hD : ContDiffOn ℝ ∞ D U := contDiffOn_selectedDet hU I hF
  let C := fun r : {r : DerivativeRow n // r ∉ Set.range I} => formOnMaps (clearedForm I r.val) F u
  have hC (r) : ContDiffOn ℝ ∞ (C r) U := contDiffOn_formOnMaps hU _ hF hu
  have hclear r z (hz : z ∈ U) : C r z = D z * eliminatedOnMaps I F u r z :=
    evalForm_clearedForm _ _ _ _ (hdet z hz)
  have hres r : ContDiffOn ℝ ∞ (eliminatedOnMaps I F u r) U := by
    apply ((hC r).div hD hdet).congr
    intro z hz
    rw [Pi.div_apply, hclear r z hz, mul_div_cancel_left₀ _ (hdet z hz)]
  have cancel r : VanishesToOrder d (C r) x ↔ VanishesToOrder d (eliminatedOnMaps I F u r) x := by
    have hi : Function.Injective (fun v : Unit → ℝ => fun _ : Unit => ∑ j, D x * v j) := by
      intro v w h
      funext j
      cases j
      exact mul_left_cancel₀ (hdet x hx) (by simpa using congrFun h ())
    have h := vanishesToOrder_rows_iff_on (ι := Unit) (κ := Unit) (A := fun _ _ => D)
      (u := fun _ => eliminatedOnMaps I F u r) hU hx d (fun _ _ => hD) (fun _ => hres r) hi
    have he : C r =ᶠ[𝓝 x] (fun z => D z * eliminatedOnMaps I F u r z) :=
      Filter.eventually_of_mem (hU.mem_nhds hx) fun z hz => hclear r z hz
    exact (vanishesToOrder_congr he d).trans (by simpa using h)
  constructor
  · intro hm r
    apply (cancel r).mp
    intro α hα
    exact (evaluatedProlongation_apply_on I d hU hx hF hu r ⟨α,hα⟩).symm.trans (congrFun hm (r,⟨α,hα⟩))
  · intro hh
    funext p
    exact (evaluatedProlongation_apply_on I d hU hx hF hu p.1 p.2).trans ((cancel p.1).mpr (hh p.1) _ p.2.property)

end GenericRigidity.Local
