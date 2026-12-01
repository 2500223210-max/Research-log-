module

public import GenericRigidity.Jets.Basic
public import Mathlib.Data.Finsupp.Multiset
public import Mathlib.Data.Sym.Card
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Isomorphisms
public import Mathlib.LinearAlgebra.Matrix.Rank

/-! Exact coordinate kernel and quotient of scalar first and second ordinary jet rows. -/

@[expose] public noncomputable section

namespace GenericRigidity.Jets.ScalarCriticalJet

open Set

abbrev Selected (n s : ℕ) := {j : JetIndex n s // order j.val = 1 ∨ order j.val = 2}
abbrev Free (n s : ℕ) := {j : JetIndex n s // ¬(order j.val = 1 ∨ order j.val = 2)}

theorem free_order {n s : ℕ} (j : Free n s) : order j.val.val = 0 ∨ 3 ≤ order j.val.val := by
  have h := j.property
  omega

def restriction (n s : ℕ) : OrdinaryJet n 1 s →ₗ[ℝ] (Selected n s → ℝ) where
  toFun J j := J 0 j.val
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

abbrev critical (n s : ℕ) := LinearMap.ker (restriction n s)

theorem span_ne_top_iff_mem_critical {n s : ℕ} (J : OrdinaryJet n 1 s) :
    Submodule.span ℝ (range (restriction n s J)) ≠ ⊤ ↔ J ∈ critical n s := by
  constructor
  · intro hn
    change restriction n s J = 0
    funext j
    by_contra hj
    apply hn
    apply top_unique
    intro x _
    have h := (Submodule.span ℝ (range (restriction n s J))).smul_mem
      (x / restriction n s J j) (Submodule.subset_span (mem_range_self j))
    simpa [smul_eq_mul, div_mul_cancel₀ _ hj] using h
  · intro h
    change restriction n s J = 0 at h
    rw [h]
    intro he
    have hz : Submodule.span ℝ (range (0 : Selected n s → ℝ)) ≤ ⊥ := by
      apply Submodule.span_le.mpr
      rintro _ ⟨j,rfl⟩
      rfl
    rw [he] at hz
    exact bot_ne_top (top_unique hz)

/-- The one-column row matrix contains the actual primary jet entries at precisely
the first and second slots. Its rank drops exactly on the linear critical subspace. -/
theorem rank_lt_one_iff_mem_critical {n s : ℕ} (J : OrdinaryJet n 1 s) :
    (Matrix.of (fun (j : Selected n s) (a : Fin 1) => J a j.val)).rank < 1 ↔ J ∈ critical n s := by
  let H := Matrix.of (fun (j : Selected n s) (a : Fin 1) => J a j.val)
  change H.rank < 1 ↔ restriction n s J = 0
  rw [Nat.lt_one_iff, Matrix.rank_eq_finrank_span_row, Submodule.finrank_eq_zero]
  constructor
  · intro h
    funext j
    have hj : H.row j ∈ Submodule.span ℝ (range H.row) := Submodule.subset_span (mem_range_self j)
    rw [h, Submodule.mem_bot] at hj
    exact congrFun hj 0
  · intro h
    apply le_antisymm _ bot_le
    apply Submodule.span_le.mpr
    rintro _ ⟨j,rfl⟩
    change H.row j = 0
    funext a
    have ha : a = 0 := Subsingleton.elim _ _
    subst a
    exact congrFun h j

def freeExtension (n s : ℕ) : (Free n s → ℝ) →ₗ[ℝ] OrdinaryJet n 1 s where
  toFun v _ j := if h : order j.val = 1 ∨ order j.val = 2 then 0 else v ⟨j,h⟩
  map_add' _ _ := by funext a j; split <;> simp_all
  map_smul' _ _ := by funext a j; split <;> simp_all

theorem freeExtension_mem (n s : ℕ) (v : Free n s → ℝ) : freeExtension n s v ∈ critical n s := by
  funext j
  simp [restriction,freeExtension,j.property]

def freeEquiv (n s : ℕ) : (Free n s → ℝ) ≃ₗ[ℝ] critical n s where
  toFun v := ⟨freeExtension n s v,freeExtension_mem n s v⟩
  invFun J j := J.val 0 j.val
  left_inv v := by funext j; simp [freeExtension,j.property]
  right_inv J := by
    apply Subtype.ext
    funext a j
    have h0 : a = 0 := Subsingleton.elim _ _
    subst a
    by_cases h : order j.val = 1 ∨ order j.val = 2
    · have hj := congrFun (LinearMap.mem_ker.mp J.property) (⟨j,h⟩ : Selected n s)
      simpa [freeExtension,h,restriction] using hj.symm
    · simp [freeExtension,h]
  map_add' _ _ := Subtype.ext ((freeExtension n s).map_add _ _)
  map_smul' _ _ := Subtype.ext ((freeExtension n s).map_smul _ _)

theorem freeExtension_injective (n s : ℕ) : Function.Injective (freeExtension n s) := by
  intro v w h
  exact (freeEquiv n s).injective (Subtype.ext h)

theorem range_freeExtension (n s : ℕ) : LinearMap.range (freeExtension n s) = critical n s := by
  ext J
  constructor
  · rintro ⟨v,rfl⟩
    exact freeExtension_mem n s v
  · intro h
    obtain ⟨v,hv⟩ := (freeEquiv n s).surjective ⟨J,h⟩
    exact ⟨v,congrArg Subtype.val hv⟩

def quotientEquiv (n s : ℕ) :
    (OrdinaryJet n 1 s ⧸ critical n s) ≃ₗ[ℝ] (Selected n s → ℝ) :=
  (restriction n s).quotKerEquivOfSurjective (by
    intro v
    refine ⟨fun _ j => if h : order j.val = 1 ∨ order j.val = 2 then v ⟨j,h⟩ else 0,?_⟩
    funext j
    simp [restriction,j.property])

def degreeSplit (n : ℕ) {s : ℕ} (hs : 2 ≤ s) :
    ({p : MultiIndex n // order p = 1} ⊕ {p : MultiIndex n // order p = 2}) ≃ Selected n s where
  toFun
    | .inl p => ⟨⟨p.val,by omega⟩,Or.inl p.property⟩
    | .inr p => ⟨⟨p.val,by omega⟩,Or.inr p.property⟩
  invFun j := if h : order j.val.val = 1 then .inl ⟨_,h⟩ else .inr ⟨_,j.property.resolve_left h⟩
  left_inv p := by rcases p with p|p <;> simp [p.property]
  right_inv j := by by_cases h : order j.val.val = 1 <;> simp [h]

/-- First axes and unordered pairs (including equal axes) parameterize exactly the selected slots. -/
def selectedEquiv (n : ℕ) {s : ℕ} (hs : 2 ≤ s) : Fin n ⊕ Sym2 (Fin n) ≃ Selected n s :=
  ((Sym.oneEquiv.trans (Sym.equivNatSum (Fin n) 1)).sumCongr
    ((Sym2.equivSym (Fin n)).trans (Sym.equivNatSum (Fin n) 2))).trans (degreeSplit n hs)

theorem finrank_quotient (n : ℕ) {s : ℕ} (hs : 2 ≤ s) :
    Module.finrank ℝ (OrdinaryJet n 1 s ⧸ critical n s) = n + (n+1).choose 2 := by
  rw [(quotientEquiv n s).finrank_eq, Module.finrank_fintype_fun_eq_card,
    ← Fintype.card_congr (selectedEquiv n hs), Fintype.card_sum, Sym2.card, Fintype.card_fin]

theorem codim_gt (n : ℕ) {s : ℕ} (hs : 2 ≤ s) (hn : 2 ≤ n) :
    n < Module.finrank ℝ (OrdinaryJet n 1 s ⧸ critical n s) := by
  rw [finrank_quotient n hs]
  exact Nat.lt_add_of_pos_right (Nat.choose_pos (by omega))

end GenericRigidity.Jets.ScalarCriticalJet
