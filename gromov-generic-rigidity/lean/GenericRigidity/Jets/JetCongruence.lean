module

public import GenericRigidity.Jets.SmoothCoordinates

/-! Finite equality of genuine ordinary derivatives and its smooth algebra. -/

@[expose] public noncomputable section

namespace GenericRigidity.Jets.Ordinary

open scoped ContDiff BigOperators

variable {n s t : ℕ} {c : Fin n → ℝ}
variable {f g h k : (Fin n → ℝ) → ℝ}

/-- Equality of all genuine ordered coordinate derivatives through a fixed finite
order at one point. Smoothness is a separate hypothesis in its algebraic rules. -/
def SameDerivatives (s : ℕ) (c : Fin n → ℝ) (f g : (Fin n → ℝ) → ℝ) : Prop :=
  ∀ w : List (Fin n), w.length ≤ s → partialWord w f c = partialWord w g c

theorem SameDerivatives.refl (s : ℕ) (c : Fin n → ℝ) (f : (Fin n → ℝ) → ℝ) :
    SameDerivatives s c f f := fun _ _ => rfl

theorem SameDerivatives.symm (hfg : SameDerivatives s c f g) : SameDerivatives s c g f :=
  fun w hw => (hfg w hw).symm

theorem SameDerivatives.trans (hfg : SameDerivatives s c f g)
    (hgh : SameDerivatives s c g h) : SameDerivatives s c f h :=
  fun w hw => (hfg w hw).trans (hgh w hw)

theorem SameDerivatives.mono (hfg : SameDerivatives s c f g) (ht : t ≤ s) :
    SameDerivatives t c f g := fun w hw => hfg w (hw.trans ht)

theorem SameDerivatives.value (hfg : SameDerivatives s c f g) : f c = g c :=
  hfg [] (Nat.zero_le _)

theorem SameDerivatives.partial (hfg : SameDerivatives (s + 1) c f g) (i : Fin n) :
    SameDerivatives s c (coordinatePartial i f) (coordinatePartial i g) := by
  intro w hw
  exact hfg (i :: w) (by simpa using Nat.add_le_add_right hw 1)

theorem SameDerivatives.partial_twice (hfg : SameDerivatives (s + 2) c f g) (i j : Fin n) :
    SameDerivatives s c (coordinatePartial j (coordinatePartial i f))
      (coordinatePartial j (coordinatePartial i g)) :=
  (hfg.partial i).partial j

theorem coordinatePartial_add_of_contDiff (i : Fin n)
    (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) :
    coordinatePartial i (fun x => f x + g x) =
      fun x => coordinatePartial i f x + coordinatePartial i g x := by
  funext x
  rw [coordinatePartial_eq_fderiv i _ x ((hf.add hg).differentiable (by simp) x),
    fderiv_fun_add (hf.differentiable (by simp) x) (hg.differentiable (by simp) x),
    add_apply,
    ← coordinatePartial_eq_fderiv i f x (hf.differentiable (by simp) x),
    ← coordinatePartial_eq_fderiv i g x (hg.differentiable (by simp) x)]

theorem coordinatePartial_neg_of_contDiff (i : Fin n) (hf : ContDiff ℝ ∞ f) :
    coordinatePartial i (fun x => -f x) = fun x => -coordinatePartial i f x := by
  funext x
  rw [coordinatePartial_eq_fderiv i _ x (hf.neg.differentiable (by simp) x),
    fderiv_fun_neg, neg_apply,
    ← coordinatePartial_eq_fderiv i f x (hf.differentiable (by simp) x)]

theorem coordinatePartial_mul_of_contDiff (i : Fin n)
    (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) :
    coordinatePartial i (fun x => f x * g x) =
      fun x => coordinatePartial i f x * g x + f x * coordinatePartial i g x := by
  funext x
  rw [coordinatePartial_eq_fderiv i _ x ((hf.mul hg).differentiable (by simp) x),
    fderiv_fun_mul (hf.differentiable (by simp) x) (hg.differentiable (by simp) x)]
  simp only [add_apply, smul_apply, smul_eq_mul]
  rw [← coordinatePartial_eq_fderiv i f x (hf.differentiable (by simp) x),
    ← coordinatePartial_eq_fderiv i g x (hg.differentiable (by simp) x)]
  ring

theorem partialWord_add_of_contDiff (w : List (Fin n))
    (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) :
    partialWord w (fun x => f x + g x) = fun x => partialWord w f x + partialWord w g x := by
  induction w generalizing f g with
  | nil => rfl
  | cons i w ih =>
    simp only [partialWord, coordinatePartial_add_of_contDiff i hf hg]
    exact ih (contDiff_coordinatePartial i hf) (contDiff_coordinatePartial i hg)

theorem partialWord_neg_of_contDiff (w : List (Fin n)) (hf : ContDiff ℝ ∞ f) :
    partialWord w (fun x => -f x) = fun x => -partialWord w f x := by
  induction w generalizing f with
  | nil => rfl
  | cons i w ih =>
    simp only [partialWord, coordinatePartial_neg_of_contDiff i hf]
    exact ih (contDiff_coordinatePartial i hf)

theorem SameDerivatives.add (hfg : SameDerivatives s c f g)
    (hhk : SameDerivatives s c h k) (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (hh : ContDiff ℝ ∞ h) (hk : ContDiff ℝ ∞ k) :
    SameDerivatives s c (fun x => f x + h x) (fun x => g x + k x) := by
  intro w hw
  rw [partialWord_add_of_contDiff w hf hh, partialWord_add_of_contDiff w hg hk]
  change partialWord w f c + partialWord w h c = partialWord w g c + partialWord w k c
  rw [hfg w hw, hhk w hw]

theorem SameDerivatives.neg (hfg : SameDerivatives s c f g)
    (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) :
    SameDerivatives s c (fun x => -f x) (fun x => -g x) := by
  intro w hw
  rw [partialWord_neg_of_contDiff w hf, partialWord_neg_of_contDiff w hg]
  change -partialWord w f c = -partialWord w g c
  rw [hfg w hw]

theorem SameDerivatives.sub (hfg : SameDerivatives s c f g)
    (hhk : SameDerivatives s c h k) (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (hh : ContDiff ℝ ∞ h) (hk : ContDiff ℝ ∞ k) :
    SameDerivatives s c (fun x => f x - h x) (fun x => g x - k x) := by
  simpa only [sub_eq_add_neg] using hfg.add (hhk.neg hh hk) hf hg hh.neg hk.neg

/-- The ordinary product rule proves that a finite jet of a product only depends
on the two finite jets. No equality on a neighborhood is assumed. -/
theorem SameDerivatives.mul (hfg : SameDerivatives s c f g)
    (hhk : SameDerivatives s c h k) (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (hh : ContDiff ℝ ∞ h) (hk : ContDiff ℝ ∞ k) :
    SameDerivatives s c (fun x => f x * h x) (fun x => g x * k x) := by
  induction s generalizing f g h k with
  | zero =>
    intro w hw
    have hw0 : w = [] := List.length_eq_zero_iff.mp (Nat.le_zero.mp hw)
    subst w
    change f c * h c = g c * k c
    rw [hfg.value, hhk.value]
  | succ s ih =>
    intro w hw
    cases w with
    | nil =>
      change f c * h c = g c * k c
      rw [hfg.value, hhk.value]
    | cons i w =>
      have hlen : w.length ≤ s := by simpa using hw
      have hf' := contDiff_coordinatePartial i hf
      have hg' := contDiff_coordinatePartial i hg
      have hh' := contDiff_coordinatePartial i hh
      have hk' := contDiff_coordinatePartial i hk
      have h₁ := ih (hfg.partial i) (hhk.mono (Nat.le_succ s)) hf' hg' hh hk
      have h₂ := ih (hfg.mono (Nat.le_succ s)) (hhk.partial i) hf hg hh' hk'
      change partialWord w (coordinatePartial i (fun x => f x * h x)) c =
        partialWord w (coordinatePartial i (fun x => g x * k x)) c
      rw [coordinatePartial_mul_of_contDiff i hf hh, coordinatePartial_mul_of_contDiff i hg hk]
      exact (h₁.add h₂ (hf'.mul hh) (hg'.mul hk) (hf.mul hh') (hg.mul hk')) w hlen

/-- Multiplication by a fixed smooth coefficient preserves a finite derivative
congruence; this is the variable-coefficient step for prolonged equations. -/
theorem SameDerivatives.mul_left (hfg : SameDerivatives s c f g)
    (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (hh : ContDiff ℝ ∞ h) :
    SameDerivatives s c (fun x => h x * f x) (fun x => h x * g x) :=
  (SameDerivatives.refl s c h).mul hfg hh hh hf hg

theorem SameDerivatives.sum {ι : Type*} (S : Finset ι)
    {f g : ι → (Fin n → ℝ) → ℝ}
    (hfg : ∀ i ∈ S, SameDerivatives s c (f i) (g i))
    (hf : ∀ i ∈ S, ContDiff ℝ ∞ (f i)) (hg : ∀ i ∈ S, ContDiff ℝ ∞ (g i)) :
    SameDerivatives s c (fun x => ∑ i ∈ S, f i x) (fun x => ∑ i ∈ S, g i x) := by
  classical
  induction S using Finset.induction_on with
  | empty => simpa using SameDerivatives.refl s c (fun _ => 0)
  | @insert i S hi ih =>
    have hS := ih (fun j hj => hfg j (Finset.mem_insert_of_mem hj))
      (fun j hj => hf j (Finset.mem_insert_of_mem hj))
      (fun j hj => hg j (Finset.mem_insert_of_mem hj))
    simpa only [Finset.sum_insert hi] using
      (hfg i (Finset.mem_insert_self _ _)).add hS
        (hf i (Finset.mem_insert_self _ _)) (hg i (Finset.mem_insert_self _ _))
        (ContDiff.sum fun j hj => hf j (Finset.mem_insert_of_mem hj))
        (ContDiff.sum fun j hj => hg j (Finset.mem_insert_of_mem hj))

end GenericRigidity.Jets.Ordinary
