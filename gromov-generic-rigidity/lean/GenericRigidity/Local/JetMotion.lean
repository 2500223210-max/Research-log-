module

public import GenericRigidity.Local.Coefficient
public import GenericRigidity.Local.JetMatching
public import GenericRigidity.Jets.ChartMetricEvaluation
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.LinearAlgebra.Matrix.ToLin

/-! Coordinate jets in scalar component notation supply directional derivatives in Euclidean space. -/

@[expose] public section

open scoped ContDiff RealInnerProductSpace BigOperators
open GenericRigidity.Jets GenericRigidity.Jets.ChartBridge Set

namespace GenericRigidity.Local

variable {n q s : ℕ}

noncomputable abbrev euclideanCoordinates (q : ℕ) : EuclideanSpace ℝ (Fin q) ≃L[ℝ] (Fin q → ℝ) :=
  PiLp.continuousLinearEquiv 2 ℝ _

/-- Lift an ordinary coordinate tuple to the Euclidean target. -/
noncomputable def euclideanMap (f : (Fin n → ℝ) → (Fin q → ℝ)) :
    (Fin n → ℝ) → EuclideanSpace ℝ (Fin q) :=
  fun x => (euclideanCoordinates q).symm (f x)

/-- Repeated fixed coordinate directional derivatives of a vector-valued map. -/
noncomputable def vectorCoordinatePartials
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (f : (Fin n → ℝ) → F) : List (Fin n) → (Fin n → ℝ) → F
  | [] => f
  | i :: rest =>
      vectorCoordinatePartials (fun x => fderiv ℝ f x (Pi.single i 1)) rest

theorem contDiff_euclideanMap {f : (Fin n → ℝ) → (Fin q → ℝ)} (hf : ContDiff ℝ ∞ f) :
    ContDiff ℝ ∞ (euclideanMap f) :=
  (euclideanCoordinates q).symm.toContinuousLinearMap.contDiff.comp hf

/-- A continuous linear postcomposition commutes with every coordinate partial derivative. -/
theorem vectorCoordinatePartials_comp_clm
    {F G : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    [NormedAddCommGroup G] [NormedSpace ℝ G]
    {f : (Fin n → ℝ) → F} (hf : ContDiff ℝ ∞ f) (A : F →L[ℝ] G)
    (l : List (Fin n)) :
    vectorCoordinatePartials (fun x => A (f x)) l =
      fun x => A (vectorCoordinatePartials f l x) := by
  induction l generalizing f with
  | nil => rfl
  | cons i l ih =>
    have he : (fun x => fderiv ℝ (fun y => A (f y)) x (Pi.single i 1)) =
        (fun x => A (fderiv ℝ f x (Pi.single i 1))) := by
      funext x
      change fderiv ℝ (⇑A ∘ f) x (Pi.single i 1) = _
      rw [(A.hasFDerivAt.comp x (hf.differentiable (by simp) x).hasFDerivAt).fderiv]
      rfl
    simp only [vectorCoordinatePartials, he]
    exact ih ((hf.fderiv_right (by simp)).clm_apply contDiff_const)

theorem vectorCoordinatePartials_scalar (f : (Fin n → ℝ) → ℝ) (l : List (Fin n)) :
    vectorCoordinatePartials f l = coordinatePartials f l := by
  induction l generalizing f with
  | nil => rfl
  | cons i l ih => exact ih _

/-- The Euclidean and scalar component descriptions give identical derivative coordinates. -/
theorem euclideanMap_coordinatePartial_eq
    {f : (Fin n → ℝ) → (Fin q → ℝ)} (hf : ContDiff ℝ ∞ f)
    (l : List (Fin n)) (x : Fin n → ℝ) (a : Fin q) :
    vectorCoordinatePartials (euclideanMap f) l x a =
      coordinatePartials (fun y => f y a) l x := by
  let A := (ContinuousLinearMap.proj a).comp (euclideanCoordinates q).toContinuousLinearMap
  have h := congrFun (vectorCoordinatePartials_comp_clm (contDiff_euclideanMap hf) A l) x
  have hA (y : Fin n → ℝ) : A (euclideanMap f y) = f y a := by
    simp [A, euclideanMap]
  rw [show (fun y => A (euclideanMap f y)) = fun y => f y a from funext hA,
    vectorCoordinatePartials_scalar] at h
  exact h.symm

/-- The unordered ordinary jet coordinate may be read in any order of the partial derivatives. -/
theorem jetAt_eq_coordinatePartials
    {f : (Fin n → ℝ) → (Fin q → ℝ)} (hf : ContDiff ℝ ∞ f)
    (x : Fin n → ℝ) (a : Fin q) (l : List (Fin n))
    (hl : order (l : Multiset (Fin n)).toFinsupp ≤ s) :
    jetAt s f x a ⟨(l : Multiset (Fin n)).toFinsupp, hl⟩ =
      coordinatePartials (fun y => f y a) l x := by
  apply congrFun (coordinatePartials_perm (contDiff_pi.mp hf a) _) x
  exact Multiset.coe_eq_coe.mp (by simp only [Multiset.coe_toList, Multiset.toFinsupp_toMultiset])

/-- Standard coordinate directions span the source. -/
theorem span_coordinateDirections (n : ℕ) :
    Submodule.span ℝ (Set.range (fun i : Fin n => Pi.single i (1 : ℝ))) = ⊤ := by
  simpa only [show (fun i : Fin n => Pi.single i (1 : ℝ)) = Pi.basisFun ℝ (Fin n) from
    funext fun i => (Pi.basisFun_apply _ _ _).symm] using (Pi.basisFun ℝ (Fin n)).span_eq

/-- The scalar jet of the constant one. -/
noncomputable def constantOneJet (n s : ℕ) : JetIndex n s → ℝ :=
  fun α => if α.val = 0 then 1 else 0

private theorem order_list (l : List (Fin n)) :
    order (l : Multiset (Fin n)).toFinsupp = l.length :=
  (Multiset.toFinsupp_sum_eq (l : Multiset (Fin n))).trans (Multiset.coe_card l)

private theorem toFinsupp_ne_zero_of_nonempty (l : List (Fin n)) (hn : 0 < l.length) :
    (l : Multiset (Fin n)).toFinsupp ≠ 0 := by
  intro h
  have he := order_list l
  rw [h, order, Finsupp.sum_zero_index] at he
  omega

/-- Turn an ordinary matrix of coefficients into a continuous map on the Euclidean target. -/
noncomputable def euclideanCoefficient (A : Matrix (Fin q) (Fin q) ℝ) :
    EuclideanSpace ℝ (Fin q) →L[ℝ] EuclideanSpace ℝ (Fin q) :=
  (euclideanCoordinates q).symm.toContinuousLinearMap.comp
    (A.mulVecLin.toContinuousLinearMap.comp (euclideanCoordinates q).toContinuousLinearMap)

private theorem euclideanCoefficient_apply (A : Matrix (Fin q) (Fin q) ℝ)
    (v : EuclideanSpace ℝ (Fin q)) (i : Fin q) :
    euclideanCoefficient A v i = ∑ j, A i j * v j := rfl

/-- A coefficient that matches all ordinary jet indices matches every positive-order derivative
list, in particular the first, second, and third directional values. -/
theorem euclideanPartials_eq_of_affineJetMatching
    {f g : (Fin n → ℝ) → (Fin q → ℝ)} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (x : Fin n → ℝ) {A : Matrix (Fin q) (Fin q) ℝ} {b : Fin q → ℝ}
    (hmatch : ∀ i α, jetAt s g x i α = b i * constantOneJet n s α +
      ∑ j, A i j * jetAt s f x j α)
    (l : List (Fin n)) (hlo : 0 < l.length) (hhi : l.length ≤ s) :
    vectorCoordinatePartials (euclideanMap g) l x =
      euclideanCoefficient A (vectorCoordinatePartials (euclideanMap f) l x) := by
  let α : JetIndex n s := ⟨(l : Multiset (Fin n)).toFinsupp, (order_list l).trans_le hhi⟩
  ext i
  rw [euclideanCoefficient_apply, euclideanMap_coordinatePartial_eq hg]
  simp_rw [euclideanMap_coordinatePartial_eq hf]
  have h := hmatch i α
  have h0 : constantOneJet n s α = 0 := by
    simp [constantOneJet, α, toFinsupp_ne_zero_of_nonempty l hlo]
  rw [h0, mul_zero, zero_add] at h
  simpa only [jetAt_eq_coordinatePartials hf, jetAt_eq_coordinatePartials hg, α] using h

/-- If the first and second Euclidean coordinate derivatives span the target, the
positive-order scalar jet evaluations span the coordinate representation of the target. -/
theorem span_positiveJetEvaluations_of_span_derivatives
    {f : (Fin n → ℝ) → (Fin q → ℝ)} (hf : ContDiff ℝ ∞ f)
    (x : Fin n → ℝ) (hs : 2 ≤ s)
    (hspan : Submodule.span ℝ (Set.range (Sum.elim
      (fun i => vectorCoordinatePartials (euclideanMap f) [i] x)
      (fun p : Fin n × Fin n => vectorCoordinatePartials (euclideanMap f) [p.1, p.2] x))) = ⊤) :
    Submodule.span ℝ ((fun (α : JetIndex n s) a => jetAt s f x a α) ''
      {α | α.val ≠ 0}) = ⊤ := by
  let V := Submodule.span ℝ ((fun (α : JetIndex n s) a => jetAt s f x a α) ''
    {α | α.val ≠ 0})
  let e := euclideanCoordinates q
  have hm (l : List (Fin n)) (hn : 0 < l.length) (hl : l.length ≤ s) :
      e (vectorCoordinatePartials (euclideanMap f) l x) ∈ V := by
    let α : JetIndex n s := ⟨(l : Multiset (Fin n)).toFinsupp, (order_list l).trans_le hl⟩
    apply Submodule.subset_span
    refine ⟨α, toFinsupp_ne_zero_of_nonempty l hn, ?_⟩
    funext a
    exact (jetAt_eq_coordinatePartials hf x a l α.property).trans
      (euclideanMap_coordinatePartial_eq hf l x a).symm
  have ht : ⊤ ≤ V.comap e.toLinearEquiv.toLinearMap := by
    rw [← hspan]
    apply Submodule.span_le.mpr
    rintro _ ⟨i, rfl⟩
    cases i with
    | inl i => exact hm [i] (by simp) (by simpa using le_trans (by decide : 1 ≤ 2) hs)
    | inr p => exact hm [p.1, p.2] (by simp) (by simpa using hs)
  apply top_unique
  intro w _
  have hw : e (e.symm w) ∈ V := ht (Submodule.mem_top (x := e.symm w))
  simpa using hw

/-- A scalar residual kernel bounded by the affine family gives Euclidean derivative matching. -/
theorem exists_euclideanPartials_matching_of_residual
    {W : Type*} [AddCommGroup W] [Module ℝ W]
    {f g : (Fin n → ℝ) → (Fin q → ℝ)} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (x : Fin n → ℝ) (hs : 2 ≤ s)
    (hspan : Submodule.span ℝ (Set.range (Sum.elim
      (fun i => vectorCoordinatePartials (euclideanMap f) [i] x)
      (fun p : Fin n × Fin n => vectorCoordinatePartials (euclideanMap f) [p.1, p.2] x))) = ⊤)
    (L : (JetIndex n s → ℝ) →ₗ[ℝ] W) (hLone : L (constantOneJet n s) = 0)
    (hLf : ∀ a, L (jetAt s f x a) = 0) (hLg : ∀ a, L (jetAt s g x a) = 0)
    (hrank : Module.finrank ℝ L.ker ≤ 1 + q) :
    ∃ A : EuclideanSpace ℝ (Fin q) →L[ℝ] EuclideanSpace ℝ (Fin q),
      ∀ l : List (Fin n), 0 < l.length → l.length ≤ s →
        vectorCoordinatePartials (euclideanMap g) l x =
          A (vectorCoordinatePartials (euclideanMap f) l x) := by
  have hs' := span_positiveJetEvaluations_of_span_derivatives hf x hs hspan
  have hli := affineJetFamily_linearIndependent (constantOneJet n s) (jetAt s f x)
    (derivatives := {α | α.val ≠ 0})
    (fun a ha => if_neg ha)
    (by
      refine ⟨⟨0, by simp [order]⟩, ?_⟩
      simp [constantOneJet]) hs'
  obtain ⟨A, b, h⟩ := exists_affineJetMatching_of_finrank_ker_le L (constantOneJet n s)
    (jetAt s f x) (jetAt s g x) hli hLone hLf hLg (by simpa using hrank)
  exact ⟨euclideanCoefficient A, fun l hlo hhi =>
    euclideanPartials_eq_of_affineJetMatching hf hg x h l hlo hhi⟩

private theorem inner_firstPartials_eq_inducedMetricCoeff
    {f : (Fin n → ℝ) → (Fin q → ℝ)} (hf : ContDiff ℝ ∞ f)
    (x : Fin n → ℝ) (i j : Fin n) :
    ⟪vectorCoordinatePartials (euclideanMap f) [i] x,
      vectorCoordinatePartials (euclideanMap f) [j] x⟫ = inducedMetricCoeff f i j x := by
  rw [PiLp.inner_apply]
  unfold inducedMetricCoeff
  rw [Finset.sum_apply]
  apply Finset.sum_congr rfl
  intro a _
  rw [euclideanMap_coordinatePartial_eq hf, euclideanMap_coordinatePartial_eq hf]
  simp only [coordinatePartials]
  first | rfl | exact mul_comm _ _

/-- On a connected open chart, a scalar residual with the expected nullity at every point
and the common metric give a single Euclidean motion. -/
theorem exists_euclideanMotion_of_residual_chart
    {W : Type*} [AddCommGroup W] [Module ℝ W]
    {f g : (Fin n → ℝ) → (Fin q → ℝ)} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    {chart : Set (Fin n → ℝ)} (hopen : IsOpen chart) (hconnected : IsPreconnected chart)
    {x₀ : Fin n → ℝ} (hx₀ : x₀ ∈ chart) (hs : 3 ≤ s)
    (hspan : ∀ x ∈ chart, Submodule.span ℝ (Set.range (Sum.elim
      (fun i => vectorCoordinatePartials (euclideanMap f) [i] x)
      (fun p : Fin n × Fin n => vectorCoordinatePartials (euclideanMap f) [p.1, p.2] x))) = ⊤)
    (L : (Fin n → ℝ) → (JetIndex n s → ℝ) →ₗ[ℝ] W)
    (hLone : ∀ x ∈ chart, L x (constantOneJet n s) = 0)
    (hLf : ∀ x ∈ chart, ∀ a, L x (jetAt s f x a) = 0)
    (hLg : ∀ x ∈ chart, ∀ a, L x (jetAt s g x a) = 0)
    (hrank : ∀ x ∈ chart, Module.finrank ℝ (L x).ker ≤ 1 + q)
    (hmetric : ∀ i j, Set.EqOn (inducedMetricCoeff f i j) (inducedMetricCoeff g i j) chart) :
    ∃ (A : EuclideanSpace ℝ (Fin q) →L[ℝ] EuclideanSpace ℝ (Fin q))
      (b : EuclideanSpace ℝ (Fin q)),
      (∀ u v, ⟪A u, A v⟫ = ⟪u, v⟫) ∧
      Set.EqOn (euclideanMap g) (fun x => A (euclideanMap f x) + b) chart := by
  let direction : Fin n → (Fin n → ℝ) := fun i => Pi.single i 1
  let jf := DirectionalDerivatives.ofContDiff direction chart (contDiff_euclideanMap hf)
  let jg := DirectionalDerivatives.ofContDiff direction chart (contDiff_euclideanMap hg)
  apply exists_motion_of_pointwise_matching hopen hconnected jf jg (span_coordinateDirections n)
    (fun x _ i j => DirectionalDerivatives.ofContDiff_second_comm (contDiff_euclideanMap hf) x i j)
    hspan ?_ ?_ hx₀
  · intro x hx
    obtain ⟨A, hA⟩ := exists_euclideanPartials_matching_of_residual hf hg x
      (le_trans (by decide : 2 ≤ 3) hs) (hspan x hx) (L x) (hLone x hx)
      (hLf x hx) (hLg x hx) (hrank x hx)
    refine ⟨A, ?_, ?_, ?_⟩
    · intro i
      exact hA [i] (by simp) (by simpa using le_trans (by decide : 1 ≤ 3) hs)
    · intro i j
      exact hA [i, j] (by simp) (by simpa using le_trans (by decide : 2 ≤ 3) hs)
    · intro i j k
      exact hA [i, j, k] (by simp) (by simpa using hs)
  · intro x hx i j
    exact (inner_firstPartials_eq_inducedMetricCoeff hg x i j).trans
      ((hmetric i j hx).symm.trans (inner_firstPartials_eq_inducedMetricCoeff hf x i j).symm)

end GenericRigidity.Local
