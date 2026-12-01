module

public import GenericRigidity.Exceptional.CountableCover
public import Mathlib.RingTheory.Nullstellensatz
public import Mathlib.RingTheory.MvPolynomial.Noetherian

public section

namespace GenericRigidity.Exceptional

open Set MvPolynomial

universe u
variable {σ : Type u} [Fintype σ]

private theorem mem_zeroLocus_add_equation
    {I : Ideal (MvPolynomial σ ℝ)} {p : MvPolynomial σ ℝ} {x : σ → ℝ}
    (hx : x ∈ zeroLocus ℝ I) (hp : eval x p = 0) :
    x ∈ zeroLocus ℝ (I ⊔ Ideal.span {p}) := by
  apply mem_zeroLocus_iff.mpr
  intro q hq
  have hI : I ≤ RingHom.ker (eval x) :=
    fun f hf => RingHom.mem_ker.mpr (mem_zeroLocus_iff.mp hx f hf)
  have hP : Ideal.span {p} ≤ RingHom.ker (eval x) :=
    Ideal.span_le.mpr (singleton_subset_iff.mpr (RingHom.mem_ker.mpr hp))
  exact RingHom.mem_ker.mp ((sup_le hI hP) hq)

private theorem lt_add_equation
    {I : Ideal (MvPolynomial σ ℝ)} {p : MvPolynomial σ ℝ} (hp : p ∉ I) :
    I < I ⊔ Ideal.span {p} := by
  refine lt_of_le_of_ne le_sup_left ?_
  intro he
  apply hp
  rw [he]
  exact Ideal.mem_sup_right (Ideal.subset_span (mem_singleton p))

/-- Noetherian induction from prime regular parts. To cover a real algebraic
set by differentiable charts, it suffices to cover a single nonempty-in-the-ring
principal open of each prime component lying over its defining ideal.
The complement adds one equation and hence strictly enlarges the ideal. -/
theorem exists_countable_differentiable_cover_zeroLocus_of_prime_steps
    (I : Ideal (MvPolynomial σ ℝ)) (d : ℕ)
    (regular : ∀ J : Ideal (MvPolynomial σ ℝ), I ≤ J → J.IsPrime →
      ∃ p : MvPolynomial σ ℝ, p ∉ J ∧
        Nonempty (CountableDifferentiableCover.{u,u} (σ → ℝ) d
          (zeroLocus ℝ J ∩ {x | eval x p ≠ 0}))) :
    Nonempty (CountableDifferentiableCover.{u,u} (σ → ℝ) d (zeroLocus ℝ I)) := by
  classical
  have h : ∀ J : Ideal (MvPolynomial σ ℝ), I ≤ J →
      Nonempty (CountableDifferentiableCover.{u,u} (σ → ℝ) d (zeroLocus ℝ J)) := by
    intro J
    refine wellFounded_gt.induction
      (motive := fun J => I ≤ J →
        Nonempty (CountableDifferentiableCover.{u,u} (σ → ℝ) d (zeroLocus ℝ J))) J ?_
    intro J ih hIJ
    by_cases htop : J = ⊤
    · have hz : zeroLocus ℝ J = ∅ := by
        apply eq_empty_iff_forall_notMem.mpr
        intro x hx
        have h1 : (1 : MvPolynomial σ ℝ) ∈ J := by simp [htop]
        have hv := mem_zeroLocus_iff.mp hx 1 h1
        simpa using hv
      rw [hz]
      exact ⟨CountableDifferentiableCover.empty _ d⟩
    by_cases hjp : J.IsPrime
    · obtain ⟨p, hp, ⟨creg⟩⟩ := regular J hIJ hjp
      obtain ⟨ccrit⟩ := ih _ (lt_add_equation hp) (hIJ.trans le_sup_left)
      refine ⟨(creg.union ccrit).restrict ?_⟩
      intro x hx
      by_cases hev : eval x p = 0
      · exact Or.inr (mem_zeroLocus_add_equation hx hev)
      · exact Or.inl ⟨hx, hev⟩
    · have hprod : ¬ (∀ a b : MvPolynomial σ ℝ, a * b ∈ J → a ∈ J ∨ b ∈ J) :=
        fun h => hjp (Ideal.isPrime_iff.mpr ⟨htop, h _ _⟩)
      push_neg at hprod
      obtain ⟨a, b, hab, ha, hb⟩ := hprod
      obtain ⟨ca⟩ := ih _ (lt_add_equation ha) (hIJ.trans le_sup_left)
      obtain ⟨cb⟩ := ih _ (lt_add_equation hb) (hIJ.trans le_sup_left)
      refine ⟨(ca.union cb).restrict ?_⟩
      intro x hx
      have hev := mem_zeroLocus_iff.mp hx (a * b) hab
      rw [map_mul] at hev
      rcases mul_eq_zero.mp hev with ha' | hb'
      · exact Or.inl (mem_zeroLocus_add_equation hx ha')
      · exact Or.inr (mem_zeroLocus_add_equation hx hb')
  exact h I le_rfl

end GenericRigidity.Exceptional
