module

public import GenericRigidity.Local.JetMotion
public import Mathlib.Analysis.Calculus.ContDiff.Operations

/-! Smooth invertible row operations preserve vanishing of a system through any jet order. -/

@[expose] public section

open scoped ContDiff Topology
open Filter Set

namespace GenericRigidity.Local

variable {n : ℕ} {F G : Type*}
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup G] [NormedSpace ℝ G]
  {chart : Set (Fin n → ℝ)} {x : Fin n → ℝ}

private theorem contDiffOn_directionalPartial
    (ho : IsOpen chart) {f : (Fin n → ℝ) → F} (hf : ContDiffOn ℝ ∞ f chart) (i : Fin n) :
    ContDiffOn ℝ ∞ (fun x => fderiv ℝ f x (Pi.single i 1)) chart :=
  (hf.fderiv_of_isOpen ho (by simp)).clm_apply contDiffOn_const

private theorem vectorCoordinatePartials_eq_of_eventuallyEq
    {f g : (Fin n → ℝ) → F} (h : f =ᶠ[𝓝 x] g) (l : List (Fin n)) :
    vectorCoordinatePartials f l =ᶠ[𝓝 x] vectorCoordinatePartials g l := by
  induction l generalizing f g with
  | nil => exact h
  | cons i l ih =>
    apply ih
    filter_upwards [h.eventuallyEq_nhds] with y hy
    rw [hy.fderiv_eq (𝕜 := ℝ)]

theorem vectorCoordinatePartials_add
    (ho : IsOpen chart) (hx : x ∈ chart)
    {f g : (Fin n → ℝ) → F} (hf : ContDiffOn ℝ ∞ f chart) (hg : ContDiffOn ℝ ∞ g chart)
    (l : List (Fin n)) :
    vectorCoordinatePartials (fun y => f y + g y) l x =
      vectorCoordinatePartials f l x + vectorCoordinatePartials g l x := by
  induction l generalizing f g with
  | nil => rfl
  | cons i l ih =>
    let f' := fun y => fderiv ℝ f y (Pi.single i 1)
    let g' := fun y => fderiv ℝ g y (Pi.single i 1)
    have he : (fun y => fderiv ℝ (fun z => f z + g z) y (Pi.single i 1)) =ᶠ[𝓝 x]
        fun y => f' y + g' y := by
      filter_upwards [ho.mem_nhds hx] with y hy
      have hdf := ((hf y hy).contDiffAt (ho.mem_nhds hy)).differentiableAt (by simp)
      have hdg := ((hg y hy).contDiffAt (ho.mem_nhds hy)).differentiableAt (by simp)
      rw [fderiv_fun_add hdf hdg]
      rfl
    simp only [vectorCoordinatePartials]
    rw [(vectorCoordinatePartials_eq_of_eventuallyEq he l).eq_of_nhds]
    exact ih (contDiffOn_directionalPartial ho hf i) (contDiffOn_directionalPartial ho hg i)

/-- All coordinate partial derivatives through degree `d`, including the value, vanish at `x`. -/
def VanishingThrough (f : (Fin n → ℝ) → F) (x : Fin n → ℝ) (d : ℕ) : Prop :=
  ∀ l : List (Fin n), l.length ≤ d → vectorCoordinatePartials f l x = 0

theorem VanishingThrough.congr
    {f g : (Fin n → ℝ) → F} {d : ℕ} (he : f =ᶠ[𝓝 x] g) :
    VanishingThrough f x d ↔ VanishingThrough g x d := by
  constructor <;> intro h l hl
  · rw [← (vectorCoordinatePartials_eq_of_eventuallyEq he l).eq_of_nhds]
    exact h l hl
  · rw [(vectorCoordinatePartials_eq_of_eventuallyEq he l).eq_of_nhds]
    exact h l hl

/-- A smooth matrix field times a field with vanishing jet again has vanishing jet. -/
theorem VanishingThrough.clm_apply
    (ho : IsOpen chart) (hx : x ∈ chart)
    {B : (Fin n → ℝ) → F →L[ℝ] G} {f : (Fin n → ℝ) → F}
    (hB : ContDiffOn ℝ ∞ B chart) (hf : ContDiffOn ℝ ∞ f chart)
    {d : ℕ} (hvanish : VanishingThrough f x d) :
    VanishingThrough (fun y => B y (f y)) x d := by
  intro l hl
  have hsmall : VanishingThrough f x l.length := fun m hm => hvanish m (hm.trans hl)
  clear hvanish hl d
  induction l generalizing F G B f with
  | nil =>
    change B x (f x) = 0
    have h0 : f x = 0 := hsmall [] le_rfl
    rw [h0, map_zero]
  | cons i l ih =>
    let B' := fun y => fderiv ℝ B y (Pi.single i 1)
    let f' := fun y => fderiv ℝ f y (Pi.single i 1)
    have hproduct :
        (fun y => fderiv ℝ (fun z => B z (f z)) y (Pi.single i 1)) =ᶠ[𝓝 x]
          fun y => B y (f' y) + B' y (f y) := by
      filter_upwards [ho.mem_nhds hx] with y hy
      have hdB := ((hB y hy).contDiffAt (ho.mem_nhds hy)).differentiableAt (by simp)
      have hdf := ((hf y hy).contDiffAt (ho.mem_nhds hy)).differentiableAt (by simp)
      rw [(hdB.hasFDerivAt.clm_apply hdf.hasFDerivAt).fderiv]
      rfl
    have hB' : ContDiffOn ℝ ∞ B' chart := contDiffOn_directionalPartial ho hB i
    have hf' : ContDiffOn ℝ ∞ f' chart := contDiffOn_directionalPartial ho hf i
    have hvanishf' : VanishingThrough f' x l.length := by
      intro m hm
      exact hsmall (i :: m) (Nat.succ_le_succ hm)
    have hvanishf : VanishingThrough f x l.length :=
      fun m hm => hsmall m (hm.trans (Nat.le_succ _))
    simp only [vectorCoordinatePartials]
    rw [(vectorCoordinatePartials_eq_of_eventuallyEq hproduct l).eq_of_nhds]
    rw [vectorCoordinatePartials_add ho hx (hB.clm_apply hf') (hB'.clm_apply hf)]
    rw [ih hB hf' hvanishf', ih hB' hf hvanishf, add_zero]

/-- An invertible smooth change of rows preserves the vanishing jet in both directions. -/
theorem vanishingThrough_iff_of_rowChange
    (ho : IsOpen chart) (hx : x ∈ chart)
    {B : (Fin n → ℝ) → F →L[ℝ] G} {C : (Fin n → ℝ) → G →L[ℝ] F}
    {f : (Fin n → ℝ) → F} {g : (Fin n → ℝ) → G} {d : ℕ}
    (hB : ContDiffOn ℝ ∞ B chart) (hC : ContDiffOn ℝ ∞ C chart)
    (hf : ContDiffOn ℝ ∞ f chart) (hg : ContDiffOn ℝ ∞ g chart)
    (hfg : g =ᶠ[𝓝 x] fun y => B y (f y))
    (hgf : f =ᶠ[𝓝 x] fun y => C y (g y)) :
    VanishingThrough f x d ↔ VanishingThrough g x d := by
  constructor
  · intro hf0
    exact (VanishingThrough.congr hfg).mpr (hf0.clm_apply ho hx hB hf)
  · intro hg0
    exact (VanishingThrough.congr hgf).mpr (hg0.clm_apply ho hx hC hg)

/-- A smoothly varying invertible row system has the same vanishing jet as the
original system. The inverse row transformation is smooth on the open chart. -/
theorem vanishingThrough_iff_clm_apply_of_invertible [CompleteSpace F]
    (ho : IsOpen chart) (hx : x ∈ chart)
    {B : (Fin n → ℝ) → F →L[ℝ] G} {f : (Fin n → ℝ) → F} {d : ℕ}
    (hB : ContDiffOn ℝ ∞ B chart) (hf : ContDiffOn ℝ ∞ f chart)
    (hinv : ∀ y ∈ chart, (B y).IsInvertible) :
    VanishingThrough f x d ↔ VanishingThrough (fun y => B y (f y)) x d := by
  let C := fun y => (B y).inverse
  have hC : ContDiffOn ℝ ∞ C chart := fun y hy =>
    ((hinv y hy).contDiffAt_map_inverse (n := ∞)).comp_contDiffWithinAt y (hB y hy)
  apply vanishingThrough_iff_of_rowChange ho hx hB hC hf (hB.clm_apply hf) Filter.EventuallyEq.rfl
  filter_upwards [ho.mem_nhds hx] with y hy
  have h := DFunLike.congr_fun (hinv y hy).inverse_comp_self (f y)
  exact h.symm

end GenericRigidity.Local
