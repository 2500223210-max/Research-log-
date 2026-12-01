module

public import GenericRigidity.Jets.Ordinary
public import Mathlib.Analysis.Calculus.Deriv.Pi
public import Mathlib.Analysis.Calculus.FDeriv.Symmetric

/-! Ordinary partial derivatives of smooth functions and their finite coordinate jets. -/

@[expose] public noncomputable section

namespace GenericRigidity.Jets.Ordinary

open scoped ContDiff BigOperators

variable {n q s : ℕ} {f : (Fin n → ℝ) → ℝ}

/-- On the coordinate line, the derivative evaluates the Fréchet derivative on
the corresponding coordinate unit vector. Only differentiability at x is needed. -/
theorem coordinatePartial_eq_fderiv (i : Fin n) (f : (Fin n → ℝ) → ℝ) (x : Fin n → ℝ)
    (hf : DifferentiableAt ℝ f x) :
    coordinatePartial i f x = fderiv ℝ f x (Pi.single i 1) :=
  (hf.hasFDerivAt.comp_hasDerivAt_of_eq (x i) (hasDerivAt_update x i (x i)) (by simp)).deriv

theorem contDiff_coordinatePartial (i : Fin n) (hf : ContDiff ℝ ∞ f) :
    ContDiff ℝ ∞ (coordinatePartial i f) := by
  have he : coordinatePartial i f = fun x => fderiv ℝ f x (Pi.single i 1) :=
    funext fun x => coordinatePartial_eq_fderiv i f x (hf.differentiable (by simp) x)
  rw [he]
  exact (hf.fderiv_right (by simp)).clm_apply contDiff_const

theorem contDiff_partialWord (w : List (Fin n)) (hf : ContDiff ℝ ∞ f) :
    ContDiff ℝ ∞ (partialWord w f) := by
  induction w generalizing f with
  | nil => exact hf
  | cons i w ih => exact ih (contDiff_coordinatePartial i hf)

private theorem coordinatePartial_twice (i j : Fin n) (hf : ContDiff ℝ ∞ f) (x : Fin n → ℝ) :
    coordinatePartial j (coordinatePartial i f) x =
      fderiv ℝ (fderiv ℝ f) x (Pi.single j 1) (Pi.single i 1) := by
  rw [coordinatePartial_eq_fderiv j _ x ((contDiff_coordinatePartial i hf).differentiable (by simp) x)]
  have he : coordinatePartial i f = fun x => fderiv ℝ f x (Pi.single i 1) :=
    funext fun y => coordinatePartial_eq_fderiv i f y (hf.differentiable (by simp) y)
  rw [he, fderiv_clm_apply ((hf.fderiv_right (m := ∞) (by simp)).differentiable (by simp) x)
    (differentiableAt_const _)]
  simp

theorem coordinatePartial_comm (i j : Fin n) (hf : ContDiff ℝ ∞ f) :
    coordinatePartial i (coordinatePartial j f) = coordinatePartial j (coordinatePartial i f) := by
  funext x
  rw [coordinatePartial_twice _ _ hf, coordinatePartial_twice _ _ hf]
  exact hf.contDiffAt.isSymmSndFDerivAt (by simp) _ _

/-- The order of a list of genuine mixed partial derivatives does not matter for
a smooth function. -/
theorem partialWord_perm {v w : List (Fin n)} (h : v.Perm w) (hf : ContDiff ℝ ∞ f) :
    partialWord v f = partialWord w f := by
  induction h generalizing f with
  | nil => rfl
  | cons i _ ih => exact ih (contDiff_coordinatePartial i hf)
  | swap i j w => simp only [partialWord, coordinatePartial_comm i j hf]
  | trans _ _ ih₁ ih₂ => exact (ih₁ hf).trans (ih₂ hf)

/-- The ordinary jet of a map at x, read using one ordering per multiindex. -/
def smoothJetAt (s : ℕ) (f : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) : OrdinaryJet n q s :=
  fun a α => partialWord (directions α) (fun y => f y a) x

theorem partialWord_eq_smoothJetAt {f : (Fin n → ℝ) → Fin q → ℝ}
    (hf : ContDiff ℝ ∞ f) (x : Fin n → ℝ) (a : Fin q)
    (α : MultiIndex n s) (w : List (Fin n)) (hw : ∀ i, w.count i = α.val i) :
    partialWord w (fun y => f y a) x = smoothJetAt s f x a α := by
  have hp : w.Perm (directions α) := List.perm_iff_count.mpr (fun i => (hw i).trans (count_directions α i).symm)
  exact congrFun (partialWord_perm hp (contDiff_pi.mp hf a)) x

/-- The bounded multiindex of any word with the required length bound. -/
def indexOfWord (w : List (Fin n)) (h : w.length ≤ s) : MultiIndex n s :=
  ⟨fun i => w.count i, by
    have hs : ∑ i : Fin n, w.count i = w.length := by
      clear h
      induction w with
      | nil => simp
      | cons i w ih => simp [List.count_cons, Finset.sum_add_distrib, ih]
    exact hs.le.trans h⟩

theorem partialWord_eq_smoothJetAt_indexOfWord {f : (Fin n → ℝ) → Fin q → ℝ}
    (hf : ContDiff ℝ ∞ f) (x : Fin n → ℝ) (a : Fin q) (w : List (Fin n)) (hw : w.length ≤ s) :
    partialWord w (fun y => f y a) x = smoothJetAt s f x a (indexOfWord w hw) :=
  partialWord_eq_smoothJetAt hf x a _ w (fun _ => rfl)

end GenericRigidity.Jets.Ordinary
