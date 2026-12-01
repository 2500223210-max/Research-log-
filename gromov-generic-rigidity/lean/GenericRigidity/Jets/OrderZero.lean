module

public import GenericRigidity.Jets.HighestRelation
public import Mathlib.Algebra.MvPolynomial.Funext
public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
public import Mathlib.Analysis.Calculus.FDeriv.Prod
public import Mathlib.Topology.MetricSpace.Pseudo.Pi

public section

namespace GenericRigidity.Jets

open MvPolynomial
open scoped Topology

private def zeroJetIndex (n : ℕ) : JetIndex n 0 :=
  ⟨0, by simp [order]⟩

private theorem jetIndex_order_zero_eq {n : ℕ} (α : JetIndex n 0) : α = zeroJetIndex n :=
  Subtype.ext ((Finsupp.degree_eq_zero_iff α.val).mp (Nat.eq_zero_of_le_zero α.property))

private def symmetricCoordinate {n : ℕ} (x : MetricVariable n 0 → ℝ) (i j : Fin n) : ℝ :=
  x (Sym2.mk i j, zeroJetIndex n)

private theorem symmetricCoordinate_comm {n : ℕ} (x : MetricVariable n 0 → ℝ) (i j : Fin n) :
    symmetricCoordinate x i j = symmetricCoordinate x j i := by
  unfold symmetricCoordinate
  rw [Sym2.eq_swap]

private noncomputable def gramFrame {n : ℕ} (x : MetricVariable n 0 → ℝ) (a i : Fin n) : ℝ :=
  (if a = i then 1 else 0) + symmetricCoordinate x a i / 2

private noncomputable def gramOpenMap (n : ℕ) :
    (MetricVariable n 0 → ℝ) → (MetricVariable n 0 → ℝ) :=
  fun x z => Sym2.lift ⟨fun i j => ∑ a : Fin n, gramFrame x a i * gramFrame x a j,
    fun i j => by simp [mul_comm]⟩ z.1

private theorem gramOpenMap_mk {n : ℕ} (x : MetricVariable n 0 → ℝ) (i j : Fin n)
    (α : JetIndex n 0) :
    gramOpenMap n x (Sym2.mk i j, α) =
      ((if i = j then 1 else 0) + x (Sym2.mk i j, α)) +
        ∑ a : Fin n,
          (symmetricCoordinate x a i / 2) * (symmetricCoordinate x a j / 2) := by
  change (∑ a : Fin n, gramFrame x a i * gramFrame x a j) = _
  rw [jetIndex_order_zero_eq α]
  simp only [gramFrame, add_mul, mul_add, Finset.sum_add_distrib]
  have h₁ : (∑ a : Fin n, (if a = i then (1 : ℝ) else 0) *
      (if a = j then 1 else 0)) = (if i = j then 1 else 0) := by
    simp [eq_comm]
  have h₂ : (∑ a : Fin n, (if a = i then (1 : ℝ) else 0) *
      (symmetricCoordinate x a j / 2)) = symmetricCoordinate x i j / 2 := by
    simp [eq_comm]
  have h₃ : (∑ a : Fin n, (symmetricCoordinate x a i / 2) *
      (if a = j then (1 : ℝ) else 0)) = symmetricCoordinate x j i / 2 := by
    simp [mul_ite]
  rw [h₁, h₂, h₃, symmetricCoordinate_comm x j i]
  unfold symmetricCoordinate
  ring

private theorem gramOpenMap_contDiff (n : ℕ) : ContDiff ℝ 1 (gramOpenMap n) := by
  refine contDiff_pi.mpr ?_
  rintro ⟨pair, α⟩
  induction pair using Sym2.inductionOn with
  | _ i j =>
    simp only [gramOpenMap_mk, symmetricCoordinate]
    fun_prop

private theorem gramOpenMap_hasFDerivAt (n : ℕ) :
    HasFDerivAt (gramOpenMap n) (ContinuousLinearMap.id ℝ _) 0 := by
  apply hasFDerivAt_pi''
  rintro ⟨pair, α⟩
  induction pair using Sym2.inductionOn with
  | _ i j =>
    simp only [gramOpenMap_mk, ContinuousLinearMap.comp_id]
    let E := MetricVariable n 0 → ℝ
    have hp : ∀ a b : Fin n,
        HasFDerivAt (𝕜 := ℝ) (fun x : E => symmetricCoordinate x a b / 2)
          ((2 : ℝ)⁻¹ • ContinuousLinearMap.proj (R := ℝ) (Sym2.mk a b, zeroJetIndex n)) 0 := by
      intro a b
      simpa [symmetricCoordinate, div_eq_inv_mul] using
        (hasFDerivAt_apply (𝕜 := ℝ) (Sym2.mk a b, zeroJetIndex n) (0 : E)).const_mul (2 : ℝ)⁻¹
    have hq (a : Fin n) :
        HasFDerivAt (𝕜 := ℝ) (fun x : E =>
          (symmetricCoordinate x a i / 2) * (symmetricCoordinate x a j / 2)) 0 0 := by
      convert (hp a i).mul (hp a j) using 1
      simp [E, symmetricCoordinate]
    have hs : HasFDerivAt (𝕜 := ℝ) (fun x : E => ∑ a : Fin n,
        (symmetricCoordinate x a i / 2) * (symmetricCoordinate x a j / 2)) 0 0 := by
      simpa using HasFDerivAt.fun_sum (u := Finset.univ) (fun a _ => hq a)
    convert ((hasFDerivAt_apply (𝕜 := ℝ) (Sym2.mk i j, α) (0 : E)).const_add
      (if i = j then 1 else 0)).add hs using 1
    exact (add_zero _).symm

private theorem exists_open_subset_range_gramOpenMap (n : ℕ) :
    ∃ s, IsOpen s ∧ s.Nonempty ∧ s ⊆ Set.range (gramOpenMap n) := by
  let E := MetricVariable n 0 → ℝ
  have hcd : ContDiffAt ℝ 1 (gramOpenMap n) (0 : E) := (gramOpenMap_contDiff n).contDiffAt
  have hd : HasFDerivAt (gramOpenMap n) ((ContinuousLinearEquiv.refl ℝ E : E ≃L[ℝ] E) :
      E →L[ℝ] E) 0 := gramOpenMap_hasFDerivAt n
  have h1 : (1 : WithTop ℕ∞) ≠ 0 := one_ne_zero
  let e := hcd.toOpenPartialHomeomorph (gramOpenMap n) hd h1
  exact ⟨e.target, e.open_target,
    ⟨gramOpenMap n 0, hcd.image_mem_toOpenPartialHomeomorph_target hd h1⟩,
    fun y hy => ⟨e.symm y, e.right_inv hy⟩⟩

/-- A real polynomial that vanishes on a nonempty open set is zero. -/
theorem eq_zero_of_eval_on_open {ι : Type} [Fintype ι] (P : MvPolynomial ι ℝ)
    {s : Set (ι → ℝ)} (hs : IsOpen s) (hne : s.Nonempty)
    (he : ∀ x ∈ s, eval x P = 0) : P = 0 := by
  obtain ⟨a, ha⟩ := hne
  obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.mp hs a ha
  rw [ball_pi _ hr] at hb
  refine MvPolynomial.funext_set (fun i => Metric.ball (a i) r) (fun i => ?_) (fun x hx => ?_)
  · change (Metric.ball (a i) r).Infinite
    rw [Real.ball_eq_Ioo]
    exact Set.Ioo_infinite (by linarith)
  · simpa using he x (hb hx)

private noncomputable def firstJetIndex {n : ℕ} (i : Fin n) : JetIndex n 1 :=
  ⟨Finsupp.single i 1, by simp [order]⟩

private theorem eval_metricJetFamily_order_zero {n N : ℕ}
    (v : JetVariable n N 1 → ℝ) (i j : Fin n) (α : JetIndex n 0) :
    eval v (metricJetFamily N 0 (Sym2.mk i j, α)) =
      ∑ a : Fin N, v (a, firstJetIndex i) * v (a, firstJetIndex j) := by
  rw [jetIndex_order_zero_eq α, metricJetFamily_mk]
  simp [metricJetPoly, zeroJetIndex, splitWeight, jetCoord, order, firstJetIndex]

private noncomputable def paddedFrame {n d : ℕ} (x : MetricVariable n 0 → ℝ) (a : Fin (n+d)) (i : Fin n) : ℝ :=
  if h : a.val < n then gramFrame x ⟨a.val, h⟩ i else 0

private theorem eval_paddedFrame {n d : ℕ} (x : MetricVariable n 0 → ℝ) :
    ∃ v : JetVariable n (n+d) 1 → ℝ,
      (fun i => eval v (metricJetFamily (n+d) 0 i)) = gramOpenMap n x := by
  classical
  let f (p : Fin (n+d) × Fin n) : JetVariable n (n+d) 1 := (p.1, firstJetIndex p.2)
  have hf : Function.Injective f := by
    intro p q h
    have ha := congrArg Prod.fst h
    have hα := congrArg (fun z => z.2.val) h
    have hi : p.2 = q.2 := by
      change Finsupp.single p.2 1 = Finsupp.single q.2 1 at hα
      by_contra hne
      have h := DFunLike.congr_fun hα p.2
      simp [Finsupp.single_eq_of_ne hne] at h
    exact Prod.ext ha hi
  let v := Function.extend f (fun p => paddedFrame x p.1 p.2) 0
  have hv (a : Fin (n+d)) (i : Fin n) : v (a, firstJetIndex i) = paddedFrame x a i :=
    hf.extend_apply _ _ (a, i)
  refine ⟨v, ?_⟩
  funext z
  obtain ⟨p, α⟩ := z
  induction p using Sym2.inductionOn with
  | _ i j =>
    rw [eval_metricJetFamily_order_zero]
    change (∑ a, v (a, firstJetIndex i) * v (a, firstJetIndex j)) =
      ∑ a : Fin n, gramFrame x a i * gramFrame x a j
    simp only [hv, Fin.sum_univ_add]
    simp [paddedFrame, Fin.castAdd, Fin.natAdd]

/-- The zeroth-order metric substitutions are algebraically independent when
the target contains a copy of the source Euclidean space. -/
theorem metricJetFamily_order_zero_injective (n N : ℕ) (hN : n ≤ N) :
    Function.Injective (aeval (R := ℝ) (metricJetFamily (n := n) N 0)) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hN
  intro P Q he
  apply sub_eq_zero.mp
  have hrel : aeval (metricJetFamily (n := n) (n+d) 0) (P - Q) = 0 := by
    rw [map_sub, he, sub_self]
  obtain ⟨s, hs, hne, hr⟩ := exists_open_subset_range_gramOpenMap n
  refine eq_zero_of_eval_on_open (P - Q) hs hne ?_
  intro y hy
  obtain ⟨x, rfl⟩ := hr hy
  obtain ⟨v, hv⟩ := eval_paddedFrame (d := d) x
  rw [← hv]
  exact eval_polynomial_relation _ _ hrel v

private theorem source_le_maximal_target (n : ℕ) (hn : 2 ≤ n) :
    n ≤ n * (n+1) / 2 - 1 := by
  have hmul : (n + 1) * 2 ≤ n * (n + 1) :=
    Nat.mul_comm 2 (n + 1) ▸ Nat.mul_le_mul_right (n + 1) hn
  have hdiv : n + 1 ≤ n * (n + 1) / 2 :=
    (Nat.le_div_iff_mul_le (by decide : 0 < 2)).2 hmul
  omega

/-- At the maximal target dimension, there is a least positive-order relation
with a top-order partial derivative surviving substitution. -/
theorem exists_maximal_metricJet_highest_relation (n : ℕ) (hn : 2 ≤ n) :
    let N := n * (n+1) / 2 - 1
    ∃ (k : ℕ) (P : MvPolynomial (MetricVariable n (k+1)) ℝ) (i : MetricVariable n (k+1)),
      (∀ s ≤ k, Function.Injective (aeval (R := ℝ) (metricJetFamily (n := n) N s))) ∧
      order i.2.val = k+1 ∧ P ≠ 0 ∧ aeval (metricJetFamily (n := n) N (k+1)) P = 0 ∧
      aeval (metricJetFamily (n := n) N (k+1)) (pderiv i P) ≠ 0 := by
  dsimp only
  exact exists_metricJet_highest_relation n _ (exists_metricJet_relation n hn)
    (metricJetFamily_order_zero_injective n _ (source_le_maximal_target n hn))

end GenericRigidity.Jets

