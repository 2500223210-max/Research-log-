module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.Normed.Lp.ProdLp
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
public import Mathlib.LinearAlgebra.Isomorphisms

public section

namespace GenericRigidity

open scoped InnerProductSpace

variable {X E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E]

/-- Families with the same Gram entries are carried into one another by a single
ambient orthogonal transformation. No spanning or independence hypothesis is needed. -/
theorem exists_orthogonal_of_inner_eq (u v : X → E)
    (h : ∀ x y, ⟪u x, u y⟫_ℝ = ⟪v x, v y⟫_ℝ) :
    ∃ Q : E ≃ₗᵢ[ℝ] E, ∀ x, Q (u x) = v x := by
  classical
  let A := Finsupp.linearCombination ℝ u
  let B := Finsupp.linearCombination ℝ v
  have hnorm (c : X →₀ ℝ) : ‖A c‖ = ‖B c‖ := by
    simp only [A, B, norm_eq_sqrt_real_inner, Finsupp.linearCombination_apply,
      Finsupp.sum_inner, Finsupp.inner_sum, real_inner_smul_left, real_inner_smul_right, h]
  have hker : LinearMap.ker A.rangeRestrict ≤ LinearMap.ker B := by
    intro c hc
    have hAc : A c = 0 := congrArg Subtype.val (LinearMap.mem_ker.mp hc)
    apply LinearMap.mem_ker.mpr
    exact norm_eq_zero.mp (by rw [← hnorm, hAc, norm_zero])
  let L : LinearMap.range A →ₗ[ℝ] E :=
    LinearMap.liftOfSurjective A.surjective_rangeRestrict ⟨B, hker⟩
  have hL (c : X →₀ ℝ) : L (A.rangeRestrict c) = B c :=
    LinearMap.equivOfSurjective_apply A.surjective_rangeRestrict hker
  let I : LinearMap.range A →ₗᵢ[ℝ] E :=
    { L with
      norm_map' := by
        intro z
        obtain ⟨c, rfl⟩ := A.surjective_rangeRestrict z
        change ‖L (A.rangeRestrict c)‖ = ‖A c‖
        rw [hL, hnorm] }
  let Q := LinearIsometryEquiv.ofSurjective I.extend
    (LinearMap.surjective_of_injective (f := I.extend.toLinearMap) I.extend.injective)
  refine ⟨Q, fun x ↦ ?_⟩
  have hQ (c : X →₀ ℝ) : Q (A c) = B c := by
    change I.extend (A.rangeRestrict c : LinearMap.range A) = B c
    rw [LinearIsometry.extend_apply]
    exact hL c
  simpa [A, B] using hQ (Finsupp.single x 1)

/-- Equal pairwise Euclidean distances on an arbitrary source determine a family up to
one ambient Euclidean motion. This is the chord-length step in the padding argument. -/
theorem exists_motion_of_dist_eq (f g : X → E)
    (h : ∀ x y, dist (f x) (f y) = dist (g x) (g y)) :
    ∃ (Q : E ≃ₗᵢ[ℝ] E) (b : E), ∀ x, g x = Q (f x) + b := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he =>
    exact ⟨LinearIsometryEquiv.refl ℝ E, 0, fun x ↦ (he.false x).elim⟩
  | inr he =>
    obtain ⟨x₀⟩ := he
    have hnorm (x y : X) : ‖f x - f y‖ = ‖g x - g y‖ := by
      simpa only [dist_eq_norm] using h x y
    have hgram (x y : X) :
        ⟪f x - f x₀, f y - f x₀⟫_ℝ = ⟪g x - g x₀, g y - g x₀⟫_ℝ := by
      simp only [real_inner_eq_norm_mul_self_add_norm_mul_self_sub_norm_sub_mul_self_div_two,
        sub_sub_sub_cancel_right, hnorm]
    obtain ⟨Q, hQ⟩ := exists_orthogonal_of_inner_eq
      (fun x ↦ f x - f x₀) (fun x ↦ g x - g x₀) hgram
    refine ⟨Q, g x₀ - Q (f x₀), fun x ↦ ?_⟩
    have hx : Q (f x) - Q (f x₀) = g x - g x₀ := by
      simpa only [map_sub] using hQ x
    calc
      g x = (g x - g x₀) + g x₀ := (sub_add_cancel _ _).symm
      _ = (Q (f x) - Q (f x₀)) + g x₀ := by rw [hx]
      _ = Q (f x) + (g x₀ - Q (f x₀)) := by
        simp only [sub_eq_add_neg, add_assoc, add_comm (-Q (f x₀)) (g x₀)]

/-- If two maps differ by an ambient motion after adjoining the same padding map,
they already differ by a motion in the original Euclidean target. -/
theorem exists_motion_of_common_padding {H : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H]
    (f g : X → E) (h : X → H)
    (Q : WithLp 2 (E × H) ≃ₗᵢ[ℝ] WithLp 2 (E × H)) (b : WithLp 2 (E × H))
    (hp : ∀ x, WithLp.toLp 2 (g x, h x) = Q (WithLp.toLp 2 (f x, h x)) + b) :
    ∃ (R : E ≃ₗᵢ[ℝ] E) (a : E), ∀ x, g x = R (f x) + a := by
  apply exists_motion_of_dist_eq
  intro x y
  have hd : dist (WithLp.toLp 2 (g x, h x)) (WithLp.toLp 2 (g y, h y)) =
      dist (WithLp.toLp 2 (f x, h x)) (WithLp.toLp 2 (f y, h y)) := by
    rw [hp x, hp y, dist_add_right, Q.dist_map]
  have hs := congrArg (fun d : ℝ ↦ d ^ 2) hd.symm
  simp only [dist_eq_norm, WithLp.prod_norm_sq_eq_of_L2, WithLp.sub_fst, WithLp.sub_snd,
    WithLp.toLp_fst, WithLp.toLp_snd, add_left_inj] at hs
  simpa only [dist_eq_norm] using (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp hs

end GenericRigidity
