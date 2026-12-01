module

public import GenericRigidity.Jets.TopOrderRelation
public import Mathlib.Analysis.Matrix.Spectrum
public import Mathlib.Algebra.MvPolynomial.Funext

@[expose] public section

namespace GenericRigidity.Jets

open MvPolynomial

private theorem zeroJetIndex_val {n : ℕ} (α : JetIndex n 0) : α.val = 0 :=
  (Finsupp.degree_eq_zero_iff _).mp (Nat.eq_zero_of_le_zero α.property)

/-- Every rectangular real matrix occurs as the first derivatives of an input jet;
the corresponding order-zero metric evaluation is its Gram matrix. -/
theorem exists_eval_metricJetFamily_gram {n q : ℕ} (A : Fin q → Fin n → ℝ) :
    ∃ x : JetVariable n q 1 → ℝ, ∀ (i j : Fin n) (α : JetIndex n 0),
      eval x (metricJetFamily q 0 (Sym2.mk i j, α)) = ∑ a, A a i * A a j := by
  classical
  let E : Fin n → MultiIndex n := fun i => Finsupp.single i 1
  have hE : Function.Injective E := Finsupp.single_left_injective one_ne_zero
  let u : OrdinaryJet n q 1 := fun a β => Function.extend E (A a) 0 β.val
  refine ⟨Function.uncurry u, ?_⟩
  intro i j α
  rw [metricJetFamily_mk, eval_metricJetPoly, metricJet, zeroJetIndex_val α]
  simp only [Finsupp.antidiagonal_zero, Finset.sum_singleton, zero_add]
  have hs (k : Fin n) : order (E k) ≤ 1 :=
    (Finsupp.degree_single k 1).le
  simp [splitWeight, jetCoord, hs, Function.uncurry, u, ← show ∀ k, E k = Finsupp.single k 1 from fun _ => rfl,
    hE.extend_apply]

/-- Polynomial in diagonal parameters d for the entries of U diag(d) Uᵀ. -/
private noncomputable def diagonalFamily {n : ℕ} (U : Matrix (Fin n) (Fin n) ℝ)
    (v : MetricVariable n 0) : MvPolynomial (Fin n) ℝ :=
  Sym2.lift ⟨fun i j => ∑ a, C (U i a * U j a) * X a,
    fun i j => by simp only [mul_comm (U i _) (U j _)]⟩ v.1

private theorem diagonalFamily_eval {n : ℕ} (U : Matrix (Fin n) (Fin n) ℝ)
    (d : Fin n → ℝ) (i j : Fin n) (α : JetIndex n 0) :
    eval d (diagonalFamily U (Sym2.mk i j, α)) = ∑ a, U i a * U j a * d a := by
  simp [diagonalFamily]

/-- If an order-zero relation vanishes on Gram matrices, its specialization
to U diag(d) Uᵀ vanishes identically in d: all nonnegative diagonal
parameters have Gram representatives, an infinite box. -/
private theorem diagonalFamily_relation {n q : ℕ} (hq : n ≤ q)
    (P : MvPolynomial (MetricVariable n 0) ℝ) (hP : aeval (metricJetFamily q 0) P = 0)
    (U : Matrix (Fin n) (Fin n) ℝ) : aeval (diagonalFamily U) P = 0 := by
  classical
  obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le hq
  apply MvPolynomial.funext_set (fun _ => Set.Ici (0 : ℝ)) (fun _ => Set.Ici_infinite _)
  intro d hd
  rw [map_zero]
  let A : Fin (n+r) → Fin n → ℝ := Fin.addCases
    (fun a i => U i a * Real.sqrt (d a)) (fun _ _ => 0)
  obtain ⟨x, hx⟩ := exists_eval_metricJetFamily_gram A
  have hcoord : (fun v => eval d (diagonalFamily U v)) =
      fun v => eval x (metricJetFamily (n+r) 0 v) := by
    funext v
    obtain ⟨z, α⟩ := v
    induction z using Sym2.inductionOn with
    | _ i j =>
      rw [diagonalFamily_eval, hx, Fin.sum_univ_add]
      simp only [A, Fin.addCases_left, Fin.addCases_right, zero_mul, Finset.sum_const_zero, add_zero]
      apply Finset.sum_congr rfl
      intro a _
      have ha := Real.sq_sqrt (hd a (Set.mem_univ _))
      grind
  change aeval d (aeval (diagonalFamily U) P) = 0
  rw [comp_aeval_apply]
  change eval (fun v => eval d (diagonalFamily U v)) P = 0
  rw [hcoord]
  exact eval_polynomial_relation _ _ hP x

/-- The order-zero metric polynomial family in independent symmetric coordinates
has no nonzero relation when there are at least n target coordinates. -/
theorem no_metricRelation_zero {n q : ℕ} (hq : n ≤ q) : ¬ HasMetricRelation n q 0 := by
  classical
  rintro ⟨P, hP, he⟩
  apply hP
  apply MvPolynomial.funext
  intro z
  rw [map_zero]
  let α₀ : JetIndex n 0 := ⟨0, by simp [order]⟩
  let M : Matrix (Fin n) (Fin n) ℝ := fun i j => z (Sym2.mk i j, α₀)
  have hM : M.IsHermitian := Matrix.IsHermitian.ext fun i j => by simp [M, Sym2.eq_swap]
  let U := hM.eigenvectorUnitary.val
  let d := hM.eigenvalues
  have hentry (i j : Fin n) : M i j = ∑ a, U i a * U j a * d a := by
    have hs := hM.spectral_theorem
    rw [Unitary.conjStarAlgAut_apply] at hs
    have hx := congrArg (fun B : Matrix (Fin n) (Fin n) ℝ => B i j) hs
    rw [Matrix.mul_apply] at hx
    simpa only [Matrix.mul_diagonal, Function.comp_apply, RCLike.ofReal_real_eq_id, id_eq,
      Unitary.coe_star, Matrix.star_eq_conjTranspose, Matrix.conjTranspose_apply, star_trivial,
      mul_right_comm] using hx
  have hz : (fun v => eval d (diagonalFamily U v)) = z := by
    funext ⟨b, α⟩
    induction b using Sym2.inductionOn with
    | _ i j =>
      rw [diagonalFamily_eval, ← hentry]
      have hα : α = α₀ := Subtype.ext (zeroJetIndex_val α)
      rw [hα]
  exact hz ▸ eval_polynomial_relation _ _ (diagonalFamily_relation hq P he U) d

/-- The manuscript's algebraic universal relation at a positive least order:
in the maximal target dimension, differentiation in an order-K metric
coordinate has nonzero pullback. -/
theorem exists_positive_least_metricRelation_top_partial (n : ℕ) (hn : 2 ≤ n) :
    let N := n * (n+1) / 2 - 1
    ∃ K, 0 < K ∧ (∀ k < K, ¬ HasMetricRelation n N k) ∧
      ∃ (P : MvPolynomial (MetricVariable n K) ℝ) (v : MetricVariable n K),
        order v.2.val = K ∧ P ≠ 0 ∧ aeval (metricJetFamily N K) P = 0 ∧
          aeval (metricJetFamily N K) (pderiv v P) ≠ 0 := by
  let N := n * (n+1) / 2 - 1
  have hne : n ≤ N := by
    have h := Nat.mul_le_mul_right (n+1) hn
    dsimp [N]
    omega
  obtain ⟨K, hmin, P, v, hv, hp, he, hd⟩ :=
    exists_least_metricRelation_top_partial (n := n) (q := N) (exists_metricJet_relation n hn)
  refine ⟨K, ?_, hmin, P, v, hv, hp, he, hd⟩
  apply Nat.pos_of_ne_zero
  rintro rfl
  exact no_metricRelation_zero hne ⟨P, hp, he⟩

end GenericRigidity.Jets
