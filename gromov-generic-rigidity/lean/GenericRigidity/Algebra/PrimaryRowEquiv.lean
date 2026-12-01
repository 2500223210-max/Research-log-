module

public import GenericRigidity.Algebra.ModelSpecialization
public import Mathlib.Data.Sym.Card

/-! Original unordered primary rows and the explicit graph's selected-row chart. -/
@[expose] public noncomputable section
namespace GenericRigidity.Algebra.PrimaryRowEquiv

open GraphGeometry ScalarModel Jets.Ordinary ModelSpecialization ModelElimination
open scoped Matrix

variable {k s : ℕ}

private theorem pair_present (v w : Var k) : ∃ r : HessianRow k,
    primaryRow (.inr r) = .inr (Sym2.mk (graphCoordinates k v) (graphCoordinates k w)) := by
  cases v with
  | inl i =>
    cases w with
    | inl j =>
      rcases lt_trichotomy i j with h | rfl | h
      · exact ⟨.inr (.inl (.inl ⟨(i,j),h⟩)), rfl⟩
      · exact ⟨.inl (x i),rfl⟩
      · exact ⟨.inr (.inl (.inl ⟨(j,i),h⟩)), congrArg Sum.inr (Sym2.eq_swap)⟩
    | inr b =>
      cases b
      · exact ⟨.inr (.inl (.inr (.inr i))),congrArg Sum.inr Sym2.eq_swap⟩
      · exact ⟨.inr (.inl (.inr (.inl i))),congrArg Sum.inr Sym2.eq_swap⟩
  | inr b =>
    cases w with
    | inl j =>
      cases b
      · exact ⟨.inr (.inl (.inr (.inr j))),rfl⟩
      · exact ⟨.inr (.inl (.inr (.inl j))),rfl⟩
    | inr c =>
      cases b <;> cases c
      · exact ⟨.inl A,rfl⟩
      · exact ⟨.inr (.inr ()),rfl⟩
      · exact ⟨.inr (.inr ()),congrArg Sum.inr Sym2.eq_swap⟩
      · exact ⟨.inl B,rfl⟩

theorem primaryRow_bijective (k : ℕ) : Function.Bijective (primaryRow (k := k)) := by
  apply (Fintype.bijective_iff_surjective_and_card _).mpr
  constructor
  · rintro (i|p)
    · exact ⟨.inl ((graphCoordinates k).symm i),congrArg Sum.inl ((graphCoordinates k).apply_symm_apply i)⟩
    · induction p using Sym2.inductionOn with
      | _ i j =>
        obtain ⟨r,hr⟩ := pair_present ((graphCoordinates k).symm i) ((graphCoordinates k).symm j)
        exact ⟨.inr r,by simpa using hr⟩
  · simp [Local.DerivativeRow, HessianRow, Vertical, Var, Sym2.card, card_pairIndex, Nat.choose_succ_succ]
    omega

def rowEquiv (k : ℕ) : (Var k ⊕ HessianRow k) ≃ Local.DerivativeRow (k+2) :=
  Equiv.ofBijective primaryRow (primaryRow_bijective k)

def orderEquiv (k : ℕ) : (Component k ⊕ Rest k) ≃ (Var k ⊕ HessianRow k) where
  toFun := orderedRow
  invFun := fun
    | .inl i => .inl (.inl i)
    | .inr (.inl i) => .inr (.inl i)
    | .inr (.inr (.inl j)) => .inl (.inr j)
    | .inr (.inr (.inr u)) => .inr (.inr u)
  left_inv := by rintro ((i|j)|(i|u)) <;> rfl
  right_inv := by rintro (i|i|(j|u)) <;> rfl

def orderedEquiv (k : ℕ) : (Component k ⊕ Rest k) ≃ Local.DerivativeRow (k+2) :=
  (orderEquiv k).trans (rowEquiv k)

def selector (k : ℕ) : Fin (CanonicalModel.dimension k) ↪ Local.DerivativeRow (k+2) :=
  ((CanonicalModel.componentEquiv k).symm.toEmbedding.trans Function.Embedding.inl).trans
    (orderedEquiv k).toEmbedding

def restEquiv (k : ℕ) : Rest k ≃ {r : Local.DerivativeRow (k+2) // r ∉ Set.range (selector k)} := by
  let e := orderedEquiv k
  let c := CanonicalModel.componentEquiv k
  let f (r : Rest k) : {r : Local.DerivativeRow (k+2) // r ∉ Set.range (selector k)} :=
    ⟨e (.inr r),by rintro ⟨a,h⟩; cases e.injective (a₁ := .inl (c.symm a)) h⟩
  apply Equiv.ofBijective f
  constructor
  · intro a b h
    exact Sum.inr.inj (e.injective (congrArg Subtype.val h))
  · intro r
    obtain ⟨j,hj⟩ := e.surjective r.val
    cases j with
    | inr b => exact ⟨b,Subtype.ext hj⟩
    | inl a =>
      exfalso
      apply r.prop
      refine ⟨c a,?_⟩
      change e (.inl (c.symm (c a))) = _
      rwa [c.symm_apply_apply]


def scalarData (v : Local.DerivativeRow (k+2) → ℝ) : Data k :=
  (fun i => v (primaryRow (.inl i)), fun r => v (primaryRow (.inr r)))

theorem packed_scalarData (v : Local.DerivativeRow (k+2) → ℝ) (r : Component k ⊕ Rest k) :
    packedInput (scalarData v) r = v (orderedEquiv k r) := by
  rcases r with (i|j)|(i|u) <;> rfl

private theorem mulVec_reindex (hs : 2 ≤ s) (x : GraphDomain k)
    (w : Fin (CanonicalModel.dimension k) → ℝ) (r : Component k ⊕ Rest k) :
    (Local.derivativeMatrix hs (mapJet s x) *ᵥ w) (orderedEquiv k r) =
      (orderedMatrix hs x *ᵥ (w ∘ CanonicalModel.componentEquiv k)) r := by
  let c := CanonicalModel.componentEquiv k
  exact (c.sum_comp (fun a => Local.derivativeMatrix hs (mapJet s x) (orderedEquiv k r) a * w a)).symm

theorem rowResidual_original (hs : 2 ≤ s) {x : GraphDomain k} (hx : x ∈ torus k)
    (v : Local.DerivativeRow (k+2) → ℝ) (r : Rest k) :
    Local.rowResidual (Local.derivativeMatrix hs (mapJet s x)) (selector k) v (restEquiv k r) =
      eliminated (x ∘ graphCoordinates k) (scalarData v) r := by
  let J := Local.derivativeMatrix hs (mapJet s x)
  let c := CanonicalModel.componentEquiv k
  let e := orderedEquiv k
  let z := x ∘ graphCoordinates k
  let P := J.submatrix (selector k) id
  have hmul (w : Fin (CanonicalModel.dimension k) → ℝ) (j : Component k ⊕ Rest k) :
      (J *ᵥ w) (e j) = packedInput (graphColumnMap z (w ∘ c)) j :=
    (mulVec_reindex hs x w j).trans (congrFun (orderedMatrix_mulVec hs x (w ∘ c)) j)
  have hp (w : Fin (CanonicalModel.dimension k) → ℝ) (a : Component k) :
      (P *ᵥ w) (c a) = selected z (w ∘ c) a := by
    change (J *ᵥ w) (e (.inl (c.symm (c a)))) = _
    rw [c.symm_apply_apply]
    exact hmul _ _
  have hinj : Function.Injective P.mulVec := by
    intro w w' he
    have hsel : selected z (w ∘ c) = selected z (w' ∘ c) := by
      funext a
      rw [← hp, ← hp, he]
    funext a
    simpa [Function.comp] using congrFun (selected_injective z hx hsel) (c.symm a)
  have hd : P.det ≠ 0 := (Matrix.isUnit_iff_isUnit_det _ |>.mp
    (Matrix.mulVec_injective_iff_isUnit.mp hinj)).ne_zero
  let w := Local.selectedCoeffs J (selector k) v
  have hw : selectedEquiv z hx (w ∘ c) = ((splitRows k) (scalarData v)).1 := by
    funext a
    change selected z (w ∘ c) a = _
    rw [← hp w a]
    have he := congrFun (Local.selectedRows_fit J (selector k) v hd) (c a)
    change (P *ᵥ w) (c a) = v (e (.inl (c.symm (c a)))) at he
    rw [c.symm_apply_apply] at he
    exact he.trans (packed_scalarData v (.inl a)).symm
  have he := (selectedEquiv z hx).eq_symm_apply.mpr hw
  change v (e (.inr r)) - (J *ᵥ w) (e (.inr r)) = eliminated z (scalarData v) r
  rw [hmul, ← packed_scalarData v (.inr r), he, eliminated_apply z hx]
  rfl

theorem eliminatedJet_original (hs : 2 ≤ s) {x : GraphDomain k} (hx : x ∈ torus k)
    (u : Jets.JetIndex (k+2) s → ℝ) (r : Rest k) :
    Local.eliminatedJet hs (selector k) (mapJet s x) u (restEquiv k r) =
      eliminated (x ∘ graphCoordinates k) (scalarData (Local.derivativeColumn hs u)) r :=
  rowResidual_original hs hx _ r

end GenericRigidity.Algebra.PrimaryRowEquiv
