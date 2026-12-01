module

public import GenericRigidity.Local.HessianGraphPolynomial
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Data.Sym.Card

public section

open scoped BigOperators
open MvPolynomial

namespace GenericRigidity

variable {ι K : Type*} [Field K]

/-- Symmetric coordinate arrays, including all diagonal entries. -/
@[expose] def HessianSymmetricForms (ι K : Type*) [Field K] :
    Submodule K (ι → ι → K) where
  carrier := { b | ∀ i j, b i j = b j i }
  zero_mem' := by intro i j; rfl
  add_mem' {b c} hb hc := by
    intro i j
    change b i j + c i j = b j i + c j i
    rw [hb i j, hc i j]
  smul_mem' d b hb := by
    intro i j
    change d * b i j = d * b j i
    rw [hb i j]

/-- The diagonal and weighted mixed equations as a single linear map on the
space of symmetric forms. -/
def hessianGraphConstraintMap (k : ℕ) :
    HessianSymmetricForms (HessianGraphCoord k) K →ₗ[K] (HessianGraphCoord k → K) × K where
  toFun b := ((fun i => b.val i i), weightedHessianEntries hessianGraphWeight b.val)
  map_add' b c := by
    apply Prod.ext
    · rfl
    · change weightedHessianEntries hessianGraphWeight (b.val + c.val) =
        weightedHessianEntries hessianGraphWeight b.val + weightedHessianEntries hessianGraphWeight c.val
      simp only [weightedHessianEntries, Pi.add_apply, mul_add, Finset.sum_add_distrib]
  map_smul' a b := by
    apply Prod.ext
    · rfl
    · change weightedHessianEntries hessianGraphWeight (a • b.val) =
        a * weightedHessianEntries hessianGraphWeight b.val
      simp only [weightedHessianEntries, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i _
      apply Finset.sum_congr rfl
      intro j _
      ring

/-- The normal Hessian space of the polynomial graph at one. -/
def hessianGraphNormalSpace (k : ℕ) : Submodule K (HessianSymmetricForms (HessianGraphCoord k) K) :=
  (hessianGraphConstraintMap k).ker

theorem mem_hessianGraphNormalSpace_iff {k : ℕ} (b : HessianSymmetricForms (HessianGraphCoord k) K) :
    b ∈ hessianGraphNormalSpace k ↔
      (∀ i, b.val i i = 0) ∧ weightedHessianEntries hessianGraphWeight b.val = 0 := by
  change ((fun i => b.val i i), weightedHessianEntries hessianGraphWeight b.val) = (0, 0) ↔ _
  rw [Prod.mk.injEq, funext_iff]
  rfl

/-- The graph diagonal equations and weighted equation are independent. -/
theorem hessianGraphConstraintMap_surjective [NeZero (2 : K)] (k : ℕ) :
    Function.Surjective (hessianGraphConstraintMap (K := K) k) := by
  classical
  rintro ⟨d, c⟩
  let a : HessianSymmetricForms (HessianGraphCoord k) K :=
    ⟨fun i j => if i = j then d i else 0, by
      intro i j
      by_cases h : i = j
      · subst j
        rfl
      · simp [h, Ne.symm h]⟩
  obtain ⟨b, hsym, hdiag, hb⟩ := hessian_graph_pencil_nonzero (K := K) k
  let bS : HessianSymmetricForms (HessianGraphCoord k) K := ⟨b, hsym⟩
  have ha : hessianGraphConstraintMap k a = (d, 0) := by
    apply Prod.ext
    · funext i
      exact if_pos rfl
    · change weightedHessianEntries hessianGraphWeight a.val = 0
      apply Finset.sum_eq_zero
      intro i _
      apply Finset.sum_eq_zero
      intro j _
      by_cases h : i = j
      · subst j
        simp [hessianGraphWeight_diag]
      · change hessianGraphWeight i j * (if i = j then d i else 0) = 0
        simp [h]
  have hBS : hessianGraphConstraintMap k bS = (0, weightedHessianEntries hessianGraphWeight b) := by
    apply Prod.ext
    · funext i
      exact hdiag i
    · rfl
  refine ⟨a + (c / weightedHessianEntries hessianGraphWeight b) • bS, ?_⟩
  rw [map_add, map_smul, ha, hBS]
  apply Prod.ext
  · simp
  · simp [div_mul_cancel₀ _ hb]

/-- The graph normal Hessians have codimension (n+1) inside the symmetric
forms, with (n) the number of graph source coordinates. -/
theorem hessianGraphNormalSpace_finrank_add_codim [NeZero (2 : K)] (k : ℕ) :
    Module.finrank K (hessianGraphNormalSpace (K := K) k) +
      (Fintype.card (HessianGraphCoord k) + 1) =
      Module.finrank K (HessianSymmetricForms (HessianGraphCoord k) K) := by
  let L := hessianGraphConstraintMap (K := K) k
  have hr := @LinearMap.finrank_range_add_finrank_ker K
    (HessianSymmetricForms (HessianGraphCoord k) K) _ _ _ _ (Submodule.module _)
    ((HessianGraphCoord k → K) × K) _ _ _ L
  have hR : L.range = ⊤ :=
    LinearMap.range_eq_top.mpr (hessianGraphConstraintMap_surjective (K := K) k)
  have hRdim : Module.finrank K ↥L.range = Fintype.card (HessianGraphCoord k) + 1 := by
    calc
      _ = Module.finrank K ↥(⊤ : Submodule K ((HessianGraphCoord k → K) × K)) :=
        congrArg (fun s : Submodule K ((HessianGraphCoord k → K) × K) => Module.finrank K ↥s) hR
      _ = _ := by
        rw [finrank_top, Module.finrank_prod, Module.finrank_fintype_fun_eq_card, Module.finrank_self]
  have hrank := (congrArg (· + Module.finrank K ↥L.ker) hRdim.symm).trans hr
  simpa [hessianGraphNormalSpace, L, add_comm] using hrank


/-- Unordered pairs index the independent entries of a symmetric form. -/
@[expose] def hessianSymmetricFormsEquiv (ι K : Type*) [Field K] :
    HessianSymmetricForms ι K ≃ₗ[K] (Sym2 ι → K) where
  toEquiv := Sym2.lift
  map_add' b c := by
    funext s
    induction s using Sym2.ind with
    | _ i j => rfl
  map_smul' a b := by
    funext s
    induction s using Sym2.ind with
    | _ i j => rfl

@[simp] theorem hessianSymmetricFormsEquiv_apply_mk
    (b : HessianSymmetricForms ι K) (i j : ι) :
    hessianSymmetricFormsEquiv ι K b (Sym2.mk i j) = b.val i j :=
  Sym2.lift_mk b i j

@[simp] theorem hessianSymmetricFormsEquiv_symm_val
    (b : Sym2 ι → K) (i j : ι) :
    ((hessianSymmetricFormsEquiv ι K).symm b).val i j = b (Sym2.mk i j) :=
  Sym2.coe_lift_symm_apply b i j
theorem hessianSymmetricForms_finrank [Fintype ι] :
    Module.finrank K (HessianSymmetricForms ι K) =
      Nat.choose (Fintype.card ι + 1) 2 := by
  classical
  rw [(hessianSymmetricFormsEquiv ι K).finrank_eq,
    Module.finrank_fintype_fun_eq_card, Sym2.card]

/-- The covector product as a linear map taking values in symmetric forms. -/
@[expose] def hessianCovectorLinear (x : ι → K) : (ι → K) →ₗ[K] HessianSymmetricForms ι K where
  toFun η := ⟨hessianCovectorProduct x η, fun i j => by unfold hessianCovectorProduct; ring⟩
  map_add' a b := by
    apply Subtype.ext
    funext i j
    change hessianCovectorProduct x (a + b) i j =
      hessianCovectorProduct x a i j + hessianCovectorProduct x b i j
    simp only [hessianCovectorProduct, Pi.add_apply]
    ring
  map_smul' c b := by
    apply Subtype.ext
    funext i j
    change hessianCovectorProduct x (c • b) i j = c * hessianCovectorProduct x b i j
    simp only [hessianCovectorProduct, Pi.smul_apply, smul_eq_mul]
    ring

@[simp] theorem hessianCovectorLinear_apply_val (x η : ι → K) (i j : ι) :
    (hessianCovectorLinear x η).val i j = hessianCovectorProduct x η i j :=
  rfl
theorem hessianCovectorLinear_injective [NeZero (2 : K)] (x : ι → K)
    (hx : ∀ i, x i ≠ 0) : Function.Injective (hessianCovectorLinear x) := by
  intro η θ h
  funext i
  have hi := congrFun (congrFun (congrArg Subtype.val h) i) i
  change hessianCovectorProduct x η i i = hessianCovectorProduct x θ i i at hi
  rw [hessianCovectorProduct_diag, hessianCovectorProduct_diag] at hi
  exact mul_left_cancel₀ (NeZero.ne (2 : K)) (mul_right_cancel₀ (hx i) hi)

theorem hessianGraphNormalSpace_inf_covectorLinear_eq_bot [NeZero (2 : K)] {k : ℕ}
    (x : HessianGraphCoord k → K) (hx : ∀ i, x i ≠ 0) :
    hessianGraphNormalSpace k ⊓ (hessianCovectorLinear x).range = ⊥ := by
  classical
  rw [Submodule.eq_bot_iff]
  intro b hb
  obtain ⟨hH, η, rfl⟩ := hb
  have hdiag := ((mem_hessianGraphNormalSpace_iff _).mp hH).1
  have ha : η = 0 := hessianCovectorProduct_eq_zero_of_diag x η hx hdiag
  simp [ha]

/-- Every covector with all coordinates nonzero produces a true hyperplane. -/
theorem hessianGraphNormalSpace_sup_covectorLinear_finrank_add_one [NeZero (2 : K)] {k : ℕ}
    (x : HessianGraphCoord k → K) (hx : ∀ i, x i ≠ 0) :
    Module.finrank K ↥(hessianGraphNormalSpace k ⊔ (hessianCovectorLinear x).range) + 1 =
      Module.finrank K (HessianSymmetricForms (HessianGraphCoord k) K) := by
  have hs := @Submodule.finrank_sup_add_finrank_inf_eq K
    (HessianSymmetricForms (HessianGraphCoord k) K) _ _ (Submodule.module _)
    (hessianGraphNormalSpace k) (hessianCovectorLinear x).range _ _
  have hi : Module.finrank K ↥(hessianGraphNormalSpace k ⊓ (hessianCovectorLinear x).range) = 0 :=
    (congrArg (fun s : Submodule K ↥(HessianSymmetricForms (HessianGraphCoord k) K) =>
      Module.finrank K ↥s) (hessianGraphNormalSpace_inf_covectorLinear_eq_bot x hx)).trans
      (finrank_bot K _)
  have hcov : Module.finrank K ↥(hessianCovectorLinear x).range =
      Fintype.card (HessianGraphCoord k) :=
    (LinearMap.finrank_range_of_inj (hessianCovectorLinear_injective x hx)).trans
      (Module.finrank_fintype_fun_eq_card K)
  have hsum := (congrArg (Module.finrank K ↥(hessianGraphNormalSpace k ⊔
    (hessianCovectorLinear x).range) + ·) hi.symm).trans
    (hs.trans (congrArg (Module.finrank K ↥(hessianGraphNormalSpace (K := K) k) + ·) hcov))
  change Module.finrank K ↥(hessianGraphNormalSpace k ⊔ (hessianCovectorLinear x).range) + 0 =
    Module.finrank K ↥(hessianGraphNormalSpace (K := K) k) + Fintype.card (HessianGraphCoord k)
    at hsum
  have hc := hessianGraphNormalSpace_finrank_add_codim (K := K) k
  omega


/-- A principal-open family of these hyperplanes has precisely the normal
Hessian space as its intersection. -/
theorem hessianGraphNormalSpace_common_sup_iff [Infinite K] {k : ℕ}
    (b : HessianSymmetricForms (HessianGraphCoord k) K)
    {P : MvPolynomial (HessianGraphCoord k) K} (hP : P ≠ 0) :
    (∀ x : HessianGraphCoord k → K, eval x P ≠ 0 → (∀ i, x i ≠ 0) →
      b ∈ hessianGraphNormalSpace k ⊔ (hessianCovectorLinear x).range) ↔
        b ∈ hessianGraphNormalSpace k := by
  constructor
  · intro h
    apply (mem_hessianGraphNormalSpace_iff b).mpr
    apply (hessian_graph_recovery b.val hP).mp
    intro x hPx hx
    obtain ⟨a, ha, c, hc, hsum⟩ := Submodule.mem_sup.mp (h x hPx hx)
    obtain ⟨η, rfl⟩ := hc
    obtain ⟨had, haw⟩ := (mem_hessianGraphNormalSpace_iff a).mp ha
    exact ⟨a.val, η, had, haw, (congrArg Subtype.val hsum).symm⟩
  · intro h x _ _
    exact Submodule.mem_sup.mpr ⟨b, h, 0, Submodule.zero_mem _, add_zero _⟩

/-- The fixed normal submodule consists of the Hessians of the actual vertical
graph coordinate combinations. -/
theorem hessianGraphNormalSpace_mem_iff_polynomial [NeZero (2 : K)] {k : ℕ}
    (b : HessianSymmetricForms (HessianGraphCoord k) K) :
    b ∈ hessianGraphNormalSpace k ↔
      ∃ (p : Fin k → Fin k → K) (q r : Fin k → K),
        (∀ i j, p i j = p j i) ∧ (∀ i, p i i = 0) ∧
        polynomialHessianAtOne (polynomialGraphCombination p q r) = b.val :=
  (mem_hessianGraphNormalSpace_iff b).trans (polynomial_graph_hessian_span_iff b.val b.property).symm

end GenericRigidity








