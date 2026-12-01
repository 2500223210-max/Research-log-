module

public import GenericRigidity.Jets.LocalSmoothJet
public import Mathlib.Data.Finsupp.Weight

/-! Finite prolongations are invariant under a smooth row change injective at the center. -/
@[expose] public section
noncomputable section
namespace GenericRigidity.Jets

open scoped ContDiff Topology
open Filter Set

variable {n : ℕ} {ι κ : Type*}

def VanishesToOrder (d : ℕ) (f : (Fin n → ℝ) → ℝ) (x : Fin n → ℝ) : Prop :=
  ∀ α : MultiIndex n, order α ≤ d → smoothCoordinate f x α = 0

theorem coordinatePartials_sum [Fintype κ] (F : κ → (Fin n → ℝ) → ℝ)
    (hf : ∀ j, ContDiff ℝ ∞ (F j)) (l : List (Fin n)) (x : Fin n → ℝ) :
    coordinatePartials (fun z => ∑ j, F j z) l x = ∑ j, coordinatePartials (F j) l x := by
  induction l generalizing F with
  | nil => rfl
  | cons i l ih =>
    have he : coordDeriv i (fun z => ∑ j, F j z) = fun z => ∑ j, coordDeriv i (F j) z := by
      funext z
      unfold coordDeriv
      rw [fderiv_fun_sum (fun j _ => (hf j).differentiable (by simp) z)]
      simp
    change coordinatePartials (coordDeriv i _) l x = _
    rw [he]
    exact ih _ fun j => contDiff_coordDeriv (hf j) i

/-- Modulo the lower derivatives of the second factor, only the value of
the first factor multiplies its top derivative. -/
theorem smoothCoordinate_mul_of_lower_zero {a u : (Fin n → ℝ) → ℝ}
    (ha : ContDiff ℝ ∞ a) (hu : ContDiff ℝ ∞ u) (x : Fin n → ℝ) (α : MultiIndex n)
    (hlower : ∀ β : MultiIndex n, order β < order α → smoothCoordinate u x β = 0) :
    smoothCoordinate (fun z => a z * u z) x α = a x * smoothCoordinate u x α := by
  classical
  rw [smoothCoordinate_mul ha hu, Finset.sum_eq_single_of_mem (0, α) (by simp)]
  · simp [splitWeight, smoothCoordinate, coordinatePartials]
  · intro t ht hne
    have he := Finset.mem_antidiagonal.mp ht
    have ht₁ : t.1 ≠ 0 := by
      rintro h
      apply hne
      exact Prod.ext h (by simpa [h] using he)
    have hdeg : Finsupp.degree t.1 ≠ 0 := mt (Finsupp.degree_eq_zero_iff _).mp ht₁
    have hs : Finsupp.degree t.1 + Finsupp.degree t.2 = Finsupp.degree α := by rw [← map_add, he]
    have ht₂ : order t.2 < order α := by change Finsupp.degree t.2 < Finsupp.degree α; omega
    simp [hlower _ ht₂]

theorem vanishesToOrder_rows_iff [Fintype κ]
    {A : ι → κ → (Fin n → ℝ) → ℝ} {u : κ → (Fin n → ℝ) → ℝ}
    (x : Fin n → ℝ) (d : ℕ)
    (hA : ∀ i j, ContDiff ℝ ∞ (A i j)) (hu : ∀ j, ContDiff ℝ ∞ (u j))
    (hinj : Function.Injective (fun v : κ → ℝ => fun i => ∑ j, A i j x * v j)) :
    (∀ i, VanishesToOrder d (fun z => ∑ j, A i j z * u j z) x) ↔
    ∀ j, VanishesToOrder d (u j) x := by
  have hrow (i : ι) (α : MultiIndex n)
      (hl : ∀ j (β : MultiIndex n), order β < order α → smoothCoordinate (u j) x β = 0) :
      smoothCoordinate (fun z => ∑ j, A i j z * u j z) x α =
        ∑ j, A i j x * smoothCoordinate (u j) x α := by
    rw [smoothCoordinate, coordinatePartials_sum _ (fun j => (hA i j).mul (hu j))]
    exact Finset.sum_congr rfl fun j _ => smoothCoordinate_mul_of_lower_zero (hA i j) (hu j) x α (hl j)
  constructor
  · intro hh
    have hall (k : ℕ) : ∀ α : MultiIndex n, order α = k → k ≤ d → ∀ j, smoothCoordinate (u j) x α = 0 := by
      induction k using Nat.strong_induction_on with
      | ind k ih =>
        intro α hk hkd
        have hl (j) (β : MultiIndex n) (hb : order β < order α) :=
          ih (order β) (hk ▸ hb) β rfl ((hk ▸ hb).le.trans hkd) j
        have he : (fun j => smoothCoordinate (u j) x α) = (0 : κ → ℝ) := by
          apply hinj
          funext i
          simpa only [Pi.zero_apply, mul_zero, Finset.sum_const_zero, ← hrow i α hl] using hh i α (hk ▸ hkd)
        exact fun j => congrFun he j
    exact fun j α hhα => hall (order α) α rfl hhα j
  · intro hv i α hα
    rw [hrow i α (fun j β hb => hv j β (hb.le.trans hα))]
    simp [fun j => hv j α hα]

theorem vanishesToOrder_congr {f g : (Fin n → ℝ) → ℝ} {x : Fin n → ℝ}
    (h : f =ᶠ[𝓝 x] g) (d : ℕ) : VanishesToOrder d f x ↔ VanishesToOrder d g x := by
  constructor
  · exact fun hf α hα => (smoothCoordinate_congr h α).symm.trans (hf α hα)
  · exact fun hg α hα => (smoothCoordinate_congr h α).trans (hg α hα)

/-- Open-domain row changes preserve finite-order vanishing. Injectivity is required
only at the center; no derivative of an inverse matrix is used. -/
theorem vanishesToOrder_rows_iff_on [Fintype κ]
    {A : ι → κ → (Fin n → ℝ) → ℝ} {u : κ → (Fin n → ℝ) → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U) (d : ℕ)
    (hA : ∀ i j, ContDiffOn ℝ ∞ (A i j) U) (hu : ∀ j, ContDiffOn ℝ ∞ (u j) U)
    (hinj : Function.Injective (fun v : κ → ℝ => fun i => ∑ j, A i j x * v j)) :
    (∀ i, VanishesToOrder d (fun z => ∑ j, A i j z * u j z) x) ↔
    ∀ j, VanishesToOrder d (u j) x := by
  choose B hB eB using fun i j => exists_contDiff_eventuallyEq_of_contDiffOn hU hx (hA i j)
  choose w hw ew using fun j => exists_contDiff_eventuallyEq_of_contDiffOn hU hx (hu j)
  have he (i : ι) : (fun z => ∑ j, B i j z * w j z) =ᶠ[𝓝 x]
      (fun z => ∑ j, A i j z * u j z) := by
    filter_upwards [eventually_all.mpr (eB i), eventually_all.mpr ew] with z hb hv
    exact Finset.sum_congr rfl fun j _ => congrArg₂ (· * ·) (hb j) (hv j)
  have hi : Function.Injective (fun v : κ → ℝ => fun i => ∑ j, B i j x * v j) := by
    simpa only [fun i j => (eB i j).eq_of_nhds] using hinj
  have hh := vanishesToOrder_rows_iff x d hB hw hi
  constructor
  · intro h j
    exact (vanishesToOrder_congr (ew j) d).mp
      (hh.mp (fun i => (vanishesToOrder_congr (he i) d).mpr (h i)) j)
  · intro h i
    exact (vanishesToOrder_congr (he i) d).mp
      (hh.mpr (fun j => (vanishesToOrder_congr (ew j) d).mpr (h j)) i)

end GenericRigidity.Jets
