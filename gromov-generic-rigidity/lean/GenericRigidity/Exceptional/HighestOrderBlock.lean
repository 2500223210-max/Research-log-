module

public import GenericRigidity.Exceptional.PolynomialDescent
public import GenericRigidity.Exceptional.TotalDerivative
public import GenericRigidity.Exceptional.AugmentedSymbol

/-! The actual highest-derivative block of the first prolonged equation. -/

@[expose] public section

namespace GenericRigidity.Exceptional

open MvPolynomial GenericRigidity.Jets
open scoped BigOperators ContDiff

variable {n q s : ℕ}

local notation "V" => fun n q s => Fin q × JetIndex n s

/-- Differentiation cannot introduce variables in characteristic zero. -/
theorem vars_pderiv_subset {ι : Type*} (R : MvPolynomial ι ℝ) (w : ι) :
    (pderiv w R).vars ⊆ R.vars := by
  intro j hj
  by_contra hn
  have h := pderiv_ne_zero_of_mem_vars hj
  rw [pderiv_comm, pderiv_eq_zero_of_notMem_vars hn, map_zero] at h
  exact h rfl

/-- The chosen component contributes no order-(t+1) variable to the lifted polynomial. -/
theorem notMem_vars_lift_of_maximal {R : MvPolynomial (V n q s) ℝ} {a : Fin q} {t : ℕ}
    (hmax : ∀ w ∈ R.vars, w.1 = a → w.2.val.degree ≤ t)
    (h : V n q (s + 1)) (ha : h.1 = a) (ht : h.2.val.degree = t + 1) :
    h ∉ (rename liftJetVariable R).vars := by
  intro hh
  obtain ⟨w, hw, rfl⟩ := mem_vars_rename _ _ hh
  have hle := hmax w hw ha
  change w.2.val.degree = t + 1 at ht
  omega

/-- Formal differentiation of the total derivative in a top-block variable hits
only the explicit shifted coordinate factors. -/
theorem pderiv_totalDerivative_top {R : MvPolynomial (V n q s) ℝ} {a : Fin q} {t : ℕ}
    (hmax : ∀ w ∈ R.vars, w.1 = a → w.2.val.degree ≤ t)
    (i : Fin n) (h : V n q (s + 1)) (ha : h.1 = a) (ht : h.2.val.degree = t + 1) :
    pderiv h (totalDerivative i R) =
      ∑ w, if nextJetVariable i w = h then rename liftJetVariable (pderiv w R) else 0 := by
  classical
  unfold totalDerivative
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro w _
  have hz := pderiv_eq_zero_of_notMem_vars
    (notMem_vars_lift_of_maximal (R := pderiv w R)
      (fun v hv => hmax v (vars_pderiv_subset R w hv)) h ha ht)
  rw [pderiv_mul, hz, zero_mul, zero_add]
  by_cases he : nextJetVariable i w = h
  · simp [he]
  · simp [he, pderiv_X_of_ne he]

/-- Include variations of the exact symmetric order in the full next jet fiber. -/
noncomputable def highestVariation (a : Fin q) (t : ℕ) :
    ({γ : Fin n →₀ ℕ // γ.degree = t + 1} → ℝ) →ₗ[ℝ] (V n q (s + 1) → ℝ) where
  toFun v h := if h.1 = a then if hd : h.2.val.degree = t + 1 then v ⟨h.2.val, hd⟩ else 0 else 0
  map_add' v w := by funext h; by_cases ha : h.1 = a <;> by_cases hd : h.2.val.degree = t + 1 <;> simp [ha, hd]
  map_smul' c v := by funext h; by_cases ha : h.1 = a <;> by_cases hd : h.2.val.degree = t + 1 <;> simp [ha, hd]

/-- The scalar row of the differential annihilates all top-block directions. -/
theorem fderiv_lift_highestVariation {R : MvPolynomial (V n q s) ℝ} {a : Fin q} {t : ℕ}
    (hmax : ∀ w ∈ R.vars, w.1 = a → w.2.val.degree ≤ t)
    (z : V n q (s+1) → ℝ) (v : {γ : Fin n →₀ ℕ // γ.degree = t+1} → ℝ) :
    fderiv ℝ (fun y => eval y (rename liftJetVariable R)) z (highestVariation a t v) = 0 := by
  classical
  rw [fderiv_eval_apply]
  apply Finset.sum_eq_zero
  intro h _
  by_cases ha : h.1 = a <;> by_cases ht : h.2.val.degree = t+1
  · simp [pderiv_eq_zero_of_notMem_vars (notMem_vars_lift_of_maximal hmax h ha ht)]
  all_goals simp [highestVariation, ha, ht]

/-- The n prolonged rows restricted to the top block, still summed over the bounded
ordinary-jet coordinate type. Off-component and off-degree terms are zero. -/
theorem fderiv_totalDerivative_highestVariation {R : MvPolynomial (V n q s) ℝ}
    {a : Fin q} {t : ℕ} (hmax : ∀ w ∈ R.vars, w.1 = a → w.2.val.degree ≤ t)
    (i : Fin n) (z : V n q (s + 1) → ℝ) (v : {γ : Fin n →₀ ℕ // γ.degree = t + 1} → ℝ) :
    fderiv ℝ (fun y => eval y (totalDerivative i R)) z (highestVariation a t v) =
      ∑ w, eval z (rename liftJetVariable (pderiv w R)) *
        highestVariation a t v (nextJetVariable i w) := by
  classical
  rw [fderiv_eval_apply]
  calc
    _ = ∑ h, ∑ w : V n q s, if nextJetVariable i w = h then
        eval z (rename liftJetVariable (pderiv w R)) * highestVariation a t v h else 0 := by
      apply Finset.sum_congr rfl
      intro h _
      by_cases ha : h.1 = a <;> by_cases ht : h.2.val.degree = t + 1
      · rw [pderiv_totalDerivative_top hmax i h ha ht, map_sum, Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro w _
        split_ifs <;> simp
      all_goals simp [highestVariation, ha, ht]
    _ = _ := by rw [Finset.sum_comm]; simp

/-- Bounded exponents of the chosen exact order, as ordinary multi-indices. -/
noncomputable def highestExponents (n s t : ℕ) : Finset (Fin n →₀ ℕ) :=
  ((Finset.univ : Finset (JetIndex n s)).filter (fun b => b.val.degree = t)).image Subtype.val

/-- The coefficient of the prolonged-equation symbol evaluated at the specified jet. -/
noncomputable def highestCoefficient (R : MvPolynomial (V n q s) ℝ)
    (z : V n q (s + 1) → ℝ) (a : Fin q) (β : Fin n →₀ ℕ) : ℝ :=
  if h : Jets.order β ≤ s then eval z (rename liftJetVariable (pderiv (a, ⟨β, h⟩) R)) else 0

/-- The bounded-coordinate sum is the coefficient-table contraction on degree t. -/
theorem fderiv_totalDerivative_highest_sum {R : MvPolynomial (V n q s) ℝ}
    {a : Fin q} {t : ℕ} (hmax : ∀ w ∈ R.vars, w.1 = a → w.2.val.degree ≤ t)
    (i : Fin n) (z : V n q (s + 1) → ℝ) (v : {γ : Fin n →₀ ℕ // γ.degree = t + 1} → ℝ) :
    fderiv ℝ (fun y => eval y (totalDerivative i R)) z (highestVariation a t v) =
      ∑ β ∈ highestExponents n s t, highestCoefficient R z a β *
        (if h : (β + Finsupp.single i 1).degree = t + 1 then v ⟨_, h⟩ else 0) := by
  classical
  rw [fderiv_totalDerivative_highestVariation hmax, Fintype.sum_prod_type,
    highestExponents, Finset.sum_image]
  rotate_left
  · exact fun _ _ _ _ he => Subtype.ext he
  rw [Finset.sum_filter]
  calc
    _ = ∑ b : JetIndex n s, eval z (rename liftJetVariable (pderiv (a, b) R)) *
          highestVariation a t v (nextJetVariable i (a, b)) := by
        apply Finset.sum_eq_single a
        · intro a' _ ha'
          apply Finset.sum_eq_zero
          intro b _
          simp [highestVariation, nextJetVariable, ha']
        · simp
    _ = _ := by
      apply Finset.sum_congr rfl
      intro b _
      by_cases hb : b.val.degree = t <;>
        simp [highestVariation, nextJetVariable, highestCoefficient, b.property, hb]

/-- The distinguished lower coordinate realizes its evaluated polynomial partial. -/
theorem fderiv_lift_single (R : MvPolynomial (V n q s) ℝ)
    (z : V n q (s + 1) → ℝ) (w : V n q s) :
    fderiv ℝ (fun y => eval y (rename liftJetVariable R)) z
      (Pi.single (liftJetVariable w) 1) = eval z (rename liftJetVariable (pderiv w R)) := by
  classical
  rw [fderiv_eval_apply]
  have hinj : Function.Injective (liftJetVariable (n := n) (q := q) (s := s)) := by
    rintro ⟨a, b⟩ ⟨c, d⟩ he
    exact Prod.ext (congrArg (fun k : V n q (s + 1) => k.1) he) (Subtype.ext (congrArg (fun k : V n q (s + 1) => k.2.val) he))
  simp [Pi.single_apply, ← pderiv_rename hinj]

/-- Surjectivity of the actual scalar and prolonged differential rows on the ordinary
jet fiber at any jet where the selected maximal-order partial is nonzero. -/
theorem jetRows_surjective {R : MvPolynomial (V n q s) ℝ} {a : Fin q} (α : JetIndex n s)
    (hmax : ∀ w ∈ R.vars, w.1 = a → w.2.val.degree ≤ α.val.degree)
    (z : V n q (s + 1) → ℝ) (hn : eval z (rename liftJetVariable (pderiv (a, α) R)) ≠ 0) :
    Function.Surjective
      ((fderiv ℝ (fun y => eval y (rename liftJetVariable R)) z).toLinearMap.prod
       (LinearMap.pi fun i : Fin n =>
        (fderiv ℝ (fun y => eval y (totalDerivative i R)) z).toLinearMap)) := by
  classical
  have ht : ∀ β ∈ highestExponents n s α.val.degree, β.degree = α.val.degree := by
    intro β hβ
    obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp hβ
    exact (Finset.mem_filter.mp hb).2
  apply augmentedSymbol_surjective_of_coefficient_table
    (highestExponents n s α.val.degree) (highestCoefficient R z a) ht
    _ _ (highestVariation a α.val.degree) (Pi.single (liftJetVariable (a, α)) 1) α.val
  · exact Finset.mem_image.mpr ⟨α, Finset.mem_filter.mpr ⟨Finset.mem_univ _, rfl⟩, rfl⟩
  · simpa [highestCoefficient, α.property] using fderiv_lift_single R z (a, α)
  · simpa [highestCoefficient, α.property] using hn
  · exact fderiv_lift_highestVariation hmax z
  · intro v i
    exact fderiv_totalDerivative_highest_sum hmax i z v

/-- The scalar equation and all its first total derivatives on one jet fiber. -/
noncomputable def prolongedEquation (R : MvPolynomial (V n q s) ℝ)
    (y : V n q (s + 1) → ℝ) : ℝ × (Fin n → ℝ) :=
  (eval y (rename liftJetVariable R), fun i => eval y (totalDerivative i R))

/-- The full map of equations is smooth on the next jet fiber. -/
theorem contDiff_prolongedEquation (R : MvPolynomial (V n q s) ℝ) :
    ContDiff ℝ ∞ (prolongedEquation R) := by
  apply ContDiff.prodMk
  · exact contDiff_eval_coordinates (u := id) (contDiff_apply ℝ _) _
  · exact contDiff_pi.mpr fun _ => contDiff_eval_coordinates (u := id) (contDiff_apply ℝ _) _

/-- The differential of the actual prolonged equation is onto at the indicated jet. -/
theorem fderiv_prolongedEquation_surjective {R : MvPolynomial (V n q s) ℝ} {a : Fin q}
    (α : JetIndex n s) (hmax : ∀ w ∈ R.vars, w.1 = a → w.2.val.degree ≤ α.val.degree)
    (z : V n q (s + 1) → ℝ) (hn : eval z (rename liftJetVariable (pderiv (a, α) R)) ≠ 0) :
    Function.Surjective (fderiv ℝ (prolongedEquation R) z) := by
  have hd (P : MvPolynomial (V n q (s + 1)) ℝ) :
      DifferentiableAt ℝ (fun y => eval y P) z :=
    (contDiff_eval_coordinates (u := id) (contDiff_apply ℝ _) P).differentiable (by simp) z
  have h := (hd (rename liftJetVariable R)).hasFDerivAt.prodMk
    (hasFDerivAt_pi.mpr fun i : Fin n => (hd (totalDerivative i R)).hasFDerivAt)
  rw [show fderiv ℝ (prolongedEquation R) z = _ from h.fderiv]
  exact jetRows_surjective α hmax z hn

/-- Linear codimension at the regular points of the joint equations. -/
theorem finrank_quotKer_fderiv_prolongedEquation {R : MvPolynomial (V n q s) ℝ} {a : Fin q}
    (α : JetIndex n s) (hmax : ∀ w ∈ R.vars, w.1 = a → w.2.val.degree ≤ α.val.degree)
    (z : V n q (s + 1) → ℝ) (hn : eval z (rename liftJetVariable (pderiv (a, α) R)) ≠ 0) :
    Module.finrank ℝ ((V n q (s + 1) → ℝ) ⧸
      LinearMap.ker (fderiv ℝ (prolongedEquation R) z).toLinearMap) = n + 1 := by
  let L := (fderiv ℝ (prolongedEquation R) z).toLinearMap
  change Module.finrank ℝ (_ ⧸ LinearMap.ker L) = n + 1
  rw [L.quotKerEquivRange.finrank_eq, LinearMap.range_eq_top.mpr
    (show Function.Surjective L from fderiv_prolongedEquation_surjective α hmax z hn)]
  simp [Module.finrank_prod, Nat.add_comm]

end GenericRigidity.Exceptional
