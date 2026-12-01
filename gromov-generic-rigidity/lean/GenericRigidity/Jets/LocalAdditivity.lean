module

public import GenericRigidity.Jets.Taylor

/-! # Local additivity of ordinary coordinate jets -/

public section

open Set Filter
open scoped ContDiff Topology
namespace GenericRigidity.Jets
variable {n q r : ℕ}
private theorem coordinatePartials_eq_add_on
    {s : Set (Fin n → ℝ)} (hs : IsOpen s) {h f g : (Fin n → ℝ) → ℝ}
    (hh : EqOn h (f + g) s) (hf : ContDiffOn ℝ ∞ f s) (hg : ContDiffOn ℝ ∞ g s)
    (l : List (Fin n)) :
    EqOn (coordinatePartials h l) (coordinatePartials f l + coordinatePartials g l) s := by
  induction l generalizing h f g with
  | nil => exact hh
  | cons i l ih =>
    apply ih
    · intro x hx
      have he := (hh.eventuallyEq_of_mem (hs.mem_nhds hx)).fderiv_eq (𝕜 := ℝ)
      change fderiv ℝ h x (Pi.single i 1) = fderiv ℝ f x (Pi.single i 1) + fderiv ℝ g x (Pi.single i 1)
      rw [he, fderiv_add ((hf.contDiffAt (hs.mem_nhds hx)).differentiableAt (by simp))
        ((hg.contDiffAt (hs.mem_nhds hx)).differentiableAt (by simp))]
      rfl
    · exact (hf.fderiv_of_isOpen hs (by simp)).clm_apply contDiffOn_const
    · exact (hg.fderiv_of_isOpen hs (by simp)).clm_apply contDiffOn_const

/-- If a map agrees with a sum on an open coordinate domain, its ordinary
multi-index jet is the sum of the two jets at each point of that domain.
No regularity is required away from the domain. -/
theorem jetAt_eq_add_of_eqOn {s : Set (Fin n → ℝ)} (hs : IsOpen s)
    {h f g : (Fin n → ℝ) → Fin q → ℝ} (he : EqOn h (f+g) s)
    (hf : ContDiffOn ℝ ∞ f s) (hg : ContDiffOn ℝ ∞ g s)
    {x : Fin n → ℝ} (hx : x ∈ s) (r : ℕ) :
    jetAt r h x = jetAt r f x + jetAt r g x := by
  funext a α
  exact coordinatePartials_eq_add_on hs (fun y hy => congrFun (he hy) a)
    ((contDiff_apply ℝ (fun _ : Fin q => ℝ) a).comp_contDiffOn hf)
    ((contDiff_apply ℝ (fun _ : Fin q => ℝ) a).comp_contDiffOn hg) _ hx

/-- Ordinary jets are additive for functions smooth on the chart domain. -/
theorem jetAt_add_of_contDiffOn {s : Set (Fin n → ℝ)} (hs : IsOpen s)
    {f g : (Fin n → ℝ) → Fin q → ℝ} (hf : ContDiffOn ℝ ∞ f s) (hg : ContDiffOn ℝ ∞ g s)
    {x : Fin n → ℝ} (hx : x ∈ s) (r : ℕ) :
    jetAt r (f+g) x = jetAt r f x + jetAt r g x :=
  jetAt_eq_add_of_eqOn hs (fun _ _ => rfl) hf hg hx r

end GenericRigidity.Jets
