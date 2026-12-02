module

public import GenericRigidity.Jets.Metric
public import Mathlib.Analysis.Calculus.ContDiff.Comp
public import Mathlib.Analysis.Calculus.FDeriv.Symmetric

/-! Smooth coordinate derivatives and the polynomial metric-jet map. -/

@[expose] public section
noncomputable section
namespace GenericRigidity.Jets

open scoped ContDiff
open MvPolynomial

variable {n : ℕ} {f : (Fin n → ℝ) → ℝ}

abbrev coordDeriv (i : Fin n) (f : (Fin n → ℝ) → ℝ) (x : Fin n → ℝ) : ℝ :=
  fderiv ℝ f x (Pi.single i 1)

theorem contDiff_coordDeriv (hf : ContDiff ℝ ∞ f) (i : Fin n) :
    ContDiff ℝ ∞ (coordDeriv i f) :=
  (hf.fderiv_right (m := ∞) (by simp)).clm_apply contDiff_const

theorem contDiff_coordinatePartials (hf : ContDiff ℝ ∞ f) (l : List (Fin n)) :
    ContDiff ℝ ∞ (coordinatePartials f l) := by
  induction l generalizing f with
  | nil => exact hf
  | cons i l ih => exact ih (contDiff_coordDeriv hf i)

def wordDirections : (l : List (Fin n)) → Fin l.length → Fin n → ℝ
  | [] => Fin.elim0
  | i :: l => Fin.snoc (wordDirections l) (Pi.single i 1)

theorem coordinatePartials_eq_iteratedFDeriv (hf : ContDiff ℝ ∞ f)
    (l : List (Fin n)) (x : Fin n → ℝ) :
    coordinatePartials f l x = iteratedFDeriv ℝ l.length f x (wordDirections l) := by
  induction l generalizing f with
  | nil => simp [coordinatePartials]
  | cons i l ih =>
    change coordinatePartials (coordDeriv i f) l x =
      iteratedFDeriv ℝ (l.length+1) f x (Fin.snoc (wordDirections l) (Pi.single i 1))
    rw [ih (contDiff_coordDeriv hf i), iteratedFDeriv_succ_apply_right, Fin.init_snoc, Fin.snoc_last]
    exact iteratedFDeriv_clm_apply_const_apply (hf.fderiv_right (m := ∞) (by simp)) (by simp)

theorem coordDeriv_comm (hf : ContDiff ℝ ∞ f) (i j : Fin n) :
    coordDeriv j (coordDeriv i f) = coordDeriv i (coordDeriv j f) := by
  funext x
  have hd := (hf.fderiv_right (m := ∞) (by simp)).differentiable (by simp) x
  have hc (a b : Fin n) : coordDeriv b (coordDeriv a f) x =
      fderiv ℝ (fderiv ℝ f) x (Pi.single b 1) (Pi.single a 1) := by
    unfold coordDeriv
    rw [fderiv_clm_apply hd (differentiableAt_const _)]
    simp
  rw [hc, hc]
  exact (hf.contDiffAt.isSymmSndFDerivAt (by simp)).eq _ _

theorem coordinatePartials_perm (hf : ContDiff ℝ ∞ f) {l m : List (Fin n)} (h : l.Perm m) :
    coordinatePartials f l = coordinatePartials f m := by
  induction h generalizing f with
  | nil => rfl
  | cons i _ ih => exact ih (contDiff_coordDeriv hf i)
  | swap i j l => exact congrArg (fun g => coordinatePartials g l) (coordDeriv_comm hf j i)
  | trans _ _ ih₁ ih₂ => exact (ih₁ hf).trans (ih₂ hf)

theorem coordinatePartials_eq_jetAt {q s : ℕ} {F : (Fin n → ℝ) → Fin q → ℝ}
    (hF : ContDiff ℝ ∞ F) (a : Fin q) (l : List (Fin n)) (x : Fin n → ℝ)
    (h : order (l : Multiset (Fin n)).toFinsupp ≤ s) :
    coordinatePartials (fun y => F y a) l x = jetAt s F x a ⟨_, h⟩ := by
  apply congrFun (coordinatePartials_perm ((contDiff_pi.mp hF) a) _) x
  apply Multiset.coe_eq_coe.mp
  simp

theorem coordinatePartials_append (f : (Fin n → ℝ) → ℝ) (l m : List (Fin n)) :
    coordinatePartials f (l ++ m) = coordinatePartials (coordinatePartials f l) m := by
  induction l generalizing f with
  | nil => rfl
  | cons i l ih => exact ih (coordDeriv i f)

theorem jetAt_coordinate_shift {q s : ℕ} {F : (Fin n → ℝ) → Fin q → ℝ}
    (hF : ContDiff ℝ ∞ F) (x : Fin n → ℝ) (a : Fin q) (α : JetIndex n s) (i : Fin n)
    (hb : order (α.val + Finsupp.single i 1) ≤ s+1) :
    fderiv ℝ (fun y => jetAt s F y a α) x (Pi.single i 1) =
      jetAt (s+1) F x a ⟨α.val + Finsupp.single i 1, hb⟩ := by
  let l := α.val.toMultiset.toList
  have he : ((l ++ [i] : List (Fin n)) : Multiset (Fin n)).toFinsupp =
      α.val + Finsupp.single i 1 := by
    change Multiset.toFinsupp ((l : Multiset (Fin n)) + {i}) = _
    rw [map_add, Multiset.toFinsupp_singleton, Multiset.coe_toList]
    exact congrArg (· + Finsupp.single i 1) (Multiset.toFinsupp_eq_iff.mpr rfl)
  have h := coordinatePartials_eq_jetAt hF a (l ++ [i]) x (he.symm ▸ hb)
  rw [coordinatePartials_append] at h
  simpa only [he, coordinatePartials, jetAt, l] using h

end GenericRigidity.Jets
