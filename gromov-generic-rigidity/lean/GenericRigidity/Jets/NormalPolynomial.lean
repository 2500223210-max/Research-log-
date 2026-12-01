module

public import GenericRigidity.Jets.NormalHessian
public import GenericRigidity.Local.ProlongedElimination

@[expose] public section
noncomputable section
namespace GenericRigidity.Jets

open GenericRigidity.Local Matrix MvPolynomial Set Filter
open scoped Matrix ContDiff Topology

variable {n q : ℕ}

abbrev NormalJetPolynomial (n q : ℕ) := MvPolynomial (JetVariable n q 2) ℝ

def normalJetJacobian (n q : ℕ) : Matrix (Fin q) (Fin n) (NormalJetPolynomial n q) :=
  (universalJ n q)ᵀ.submatrix id Sum.inl

def normalJetGram (n q : ℕ) : Matrix (Fin n) (Fin n) (NormalJetPolynomial n q) :=
  (normalJetJacobian n q)ᵀ * normalJetJacobian n q

def normalJetDenominator (n q : ℕ) : NormalJetPolynomial n q := (normalJetGram n q).det

def clearedNormalMatrix (n q : ℕ) : Matrix (Fin q) (Fin q) (NormalJetPolynomial n q) :=
  normalJetDenominator n q • 1 -
    normalJetJacobian n q * (normalJetGram n q).adjugate * (normalJetJacobian n q)ᵀ

def normalHessianNumerator (n q : ℕ) (a : Fin q) (b : Sym2 (Fin n)) : NormalJetPolynomial n q :=
  (clearedNormalMatrix n q *ᵥ (universalJ n q).row (.inr b)) a

def twoJetJacobian (Y : OrdinaryJet n q 2) : Matrix (Fin q) (Fin n) ℝ :=
  (derivativeMatrix (by decide) Y)ᵀ.submatrix id Sum.inl

theorem eval_normalJetJacobian (Y : OrdinaryJet n q 2) :
    (normalJetJacobian n q).map (eval (Function.uncurry Y)) = twoJetJacobian Y := by
  ext a i
  change eval _ (X _) = _
  simp [twoJetJacobian, derivativeMatrix]

theorem eval_normalJetGram (Y : OrdinaryJet n q 2) :
    (eval (Function.uncurry Y)).mapMatrix (normalJetGram n q) = (twoJetJacobian Y)ᵀ * twoJetJacobian Y := by
  let J := normalJetJacobian n q
  let ev := eval (Function.uncurry Y)
  have h (a : Fin q) (i : Fin n) : ev (J a i) = twoJetJacobian Y a i :=
    congrFun (congrFun (eval_normalJetJacobian Y) a) i
  ext i j
  change ev ((Jᵀ * J) i j) = _
  simp [Matrix.mul_apply, h]

theorem eval_normalJetDenominator (Y : OrdinaryJet n q 2) :
    eval (Function.uncurry Y) (normalJetDenominator n q) = ((twoJetJacobian Y)ᵀ * twoJetJacobian Y).det := by
  rw [normalJetDenominator, RingHom.map_det, eval_normalJetGram]

theorem eval_clearedNormalMatrix (Y : OrdinaryJet n q 2)
    (hd : eval (Function.uncurry Y) (normalJetDenominator n q) ≠ 0) :
    (eval (Function.uncurry Y)).mapMatrix (clearedNormalMatrix n q) =
      eval (Function.uncurry Y) (normalJetDenominator n q) • normalProjector (twoJetJacobian Y) := by
  classical
  let ev := eval (Function.uncurry Y)
  let J := twoJetJacobian Y
  let G := Jᵀ * J
  let D := normalJetDenominator n q
  have hJ (a : Fin q) (i : Fin n) : ev (normalJetJacobian n q a i) = J a i :=
    congrFun (congrFun (eval_normalJetJacobian Y) a) i
  have hA (i j : Fin n) : ev ((normalJetGram n q).adjugate i j) = G.adjugate i j :=
    congrFun (congrFun ((ev.map_adjugate _).trans (congrArg Matrix.adjugate (eval_normalJetGram Y))) i) j
  have hD : ev D = G.det := eval_normalJetDenominator Y
  have h0 : G.det ≠ 0 := hD ▸ hd
  have hAdj : G.det • G⁻¹ = G.adjugate := by
    rw [Matrix.inv_def, Ring.inverse_eq_inv', smul_smul, mul_inv_cancel₀ h0, one_smul]
  have he : ev.mapMatrix (clearedNormalMatrix n q) = G.det • 1 - J * G.adjugate * Jᵀ := by
    ext a b
    change ev ((D • (1 : Matrix (Fin q) (Fin q) (NormalJetPolynomial n q)) - normalJetJacobian n q * (normalJetGram n q).adjugate *
      (normalJetJacobian n q)ᵀ) a b) = _
    simp [Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul, Matrix.mul_apply, Matrix.one_apply,
      hJ, hA, apply_ite ev, hD]
  rw [he, show eval (Function.uncurry Y) (normalJetDenominator n q) = G.det from hD,
    ← hAdj, normalProjector, tangentProjector, smul_sub, Matrix.mul_smul, Matrix.smul_mul]

theorem eval_normalHessianNumerator_div (Y : OrdinaryJet n q 2)
    (hd : eval (Function.uncurry Y) (normalJetDenominator n q) ≠ 0) (a : Fin q) (b : Sym2 (Fin n)) :
    eval (Function.uncurry Y) (normalHessianNumerator n q a b) /
      eval (Function.uncurry Y) (normalJetDenominator n q) =
      (normalProjector (twoJetJacobian Y) *ᵥ (derivativeMatrix (by decide) Y).row (.inr b)) a := by
  let ev := eval (Function.uncurry Y)
  let d := ev (normalJetDenominator n q)
  have h (i j : Fin q) : ev (clearedNormalMatrix n q i j) = d * normalProjector (twoJetJacobian Y) i j :=
    congrFun (congrFun (eval_clearedNormalMatrix Y hd) i) j
  apply (div_eq_iff hd).mpr
  change ev (∑ j, clearedNormalMatrix n q a j * universalJ n q (.inr b) j) = _
  simp only [map_sum, map_mul, h]
  simp [d, ev, universalJ, derivativeMatrix, Matrix.mulVec, dotProduct, Matrix.row,
    Finset.sum_mul, mul_comm, mul_left_comm, mul_assoc]

private theorem smoothCoordinate_word_on {f : (Fin n → ℝ) → ℝ} {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    {x : Fin n → ℝ} (hx : x ∈ U) (hf : ContDiffOn ℝ ∞ f U) (l : List (Fin n)) :
    smoothCoordinate f x (l : Multiset (Fin n)).toFinsupp = coordinatePartials f l x := by
  obtain ⟨g,hg,he⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hx hf
  rw [← smoothCoordinate_congr he]
  apply Eq.trans _ (coordinatePartials_eventuallyEq he l).eq_of_nhds
  apply congrFun (coordinatePartials_perm hg _) x
  apply Multiset.coe_eq_coe.mp
  simp

theorem twoJetJacobian_jetAt (F : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) :
    twoJetJacobian (jetAt 2 F x) = coordinateJacobian F x := by
  ext a i
  simp [twoJetJacobian, derivativeMatrix, rowIndex, rowExponent, jetAt, coordinateJacobian,
    coordinatePartials]

theorem secondRow_jetAt_on {F : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U) (hF : ContDiffOn ℝ ∞ F U) (i j : Fin n) :
    (derivativeMatrix (by decide) (jetAt 2 F x)).row (.inr (Sym2.mk i j)) = secondDerivativeVector F x i j := by
  funext a
  have h := smoothCoordinate_word_on hU hx ((contDiffOn_pi.mp hF) a) [i,j]
  have he : (([i,j] : List (Fin n)) : Multiset (Fin n)).toFinsupp =
      Finsupp.single i 1 + Finsupp.single j 1 := by
    change (({i} : Multiset (Fin n)) + {j}).toFinsupp = _
    rw [map_add, Multiset.toFinsupp_singleton, Multiset.toFinsupp_singleton]
  simpa only [he, coordinatePartials, Matrix.row, derivativeMatrix, jetAt, rowIndex, rowExponent,
    Sym2.lift_mk, secondDerivativeVector, smoothCoordinate, coordDeriv] using h

theorem eval_normalHessianNumerator_smooth_on {F : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U) (hF : ContDiffOn ℝ ∞ F U)
    (hinj : Function.Injective (fderiv ℝ F x)) (a : Fin q) (b : Sym2 (Fin n)) :
    eval (Function.uncurry (jetAt 2 F x)) (normalHessianNumerator n q a b) /
      eval (Function.uncurry (jetAt 2 F x)) (normalJetDenominator n q) =
      scalarResidual F (fun z => F z a) x b := by
  have hd : eval (Function.uncurry (jetAt 2 F x)) (normalJetDenominator n q) ≠ 0 := by
    rw [eval_normalJetDenominator, twoJetJacobian_jetAt]
    exact coordinateGram_det_ne_zero_of_injective
      (((hF x hx).contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp)) hinj
  induction b using Sym2.inductionOn with
  | _ i j =>
    rw [eval_normalHessianNumerator_div _ hd, twoJetJacobian_jetAt,
      secondRow_jetAt_on hU hx hF, componentResidual_eq_normalProjector hU hx hF]

end GenericRigidity.Jets
