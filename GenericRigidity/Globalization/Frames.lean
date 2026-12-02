module

public import Mathlib.Analysis.Calculus.ContDiff.FiniteDimension

/-!
# Recovering a smooth field from spanning columns

For the extension argument in Section 4, fix the indices of a basis of columns at
the center of a coordinate neighborhood. Use this fixed basis to assemble two
operator fields from the corresponding moving columns. On the open set where
the first operator is invertible, their quotient recovers every compatible
linear map. No invertibility of the second operator is required.
-/

public section

open Set Module
open scoped ContDiff

namespace GenericRigidity.Globalization

universe u

variable {ι : Type u} {X E F : Type*}
  [NormedAddCommGroup X] [NormedSpace ℝ X]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  {n : WithTop ℕ∞}

/-- Choose actual column indices whose values form a basis. -/
theorem exists_basis_from_columns (v : ι → E)
    (hspan : Submodule.span ℝ (range v) = ⊤) :
    ∃ (κ : Type u) (a : κ → ι), Function.Injective a ∧
      ∃ b : Basis κ ℝ E, ∀ j, b j = v (a j) := by
  obtain ⟨κ, a, ha, hsp, hli⟩ := exists_linearIndependent' ℝ v
  exact ⟨κ, a, ha, Basis.mk hli (hsp.trans hspan).ge, Basis.mk_apply _ _⟩

/-- Spanning columns distinguish continuous linear maps. -/
theorem clm_ext_of_spanning_columns {v : ι → E}
    (hspan : Submodule.span ℝ (range v) = ⊤) {L K : E →L[ℝ] F}
    (h : ∀ i, L (v i) = K (v i)) : L = K :=
  ContinuousLinearMap.coe_injective <| LinearMap.ext_on_range hspan h

/-- Assembling smooth columns on a fixed finite basis gives a smooth operator. -/
theorem contDiffOn_frame_operator [Finite ι] (b : Basis ι ℝ E)
    (V : ι → X → F) {s : Set X} (hV : ∀ i, ContDiffOn ℝ n (V i) s) :
    ContDiffOn ℝ n (fun y => b.constrL (fun i => V i y)) s := by
  classical
  let := Fintype.ofFinite ι
  let := b.finiteDimensional_of_finite
  apply contDiffOn_clm_apply.mpr
  intro z
  simp only [Basis.constrL_apply]
  exact ContDiffOn.sum fun i _ => contDiffOn_const.smul (hV i)

/-- Smoothness of the recovered map on the nonsingular locus of the first frame. -/
theorem contDiffOn_frame_recovery [CompleteSpace E] {s : Set X}
    {P : X → E →L[ℝ] E} {T : X → E →L[ℝ] F}
    (hP : ContDiffOn ℝ n P s) (hT : ContDiffOn ℝ n T s)
    (hinv : ∀ y ∈ s, (P y).IsInvertible) :
    ContDiffOn ℝ n (fun y => (T y).comp (P y).inverse) s := by
  intro y hy
  exact (hT y hy).clm_comp <|
    (hinv y hy).contDiffAt_map_inverse.comp_contDiffWithinAt y (hP y hy)

/-- Around any point with spanning columns there is a smooth operator field
which recovers every compatible linear map at every point of the neighborhood. -/
theorem exists_local_frame_recovery [Finite ι] [FiniteDimensional ℝ E]
    {u : Set X} {x : X} (hu : IsOpen u)
    (hx : x ∈ u) (V : ι → X → E) (W : ι → X → F)
    (hV : ∀ i, ContDiffOn ℝ n (V i) u) (hW : ∀ i, ContDiffOn ℝ n (W i) u)
    (hspan : Submodule.span ℝ (Set.range (fun i => V i x)) = ⊤) :
    ∃ o : Set X, IsOpen o ∧ x ∈ o ∧ o ⊆ u ∧ ∃ A : X → E →L[ℝ] F,
      ContDiffOn ℝ n A o ∧ ∀ y ∈ o, ∀ L : E →L[ℝ] F,
        (∀ i, L (V i y) = W i y) → A y = L := by
  obtain ⟨κ, a, ha, b, hb⟩ := exists_basis_from_columns (fun i => V i x) hspan
  let := Finite.of_injective a ha
  let := FiniteDimensional.completeSpace ℝ E
  let P (y : X) := b.constrL (fun j => V (a j) y)
  let T (y : X) := b.constrL (fun j => W (a j) y)
  have hP : ContDiffOn ℝ n P u := contDiffOn_frame_operator b _ (fun j => hV (a j))
  have hT : ContDiffOn ℝ n T u := contDiffOn_frame_operator b _ (fun j => hW (a j))
  have hPx : P x = ContinuousLinearMap.id ℝ E := by
    apply ContinuousLinearMap.coe_injective
    apply b.ext
    intro j
    simpa [P] using (hb j).symm
  let o := u ∩ {y | (P y).IsInvertible}
  have hopen : IsOpen o :=
    hP.continuousOn.isOpen_inter_preimage hu ContinuousLinearMap.isOpen_setOfPred_isInvertible
  have hxinv : (P x).IsInvertible := hPx ▸ ⟨ContinuousLinearEquiv.refl ℝ E, rfl⟩
  have hosub : o ⊆ u := inter_subset_left
  refine ⟨o, hopen, ⟨hx, hxinv⟩, hosub, fun y => (T y).comp (P y).inverse,
    contDiffOn_frame_recovery (hP.mono hosub) (hT.mono hosub) (fun y hy => hy.2), ?_⟩
  intro y hy L hL
  have hcomp : T y = L.comp (P y) := by
    apply ContinuousLinearMap.coe_injective
    apply b.ext
    intro j
    simpa [P, T] using (hL (a j)).symm
  ext z
  change T y ((P y).inverse z) = L z
  rw [hcomp]
  simp [show (P y).IsInvertible from hy.2]

/-- If the columns admit a compatible operator on a dense set, the recovered
operator matches every column throughout the open neighborhood. -/
theorem exists_local_frame_interpolant_of_dense [Finite ι] [FiniteDimensional ℝ E]
    {u D : Set X} {x : X} (hu : IsOpen u) (hx : x ∈ u) (hD : Dense D)
    (V : ι → X → E) (W : ι → X → F)
    (hV : ∀ i, ContDiffOn ℝ n (V i) u) (hW : ∀ i, ContDiffOn ℝ n (W i) u)
    (hspan : Submodule.span ℝ (Set.range (fun i => V i x)) = ⊤)
    (hcompatible : ∀ y ∈ D ∩ u, ∃ L : E →L[ℝ] F, ∀ i, L (V i y) = W i y) :
    ∃ o : Set X, IsOpen o ∧ x ∈ o ∧ o ⊆ u ∧ ∃ A : X → E →L[ℝ] F,
      ContDiffOn ℝ n A o ∧ ∀ y ∈ o, ∀ i, A y (V i y) = W i y := by
  obtain ⟨o, ho, hxo, hou, A, hA, hrec⟩ :=
    exists_local_frame_recovery hu hx V W hV hW hspan
  refine ⟨o, ho, hxo, hou, A, hA, ?_⟩
  intro y hy i
  have heq : EqOn (fun z => A z (V i z)) (W i) (o ∩ D) := by
    intro z hz
    obtain ⟨L, hL⟩ := hcompatible z ⟨hz.2, hou hz.1⟩
    exact (congrArg (fun L : E →L[ℝ] F => L (V i z)) (hrec z hz.1 L hL)).trans (hL i)
  exact heq.of_subset_closure (hA.continuousOn.clm_apply ((hV i).continuousOn.mono hou))
    ((hW i).continuousOn.mono hou) inter_subset_left (hD.open_subset_closure_inter ho) hy

end GenericRigidity.Globalization
