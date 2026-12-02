module

public import GenericRigidity.Exceptional.PrimeCoordinates
public import GenericRigidity.Exceptional.TriangularStrata
public import GenericRigidity.Exceptional.CountableCover

/-! Transfer the simple-root algebraic chart of a prime ideal to the
regular triangular differentiable cover. -/

public section

namespace GenericRigidity.Exceptional

open MvPolynomial Set

/-- For a prime quotient of bounded transcendence degree, one polynomial
outside the prime removes all points at which the selected triangular
constraints may have multiple roots. The remaining points have a countable
differentiable cover within the dimension bound. -/
theorem exists_primePolynomial_openPiece_cover {σ : Type} [Fintype σ]
    (I : Ideal (MvPolynomial σ ℝ)) [I.IsPrime] {bound : ℕ}
    (hbound : Algebra.trdeg ℝ (MvPolynomial σ ℝ ⧸ I) ≤ (bound : Cardinal)) :
    ∃ D : MvPolynomial σ ℝ, D ∉ I ∧
      Nonempty (CountableDifferentiableCover.{0, 0} (σ → ℝ) bound
        (zeroLocus ℝ I ∩ {x | eval x D ≠ 0})) := by
  classical
  obtain ⟨S, P, D, hS, hDI, hp⟩ := exists_prime_coordinate_simpleRoot_chart I
  let d := Fintype.card S
  let r := Fintype.card {j : σ // j ∉ S}
  have hd : d ≤ bound := by
    have hcard := hS.cardinalMk_le_trdeg.trans hbound
    simpa [d] using hcard
  let eF : Fin d ≃ S := (Fintype.equivFin S).symm
  let eR : Fin r ≃ {j : σ // j ∉ S} := (Fintype.equivFin _).symm
  let e : Fin d ⊕ Fin r ≃ σ :=
    (Equiv.sumCongr eF eR).trans (Equiv.sumCompl (· ∈ S))
  let E : ((Fin d → ℝ) × (Fin r → ℝ)) ≃L[ℝ] (σ → ℝ) :=
    (ContinuousLinearEquiv.sumPiEquivProdPi ℝ (Fin d) (Fin r) (fun _ => ℝ)).symm.trans
      (ContinuousLinearEquiv.piCongrLeft ℝ (fun _ => ℝ) e)
  have hsplit (x : σ → ℝ) :
      E.symm x = (fun i => x (eF i).val, fun i => x (eR i).val) := rfl
  let eP : Fin (d + 1) ≃ Option S := (finSuccEquiv d).trans (Equiv.optionCongr eF)
  let Q (i : Fin r) : MvPolynomial (Fin (d + 1)) ℝ := rename eP.symm (P (eR i))
  have hnone : eP.symm none = 0 := by
    apply eP.injective
    simp [eP, finSuccEquiv_zero]
  have hsome (j : Fin d) : eP.symm (some (eF j)) = j.succ := by
    apply eP.injective
    simp [eP, finSuccEquiv_succ]
  have hcoord (x : σ → ℝ) (i : Fin r) :
      adjoiningCoordinate i (E.symm x) ∘ eP.symm =
        Option.elim' (x (eR i).val) (fun j : S => x j.val) := by
    funext o
    cases o with
    | none => simp [Function.comp_apply, hnone, hsplit, adjoiningCoordinate]
    | some j =>
      obtain ⟨k, rfl⟩ := eF.surjective j
      simp [Function.comp_apply, hsome, hsplit, adjoiningCoordinate]
  let T : Set (σ → ℝ) := zeroLocus ℝ I ∩ {x | eval x D ≠ 0}
  let U := E ⁻¹' T
  have hU : ∀ z ∈ U, triangularPolynomialMap Q z = 0 ∧
      ∀ i, eval (adjoiningCoordinate i z) (pderiv 0 (Q i)) ≠ 0 := by
    intro z hz
    have hz' : E z ∈ T := hz
    have htest (i : Fin r) := hp (E z) hz'.1 hz'.2 (eR i)
    have hc (i : Fin r) :
        adjoiningCoordinate i z ∘ eP.symm =
          Option.elim' (E z (eR i).val) (fun j : S => E z j.val) := by
      simpa only [E.symm_apply_apply] using hcoord (E z) i
    refine ⟨?_, ?_⟩
    · funext i
      change eval (adjoiningCoordinate i z) (rename eP.symm (P (eR i))) = 0
      rw [eval_rename, hc i]
      exact (htest i).1
    · intro i
      change eval (adjoiningCoordinate i z) (pderiv 0 (rename eP.symm (P (eR i)))) ≠ 0
      rw [← hnone, pderiv_rename eP.symm.injective, eval_rename, hc i]
      exact (htest i).2
  obtain ⟨J, hJ, V, φ, _, hφ, hcover⟩ := exists_countable_triangularPolynomial_cover Q hU
  refine ⟨D, hDI, ⟨?_⟩⟩
  refine
    { index := J
      countable := hJ.to_subtype
      dim := fun _ => d
      dim_le := fun _ => hd
      domain := fun j => V j ∩ (E ∘ φ j) ⁻¹' T
      chart := fun j => E ∘ φ j
      differentiableOn_chart := fun j =>
        (E.toContinuousLinearMap.differentiable.comp_differentiableOn (hφ j)).mono inter_subset_left
      mapsTo := fun _ _ hx => hx.2
      covers := ?_ }
  intro x hx
  have hx' : E.symm x ∈ U := by
    change E (E.symm x) ∈ T
    simpa only [E.apply_symm_apply] using hx
  obtain ⟨j, y, hy, he⟩ := mem_iUnion.mp (hcover hx')
  refine mem_iUnion.mpr ⟨j, y, ⟨hy, ?_⟩, ?_⟩
  · change E (φ j y) ∈ T
    simpa only [he, E.apply_symm_apply] using hx
  · simp [Function.comp_apply, he]

end GenericRigidity.Exceptional

