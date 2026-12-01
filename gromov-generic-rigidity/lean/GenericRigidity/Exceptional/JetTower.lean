module

public import GenericRigidity.Exceptional.AvoidanceOpenness
public import GenericRigidity.Jets.Taylor
public import Mathlib.Analysis.InnerProductSpace.PiL2

/-! # From operator-norm derivative towers to ordinary jet coordinates -/

@[expose] public section

open Set
open scoped ContDiff Manifold

namespace GenericRigidity.Exceptional

open GenericRigidity.Jets

variable {n q s : ℕ}

/-- The first list element is differentiated first in Jets.coordinatePartials.
It therefore occupies the final (innermost) input of the iterated Fréchet derivative. -/
noncomputable def listDirections : (l : List (Fin n)) → Fin l.length → (Fin n → ℝ)
  | [] => Fin.elim0
  | i :: l => Fin.snoc (listDirections l) (Pi.single i 1)

/-- Equality in the exact order of a prescribed list. No symmetry of a general
ambient tensor is needed to define the projection. -/
theorem coordinatePartials_eq_iteratedFDeriv (l : List (Fin n)) {f : (Fin n → ℝ) → ℝ}
    {x : Fin n → ℝ} (hf : ContDiffAt ℝ ∞ f x) :
    coordinatePartials f l x = iteratedFDeriv ℝ l.length f x (listDirections l) := by
  induction l generalizing f with
  | nil => simp [coordinatePartials]
  | cons i l ih =>
    let v : Fin n → ℝ := Pi.single i 1
    let L := ContinuousLinearMap.apply ℝ ℝ v
    have hdf := hf.fderiv_right (m := ∞) (by simp)
    have h := L.iteratedFDeriv_comp_left (i := l.length) hdf (by simp)
    change coordinatePartials (L ∘ fderiv ℝ f) l x =
      iteratedFDeriv ℝ (l.length + 1) f x (Fin.snoc (listDirections l) v)
    rw [ih (L.contDiff.contDiffAt.comp x hdf), h, iteratedFDeriv_succ_apply_right]
    simp [L]

theorem jetIndex_listLength_le (α : JetIndex n s) : α.val.toMultiset.toList.length ≤ s := by
  rw [Multiset.length_toList, Finsupp.card_toMultiset]
  exact α.property

/-- A continuous linear projection from arbitrary (possibly non-symmetric) operator
towers to one entry for each ordinary derivative multiindex, including the value. -/
noncomputable def ordinaryJetProjection (n q s : ℕ) :
    DerivativeTower (Fin n → ℝ) (Fin q → ℝ) s →L[ℝ] OrdinaryJet n q s :=
  ContinuousLinearMap.pi fun a => ContinuousLinearMap.pi fun α =>
    let l := α.val.toMultiset.toList
    let k : Fin (s + 1) := ⟨l.length, Nat.lt_succ_of_le (jetIndex_listLength_le α)⟩
    let take : DerivativeTower (Fin n → ℝ) (Fin q → ℝ) s →L[ℝ] ((Fin n → ℝ) [×l.length]→L[ℝ] (Fin q → ℝ)) :=
      ContinuousLinearMap.proj k
    let ev := ContinuousMultilinearMap.apply ℝ (fun _ : Fin l.length => Fin n → ℝ) (Fin q → ℝ)
      (listDirections l)
    (ContinuousLinearMap.proj a).comp (ev.comp take)

/-- On genuine derivative towers, projection gives exactly the frozen jet extractor. -/
theorem ordinaryJetProjection_iteratedFDeriv (s : ℕ) {f : (Fin n → ℝ) → Fin q → ℝ}
    {x : Fin n → ℝ} (hf : ContDiffAt ℝ ∞ f x) :
    ordinaryJetProjection n q s (fun k => iteratedFDeriv ℝ k.val f x) = jetAt s f x := by
  funext a α
  let l := α.val.toMultiset.toList
  let L : (Fin q → ℝ) →L[ℝ] ℝ := ContinuousLinearMap.proj a
  change (iteratedFDeriv ℝ l.length f x (listDirections l)) a = coordinatePartials (L ∘ f) l x
  rw [coordinatePartials_eq_iteratedFDeriv l (L.contDiff.contDiffAt.comp x hf),
    L.iteratedFDeriv_comp_left hf (by simp)]
  rfl

/-- Every ordinary jet has a lift which is itself an actual derivative tower,
by the smooth Taylor-polynomial realization. -/
theorem ordinaryJetProjection_surjective (n q s : ℕ) :
    Function.Surjective (ordinaryJetProjection n q s) := by
  intro u
  obtain ⟨f, hf, hjet⟩ := exists_contDiff_jetAt_eq u
  exact ⟨fun k => iteratedFDeriv ℝ k.val f 0,
    (ordinaryJetProjection_iteratedFDeriv s hf.contDiffAt).trans hjet⟩

/-- Identification with the ordinary chart jet on a maximal-atlas chart, where its
coordinate representative is smooth in a neighborhood of the evaluation point. -/
theorem ordinaryJetProjection_chartDerivativeTower {M : Type*} [TopologicalSpace M]
    [ChartedSpace (Fin n → ℝ) M] (s : ℕ) (e : OpenPartialHomeomorph M (Fin n → ℝ))
    (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, Fin n → ℝ) ∞ M)
    (f : C^∞⟮𝓘(ℝ, Fin n → ℝ), M; 𝓘(ℝ, Fin q → ℝ), (Fin q → ℝ)⟯) {x : M} (hx : x ∈ e.source) :
    ordinaryJetProjection n q s (chartDerivativeTower s e f x) =
      jetAt s (fun z => f (e.symm z)) (e x) :=
  ordinaryJetProjection_iteratedFDeriv s (((f.contMDiff _).comp _
    (contMDiffAt_symm_of_mem_maximalAtlas he (e.map_source hx))).contDiffAt)

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- Express a tower in the chosen linear domain and target coordinates. No norm
equality between the original models and the Pi-normed coordinate models is needed. -/
noncomputable def derivativeTowerInCoordinates (s : ℕ) (A : E ≃L[ℝ] (Fin n → ℝ))
    (B : F ≃L[ℝ] (Fin q → ℝ)) :
    DerivativeTower E F s →L[ℝ] DerivativeTower (Fin n → ℝ) (Fin q → ℝ) s :=
  ContinuousLinearMap.pi fun k =>
    let pre := ContinuousMultilinearMap.compContinuousLinearMapL (F := F)
      (fun _ : Fin k.val => A.symm.toContinuousLinearMap)
    let post := B.continuousMultilinearMapCongrRight (fun _ : Fin k.val => Fin n → ℝ)
    post.toContinuousLinearMap.comp (pre.comp (ContinuousLinearMap.proj k))

/-- Coordinate transformation of genuine towers under fixed linear equivalences.
This identity for all orders follows from the chain rule for equivalences. -/
theorem derivativeTowerInCoordinates_iteratedFDeriv (s : ℕ) (A : E ≃L[ℝ] (Fin n → ℝ))
    (B : F ≃L[ℝ] (Fin q → ℝ)) (f : E → F) (x : E) :
    derivativeTowerInCoordinates s A B (fun k => iteratedFDeriv ℝ k.val f x) =
      fun k : Fin (s + 1) => iteratedFDeriv ℝ k.val (fun y => B (f (A.symm y))) (A x) := by
  funext k
  have hright := A.symm.iteratedFDerivWithin_comp_right f (s := Set.univ)
    uniqueDiffOn_univ (x := A x) (Set.mem_univ _) k.val
  simp only [Set.preimage_univ, iteratedFDerivWithin_univ, A.symm_apply_apply] at hright
  change _ = iteratedFDeriv ℝ k.val (B ∘ (f ∘ A.symm)) (A x)
  rw [B.iteratedFDeriv_comp_left, hright]
  rfl

/-- Map a derivative tower for arbitrary real finite-coordinate models to ordinary
jet coefficients in the specified coordinates. -/
noncomputable def ordinaryJetProjectionInCoordinates (s : ℕ) (A : E ≃L[ℝ] (Fin n → ℝ))
    (B : F ≃L[ℝ] (Fin q → ℝ)) : DerivativeTower E F s →L[ℝ] OrdinaryJet n q s :=
  (ordinaryJetProjection n q s).comp (derivativeTowerInCoordinates s A B)

/-- In any fixed coordinate equivalences, chart towers recover the ordinary chart jet
of the corresponding coordinate representative at the corresponding point. -/
theorem ordinaryJetProjectionInCoordinates_chartDerivativeTower {M : Type*} [TopologicalSpace M]
    [ChartedSpace E M] (s : ℕ) (A : E ≃L[ℝ] (Fin n → ℝ)) (B : F ≃L[ℝ] (Fin q → ℝ))
    (e : OpenPartialHomeomorph M E) (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ, E) ∞ M)
    (f : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) {x : M} (hx : x ∈ e.source) :
    ordinaryJetProjectionInCoordinates s A B (chartDerivativeTower s e f x) =
      jetAt s (fun y => B (f (e.symm (A.symm y)))) (A (e x)) := by
  let g := fun z => f (e.symm z)
  have hg : ContDiffAt ℝ ∞ g (e x) :=
    ((f.contMDiff _).comp _ (contMDiffAt_symm_of_mem_maximalAtlas he (e.map_source hx))).contDiffAt
  have hf' : ContDiffAt ℝ ∞ g (A.symm (A (e x))) := by simpa using hg
  change ordinaryJetProjection n q s (derivativeTowerInCoordinates s A B
    (fun k => iteratedFDeriv ℝ k.val g (e x))) = _
  rw [derivativeTowerInCoordinates_iteratedFDeriv]
  exact ordinaryJetProjection_iteratedFDeriv s
    (B.contDiff.contDiffAt.comp _ (hf'.comp _ A.symm.contDiff.contDiffAt))

/-- Standard continuous linear coordinates on the EuclideanSpace model used by
GenericRigidity.Statement. -/
noncomputable def euclideanJetCoordinates (k : ℕ) :
    EuclideanSpace ℝ (Fin k) ≃L[ℝ] (Fin k → ℝ) :=
  PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin k => ℝ)

end GenericRigidity.Exceptional
