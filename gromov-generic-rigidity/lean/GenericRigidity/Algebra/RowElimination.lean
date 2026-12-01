module

public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.Prod
public import Mathlib.Basic.Real.Basic

/-! Block elimination and the exact change between row systems with equal kernel. -/

@[expose] public noncomputable section

namespace GenericRigidity.Algebra.RowElimination

variable {V W Z T : Type*}
variable [AddCommGroup V] [Module ℝ V] [AddCommGroup W] [Module ℝ W]
variable [AddCommGroup Z] [Module ℝ Z] [AddCommGroup T] [Module ℝ T]

/-- The remaining row block after eliminating the invertible selected block. -/
def eliminate (A : V ≃ₗ[ℝ] W) (B : V →ₗ[ℝ] Z) : W × Z →ₗ[ℝ] Z :=
  LinearMap.snd ℝ W Z - B.comp (A.symm.toLinearMap.comp (LinearMap.fst ℝ W Z))

@[simp] theorem eliminate_apply (A : V ≃ₗ[ℝ] W) (B : V →ₗ[ℝ] Z) (p : W × Z) :
    eliminate A B p = p.2 - B (A.symm p.1) := rfl

@[simp] theorem eliminate_graph (A : V ≃ₗ[ℝ] W) (B : V →ₗ[ℝ] Z) (v : V) :
    eliminate A B (A v, B v) = 0 := by simp

@[simp] theorem eliminate_inr (A : V ≃ₗ[ℝ] W) (B : V →ₗ[ℝ] Z) (z : Z) :
    eliminate A B (0, z) = z := by simp

theorem eliminate_surjective (A : V ≃ₗ[ℝ] W) (B : V →ₗ[ℝ] Z) :
    Function.Surjective (eliminate A B) := fun z => ⟨(0, z), eliminate_inr A B z⟩

/-- Elimination vanishes exactly on the column space of the original two blocks. -/
theorem ker_eliminate (A : V ≃ₗ[ℝ] W) (B : V →ₗ[ℝ] Z) :
    LinearMap.ker (eliminate A B) = LinearMap.range (A.toLinearMap.prod B) := by
  ext p
  constructor
  · intro hp
    have hz : p.2 = B (A.symm p.1) := sub_eq_zero.mp hp
    refine ⟨A.symm p.1, ?_⟩
    exact Prod.ext (A.apply_symm_apply p.1) hz.symm
  · rintro ⟨v, rfl⟩
    exact eliminate_graph A B v

/-- Restrict the constraint rows to the complementary columns. -/
def remainingRows (C : W × Z →ₗ[ℝ] T) : Z →ₗ[ℝ] T :=
  C.comp (LinearMap.inr ℝ W Z)

@[simp] theorem remainingRows_apply (C : W × Z →ₗ[ℝ] T) (z : Z) :
    remainingRows C z = C (0, z) := rfl

/-- No dimension or surjectivity premise is needed for the factorization itself. -/
theorem factor_of_annihilates_graph (A : V ≃ₗ[ℝ] W) (B : V →ₗ[ℝ] Z)
    (C : W × Z →ₗ[ℝ] T) (hC : ∀ v : V, C (A v, B v) = 0) :
    C = (remainingRows C).comp (eliminate A B) := by
  apply LinearMap.ext
  intro p
  have hp : p = (A (A.symm p.1), B (A.symm p.1)) + (0, eliminate A B p) := by
    apply Prod.ext
    · simp
    · simp only [Prod.snd_add, eliminate_apply]
      abel
  calc
    C p = C ((A (A.symm p.1), B (A.symm p.1)) + (0, eliminate A B p)) := congrArg C hp
    _ = C (A (A.symm p.1), B (A.symm p.1)) + C (0, eliminate A B p) := C.map_add _ _
    _ = (remainingRows C).comp (eliminate A B) p := by rw [hC]; simp

theorem factor_of_ker_le (A : V ≃ₗ[ℝ] W) (B : V →ₗ[ℝ] Z)
    (C : W × Z →ₗ[ℝ] T) (hker : LinearMap.ker (eliminate A B) ≤ LinearMap.ker C) :
    C = (remainingRows C).comp (eliminate A B) :=
  factor_of_annihilates_graph A B C (fun v => hker (eliminate_graph A B v))

theorem remainingRows_injective (A : V ≃ₗ[ℝ] W) (B : V →ₗ[ℝ] Z)
    (C : W × Z →ₗ[ℝ] T) (hker : LinearMap.ker C ≤ LinearMap.ker (eliminate A B)) :
    Function.Injective (remainingRows C) := by
  intro z w hzw
  have hz : C (0, z - w) = 0 := by
    have hsub := (remainingRows C).map_sub z w
    simpa only [remainingRows_apply, hzw, sub_self] using hsub
  have he := hker hz
  have hzero : z - w = 0 := by simpa using he
  exact sub_eq_zero.mp hzero

/-- Equal kernels make the complementary-column restriction an actual invertible
row change, when both systems have the same finite number of output coordinates. -/
def rowEquiv [FiniteDimensional ℝ Z] (A : V ≃ₗ[ℝ] W) (B : V →ₗ[ℝ] Z)
    (C : W × Z →ₗ[ℝ] Z) (hker : LinearMap.ker C = LinearMap.ker (eliminate A B)) : Z ≃ₗ[ℝ] Z :=
  LinearEquiv.ofInjectiveEndo (remainingRows C) (remainingRows_injective A B C hker.le)

@[simp] theorem rowEquiv_apply [FiniteDimensional ℝ Z] (A : V ≃ₗ[ℝ] W) (B : V →ₗ[ℝ] Z)
    (C : W × Z →ₗ[ℝ] Z) (hker : LinearMap.ker C = LinearMap.ker (eliminate A B)) (z : Z) :
    rowEquiv A B C hker z = C (0, z) := rfl

theorem factor_of_ker_eq [FiniteDimensional ℝ Z] (A : V ≃ₗ[ℝ] W) (B : V →ₗ[ℝ] Z)
    (C : W × Z →ₗ[ℝ] Z) (hker : LinearMap.ker C = LinearMap.ker (eliminate A B)) :
    C = (rowEquiv A B C hker).toLinearMap.comp (eliminate A B) :=
  factor_of_ker_le A B C hker.ge

theorem inverse_factor_of_ker_eq [FiniteDimensional ℝ Z] (A : V ≃ₗ[ℝ] W) (B : V →ₗ[ℝ] Z)
    (C : W × Z →ₗ[ℝ] Z) (hker : LinearMap.ker C = LinearMap.ker (eliminate A B)) :
    eliminate A B = (rowEquiv A B C hker).symm.toLinearMap.comp C := by
  apply LinearMap.ext
  intro p
  have h := LinearMap.congr_fun (factor_of_ker_eq A B C hker) p
  change C p = rowEquiv A B C hker (eliminate A B p) at h
  exact ((rowEquiv A B C hker).symm_apply_apply (eliminate A B p)).symm.trans
    (congrArg (rowEquiv A B C hker).symm h.symm)

end GenericRigidity.Algebra.RowElimination
