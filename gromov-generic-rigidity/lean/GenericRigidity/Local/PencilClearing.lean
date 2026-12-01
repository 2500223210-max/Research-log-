module

public import GenericRigidity.Local.PencilPolynomial
public import GenericRigidity.Local.PolynomialRank

@[expose] public section
noncomputable section

namespace GenericRigidity.Local

open MvPolynomial Matrix

variable {σ : Type*} {r n : ℕ}

/-- Substitute a genuine polynomial family of forms into the universal
coefficient matrix. The covector coefficient row set stays fixed. -/
def substitutedPencilMatrix (e : PencilIndex r n ≃ Sym2 (Fin n))
    (B : Fin r → Sym2 (Fin n) → MvPolynomial σ ℝ) :
    Matrix (PencilCoefficientIndex e) (Sym2 (Fin n)) (MvPolynomial σ ℝ) :=
  fun α j => aeval (Function.uncurry B) (pencilCoefficientMatrix e α j)

theorem eval_substitutedPencilMatrix (e : PencilIndex r n ≃ Sym2 (Fin n))
    (B : Fin r → Sym2 (Fin n) → MvPolynomial σ ℝ) (x : σ → ℝ) :
    LocalRigidity.evalMatrix (substitutedPencilMatrix e B) x =
      (pencilCoefficientMatrix e).map (eval (fun p => eval x (B p.1 p.2))) := by
  ext α j
  change aeval x (aeval (Function.uncurry B) (pencilCoefficientMatrix e α j)) = _
  rw [comp_aeval_apply]
  rfl

/-- Independence of an actual polynomial family persists on the nonzero
locus of a minor chosen from its independent model value. -/
theorem exists_independencePolynomial {ι κ : Type*} [Fintype ι] [Fintype κ]
    (B : Matrix ι κ (MvPolynomial σ ℝ)) (x₀ : σ → ℝ)
    (hB : LinearIndependent ℝ (LocalRigidity.evalMatrix B x₀).row) :
    ∃ Q : MvPolynomial σ ℝ, Q ≠ 0 ∧ eval x₀ Q ≠ 0 ∧
      ∀ x, eval x Q ≠ 0 → LinearIndependent ℝ (LocalRigidity.evalMatrix B x).row := by
  classical
  obtain ⟨i,j,hQ,hQ₀,hQrank⟩ := LocalRigidity.exists_rank_minor B x₀ hB.rank_matrix
  refine ⟨(B.submatrix i j).det,hQ,hQ₀,?_⟩
  intro x hx
  have hr : (LocalRigidity.evalMatrix B x).rank = Fintype.card ι :=
    Nat.le_antisymm (Matrix.rank_le_card_height _) (hQrank x hx)
  apply linearIndependent_iff_card_eq_finrank_span.mpr
  exact hr.symm.trans (LocalRigidity.evalMatrix B x).rank_eq_finrank_span_row

/-- A genuine model kernel and independent model forms give a single ordinary
polynomial condition certifying the full coefficient kernel for the family. -/
theorem exists_pencilKernelPolynomial (e : PencilIndex r n ≃ Sym2 (Fin n))
    (B : Fin r → Sym2 (Fin n) → MvPolynomial σ ℝ) (x₀ : σ → ℝ)
    (hind : LinearIndependent ℝ (fun a b => eval x₀ (B a b)))
    (hmodel : LinearMap.ker (formPencilLinear e (fun a b => eval x₀ (B a b))) =
      Submodule.span ℝ (Set.range (fun a b => eval x₀ (B a b)))) :
    ∃ P : MvPolynomial σ ℝ, P ≠ 0 ∧ eval x₀ P ≠ 0 ∧ ∀ x, eval x P ≠ 0 →
      LinearIndependent ℝ (fun a b => eval x (B a b)) ∧
      LinearMap.ker (formPencilLinear e (fun a b => eval x (B a b))) =
        Submodule.span ℝ (Set.range (fun a b => eval x (B a b))) := by
  classical
  obtain ⟨Q,hQ,hQ₀,hindQ⟩ := exists_independencePolynomial (Matrix.of B) x₀ hind
  let v := fun x : σ → ℝ => fun a b => eval x (B a b)
  let A := substitutedPencilMatrix e B
  have hker (x : σ → ℝ) :
      LinearMap.ker (LocalRigidity.evalMatrix A x).mulVecLin =
        LinearMap.ker (formPencilLinear e (v x)) := by
    change LinearMap.ker (LocalRigidity.evalMatrix (substitutedPencilMatrix e B) x).mulVecLin = _
    rw [eval_substitutedPencilMatrix]
    exact (ker_formPencilLinear e (v x)).symm
  have hmem (x : σ → ℝ) (_ : eval x Q ≠ 0) (a : Fin r) :
      v x a ∈ LinearMap.ker (LocalRigidity.evalMatrix A x).mulVecLin := by
    rw [hker]
    exact formPencilLinear_basisColumn e (v x) a
  obtain ⟨P,hP,hP₀,hgood⟩ := LocalRigidity.exists_kernel_span_locus A Q x₀ v hQ₀ hindQ hmem
    ((hker x₀).trans hmodel)
  refine ⟨P,hP,hP₀,?_⟩
  intro x hx
  obtain ⟨hxQ,hxker⟩ := hgood x hx
  exact ⟨hindQ x hxQ,(hker x).symm.trans hxker⟩

end GenericRigidity.Local
