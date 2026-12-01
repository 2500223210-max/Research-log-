module

public import GenericRigidity.Exceptional.PolynomialDescent
public import GenericRigidity.Exceptional.TotalDerivative
public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
public import Mathlib.Topology.MetricSpace.HausdorffDimension

/-! # Hausdorff dimension from polynomial relations on coordinate projections -/

@[expose] public section

open Set Filter MvPolynomial TopologicalSpace
open scoped Topology ContDiff ENNReal Classical

namespace GenericRigidity.Exceptional

variable {ι : Type*} [Fintype ι]

/-- Delete one coordinate without changing the order of any of the remaining labels. -/
def dropCoordinate (j : ι) (x : ι → ℝ) : {i : ι // i ≠ j} → ℝ := fun i => x i

/-- On the regular part of one scalar level, dropping a coordinate with nonzero
partial derivative does not decrease Hausdorff dimension. -/
theorem dimH_le_dropCoordinate_of_regular {S : Set (ι → ℝ)} (j : ι)
    (p : (ι → ℝ) → ℝ) (hp : ContDiff ℝ 1 p) (hz : ∀ x ∈ S, p x = 0)
    (hreg : ∀ x ∈ S, fderiv ℝ p x (Pi.single j 1) ≠ 0) :
    dimH S ≤ dimH (dropCoordinate j '' S) := by
  classical
  let H : (ι → ℝ) → ι → ℝ := fun x k => if k = j then p x else x k
  let fill : ({i : ι // i ≠ j} → ℝ) → ι → ℝ := fun w k => if h : k = j then 0 else w ⟨k,h⟩
  have hH : ContDiff ℝ 1 H := by
    apply contDiff_pi.mpr
    intro k
    by_cases h : k = j
    · simpa [H, h] using hp
    · simpa [H, h] using (contDiff_apply ℝ (fun _ : ι => ℝ) k : ContDiff ℝ 1 _)
  have hfillL : LipschitzWith 1 fill := by
    apply LipschitzWith.of_dist_le_mul
    intro w z
    rw [NNReal.coe_one, one_mul]
    apply (dist_pi_le_iff dist_nonneg).mpr
    intro k
    by_cases h : k = j
    · simp [fill, h]
    · simpa [fill, h] using dist_le_pi_dist w z (⟨k,h⟩ : {i : ι // i ≠ j})
  have hEq (x : ι → ℝ) (hx : x ∈ S) : H x = fill (dropCoordinate j x) := by
    funext k
    by_cases h : k = j <;> simp [H, fill, dropCoordinate, h, hz x hx]
  have hloc (x : ι → ℝ) (hx : x ∈ S) :
      ∃ W ∈ 𝓝[S] x, dimH W ≤ dimH (dropCoordinate j '' S) := by
    let D := fderiv ℝ H x
    have hD (v : ι → ℝ) (k : ι) : D v k = if k = j then fderiv ℝ p x v else v k := by
      have h := DFunLike.congr_fun (fderiv_apply (hH.differentiable one_ne_zero x) k) v
      by_cases hkj : k = j
      · simpa [H, hkj, D] using h.symm
      · simpa [H, hkj, D, (hasFDerivAt_apply k x (𝕜 := ℝ)).fderiv] using h.symm
    have hinj : Function.Injective D := by
      apply LinearMap.ker_eq_bot.mp
      apply LinearMap.ker_eq_bot'.mpr
      intro v hv
      have hv' : D v = 0 := hv
      have hsingle : v = v j • Pi.single j (1 : ℝ) := by
        funext k
        by_cases hkj : k = j
        · simp [hkj]
        · simpa [hD, hkj, Pi.single_eq_of_ne hkj] using congrFun hv' k
      have h0 : fderiv ℝ p x v = 0 := by simpa [hD] using congrFun hv' j
      have hvj : v j = 0 := by
        rw [hsingle, map_smul, smul_eq_mul] at h0
        exact (mul_eq_zero.mp h0).resolve_right (hreg x hx)
      rw [hsingle, hvj, zero_smul]
    let A := (LinearEquiv.ofBijective D.toLinearMap
      ⟨hinj, LinearMap.injective_iff_surjective.mp hinj⟩).toContinuousLinearEquiv
    have hDer : HasFDerivAt H (A : (ι → ℝ) →L[ℝ] (ι → ℝ)) x :=
      (hH.differentiable one_ne_zero x).hasFDerivAt
    let e := hH.contDiffAt.toOpenPartialHomeomorph H hDer one_ne_zero
    have he : x ∈ e.source := hH.contDiffAt.mem_toOpenPartialHomeomorph_source hDer one_ne_zero
    have hi : ContDiffAt ℝ 1 e.symm (H x) := hH.contDiffAt.to_localInverse hDer one_ne_zero
    obtain ⟨K, V, hV, hk⟩ := hi.exists_lipschitzOnWith
    let W := (e.source ∩ H ⁻¹' V) ∩ S
    have hW : W ∈ 𝓝[S] x := inter_mem (mem_nhdsWithin_of_mem_nhds
      (inter_mem (e.open_source.mem_nhds he) (hH.continuous.continuousAt.preimage_mem_nhds hV)))
      self_mem_nhdsWithin
    refine ⟨W, hW, ?_⟩
    let T := fill ⁻¹' V ∩ dropCoordinate j '' S
    have hsub : W ⊆ (e.symm ∘ fill) '' T := by
      rintro y ⟨⟨hys, hyv⟩, hy⟩
      refine ⟨dropCoordinate j y, ⟨?_, ⟨y, hy, rfl⟩⟩, ?_⟩
      · change fill (dropCoordinate j y) ∈ V
        rw [← hEq y hy]
        exact hyv
      · change e.symm (fill (dropCoordinate j y)) = y
        rw [← hEq y hy]
        exact e.left_inv hys
    have hmap : MapsTo fill T V := fun _ h => h.1
    calc
      dimH W ≤ dimH ((e.symm ∘ fill) '' T) := dimH_mono hsub
      _ ≤ dimH T := (hk.comp hfillL.lipschitzOnWith hmap).dimH_image_le
      _ ≤ _ := dimH_mono inter_subset_right
  choose! W hW hd using hloc
  obtain ⟨t, hts, htc, hcov⟩ := countable_cover_nhdsWithin hW
  apply (dimH_mono hcov).trans
  rw [dimH_bUnion htc]
  exact iSup₂_le fun x hx => hd x (hts hx)

/-- A polynomial relation, together with a dimension bound for each projection
deleting one of its variables, gives the same bound on the set itself. Singular
zeros are treated by descent to a nonzero partial derivative of smaller degree. -/
private theorem dimH_le_of_relation_and_projections {κ : Type*} [Fintype κ]
    (b : κ ↪ ι) (P : MvPolynomial κ ℝ) (hn : P ≠ 0)
    (S : Set (ι → ℝ)) (hz : ∀ x ∈ S, eval (x ∘ b) P = 0) (d : ℕ)
    (hs : ∀ i : κ, dimH (dropCoordinate (b i) '' S) ≤ d) : dimH S ≤ d := by
  classical
  by_cases hvars : P.vars = ∅
  · obtain hconst := vars_eq_empty_iff_eq_C.mp hvars
    have h0 : P.coeff 0 ≠ 0 := by
      intro h
      exact hn (by rw [hconst, h, map_zero])
    have he : S = ∅ := eq_empty_iff_forall_notMem.mpr fun x hx => h0 (by
      have h := hz x hx
      rwa [hconst, eval_C] at h)
    simp [he]
  obtain ⟨i, hi⟩ := Finset.nonempty_iff_ne_empty.mpr hvars
  have hd := pderiv_ne_zero_of_mem_vars hi
  let A := {x ∈ S | eval (x ∘ b) (pderiv i P) = 0}
  let B := {x ∈ S | eval (x ∘ b) (pderiv i P) ≠ 0}
  have hA : dimH A ≤ d := dimH_le_of_relation_and_projections b (pderiv i P) hd A
    (fun _ h => h.2) d (fun k => (dimH_mono (image_mono (show A ⊆ S from fun _ h => h.1))).trans (hs k))
  have hB : dimH B ≤ d := by
    let Q := rename b P
    let f := fun x : ι → ℝ => eval x Q
    have hf : ContDiff ℝ 1 f :=
      (contDiff_eval_coordinates (u := id) (contDiff_apply ℝ _) Q).of_le (by simp)
    have hzero (x) (hx : x ∈ B) : f x = 0 := by
      simpa only [f, Q, eval_rename] using hz x hx.1
    have hnon (x) (hx : x ∈ B) : fderiv ℝ f x (Pi.single (b i) 1) ≠ 0 := by
      rw [show f = (fun y => eval y Q) from rfl, fderiv_eval_apply]
      simpa [Pi.single_apply, Q, pderiv_rename b.injective, eval_rename] using hx.2
    exact (dimH_le_dropCoordinate_of_regular (b i) f hf hzero hnon).trans
      ((dimH_mono (image_mono (show B ⊆ S from fun _ h => h.1))).trans (hs i))
  have hAB : S = A ∪ B := by ext x; simp [A, B]; tauto
  rw [hAB, dimH_union, max_le_iff]
  exact ⟨hA, hB⟩
termination_by P.totalDegree
decreasing_by exact totalDegree_pderiv_lt hd

/-- Uniform polynomial dependence of all (d+1)-coordinate projections. Each
projection can use its own relation, which must be nonzero as a formal polynomial. -/
def HasCoordinateRelations (d : ℕ) (S : Set (ι → ℝ)) : Prop :=
  ∀ e : Fin (d+1) ↪ ι, ∃ P : MvPolynomial (Fin (d+1)) ℝ,
    P ≠ 0 ∧ ∀ x ∈ S, eval (x ∘ e) P = 0

omit [Fintype ι] in
/-- Any subset satisfies the same coordinate relations. -/
theorem HasCoordinateRelations.mono {d : ℕ} {S T : Set (ι → ℝ)}
    (h : HasCoordinateRelations d S) (hTS : T ⊆ S) : HasCoordinateRelations d T := by
  intro e
  obtain ⟨P, hn, hz⟩ := h e
  exact ⟨P, hn, fun x hx => hz x (hTS hx)⟩

omit [Fintype ι] in
/-- Multiply the two relations for each fixed choice of coordinates. -/
theorem HasCoordinateRelations.union {d : ℕ} {S T : Set (ι → ℝ)}
    (hS : HasCoordinateRelations d S) (hT : HasCoordinateRelations d T) :
    HasCoordinateRelations d (S ∪ T) := by
  intro e
  obtain ⟨P, hP, hp⟩ := hS e
  obtain ⟨Q, hQ, hq⟩ := hT e
  refine ⟨P * Q, mul_ne_zero hP hQ, ?_⟩
  rintro x (hx | hx)
  · simp [hp x hx]
  · simp [hq x hx]

omit [Fintype ι] in
/-- A finite collection of coordinate-relation patches combines to a single family. -/
theorem HasCoordinateRelations.iUnion {κ : Type*} [Finite κ] {d : ℕ} {S : κ → Set (ι → ℝ)}
    (h : ∀ k, HasCoordinateRelations d (S k)) : HasCoordinateRelations d (⋃ k, S k) := by
  classical
  let := Fintype.ofFinite κ
  intro e
  choose P hP hzero using fun k => h k e
  refine ⟨∏ k, P k, Finset.prod_ne_zero_iff.mpr (fun k _ => hP k), ?_⟩
  intro x hx
  obtain ⟨k, hk⟩ := mem_iUnion.mp hx
  rw [map_prod]
  exact Finset.prod_eq_zero (Finset.mem_univ k) (hzero k x hk)

omit [Fintype ι] in
/-- Coordinate relations descend to a coordinate subprojection. -/
theorem HasCoordinateRelations.image {d : ℕ} {S : Set (ι → ℝ)} (h : HasCoordinateRelations d S)
    {κ : Type*} [Fintype κ] (b : κ ↪ ι) :
    HasCoordinateRelations d ((fun x => x ∘ b) '' S) := by
  intro e
  obtain ⟨P, hP, he⟩ := h (e.trans b)
  refine ⟨P, hP, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  exact he x hx

/-- Real polynomial coordinate relations extend across ordinary closure. -/
theorem HasCoordinateRelations.closure {d : ℕ} {S : Set (ι → ℝ)} (h : HasCoordinateRelations d S) :
    HasCoordinateRelations d (closure S) := by
  intro e
  obtain ⟨P, hP, he⟩ := h e
  have hc : Continuous (fun x : ι → ℝ => eval (x ∘ e) P) :=
    (contDiff_eval_coordinates (u := fun x : ι → ℝ => x ∘ e)
      (fun i => contDiff_apply ℝ _ (e i)) P).continuous
  exact ⟨P, hP, fun x hx => (show EqOn (fun x : ι → ℝ => eval (x ∘ e) P) 0 S from he).closure
    hc continuous_const hx⟩

private theorem dimH_le_of_coordinate_relations_aux (m d : ℕ) :
    ∀ {ι : Type*} [Fintype ι], Fintype.card ι = m → ∀ S : Set (ι → ℝ),
      HasCoordinateRelations d S → dimH S ≤ d := by
  classical
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro ι _ hm S hS
    by_cases hsmall : Fintype.card ι ≤ d
    · calc
        dimH S ≤ dimH (univ : Set (ι → ℝ)) := dimH_mono (subset_univ _)
        _ = Fintype.card ι := Real.dimH_univ_pi _
        _ ≤ _ := by exact_mod_cast hsmall
    obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le
      (α := Fin (d+1)) (β := ι) (by simpa using Nat.lt_of_not_ge hsmall)
    obtain ⟨P, hn, hz⟩ := hS e
    apply dimH_le_of_relation_and_projections e P hn S hz d
    intro j
    let b := Function.Embedding.subtype (fun k => k ≠ e j)
    exact ih _ (hm ▸ Fintype.card_subtype_lt (x := e j) (by simp)) rfl _
      (hS.image b)

/-- If all (d+1)-coordinate projections of S satisfy nonzero polynomial
relations, the ordinary closure of S has Hausdorff dimension at most d. -/
theorem dimH_closure_le_of_coordinate_relations (d : ℕ) {S : Set (ι → ℝ)}
    (h : HasCoordinateRelations d S) : dimH (closure S) ≤ d :=
  dimH_le_of_coordinate_relations_aux (Fintype.card ι) d rfl _ h.closure

end GenericRigidity.Exceptional
