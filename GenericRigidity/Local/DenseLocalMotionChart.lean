module

public import GenericRigidity.Jets.RelationGoodSet
public import GenericRigidity.Local.OrdinaryRecoveryChart
public import GenericRigidity.Local.ProlongedModelRows
public import GenericRigidity.Local.SmoothLocalMotion
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

/-! Combine ordinary recovery and residual rank in one principal open jet chart. -/

public section

open GenericRigidity.Jets GenericRigidity.Jets.ChartBridge MvPolynomial Filter
open scoped ContDiff Topology RealInnerProductSpace

namespace GenericRigidity.Local

open MetricSymbol

variable {n d e : ℕ} {r : Type*} [Fintype r] [DecidableEq r]

private theorem derivativeList_order (l : List (Fin n)) :
    order (l : Multiset (Fin n)).toFinsupp = l.length := by
  induction l with
  | nil => simp [order]
  | cons i l ih =>
    change order (i ::ₘ (l : Multiset (Fin n))).toFinsupp = _
    rw [← Multiset.singleton_add, map_add, Multiset.toFinsupp_singleton]
    change Finsupp.degree (Finsupp.single i 1 + (l : Multiset (Fin n)).toFinsupp) = _
    rw [map_add, Finsupp.degree_single]
    change 1 + order (l : Multiset (Fin n)).toFinsupp = _
    rw [ih, Nat.add_comm]
    rfl

private def derivativeListIndex (l : List (Fin n)) (h : l.length ≤ d) : JetIndex n d :=
  ⟨(l : Multiset (Fin n)).toFinsupp, by rw [derivativeList_order]; exact h⟩

/-- Polynomial minor selecting the ordinary derivatives assigned to the
pivot rows of the prolonged residual. -/
noncomputable def residualPivotMinorPolynomial {q : ℕ} (rows : Fin q ⊕ r → List (Fin n))
    (hrows : ∀ j, (rows j).length ≤ 2) (hd : 2 ≤ d) :
    MvPolynomial (JetVariable n q d) ℝ :=
  Matrix.det (Matrix.of fun i : Fin q => fun a : Fin q =>
    X (a, derivativeListIndex (rows (.inl i)) ((hrows _).trans hd)))

private theorem formalPartials_eq_partials (P : MvPolynomial (Fin n) ℝ) (l : List (Fin n)) :
    formalPartials P l = partials P l := by
  induction l generalizing P with
  | nil => rfl
  | cons i l ih => exact ih (pderiv i P)

omit [Fintype r] [DecidableEq r] in
theorem eval_residualPivotMinorPolynomial_model {q : ℕ}
    (rows : Fin q ⊕ r → List (Fin n)) (hrows : ∀ j, (rows j).length ≤ 2)
    (hd : 2 ≤ d) (u : OrdinaryJet n q d) :
    eval (Function.uncurry u) (residualPivotMinorPolynomial rows hrows hd) =
      eval 0 (modelPivotRows rows u).det := by
  rw [residualPivotMinorPolynomial, RingHom.map_det, RingHom.map_det]
  congr 1
  ext i a
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.of_apply, eval_X, Function.uncurry,
    modelPivotRows, formalPartials_eq_partials]
  exact (partials_taylorPolynomial_at_zero u a _ (derivativeListIndex _ ((hrows _).trans hd)).property).symm

private theorem vectorPartials_eventuallyEq
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {f g : (Fin n → ℝ) → F} {x : Fin n → ℝ}
    (h : f =ᶠ[𝓝 x] g) (l : List (Fin n)) :
    vectorCoordinatePartials f l =ᶠ[𝓝 x] vectorCoordinatePartials g l := by
  induction l generalizing f g with
  | nil => exact h
  | cons i l ih =>
    apply ih
    filter_upwards [h.eventuallyEq_nhds] with y hy
    rw [hy.fderiv_eq (𝕜 := ℝ)]

omit [Fintype r] [DecidableEq r] in
theorem span_firstSecond_of_residualPivotMinor {q : ℕ}
    (rows : Fin q ⊕ r → List (Fin n)) (hne : ∀ j, rows j ≠ [])
    (hrows : ∀ j, (rows j).length ≤ 2) (hd : 2 ≤ d)
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {f : (Fin n → ℝ) → Fin q → ℝ}
    (hf : ContDiffOn ℝ ∞ f U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hdet : eval (Function.uncurry (jetAt d f x)) (residualPivotMinorPolynomial rows hrows hd) ≠ 0) :
    Submodule.span ℝ (Set.range (Sum.elim
      (fun i => vectorCoordinatePartials (euclideanMap f) [i] x)
      (fun p : Fin n × Fin n => vectorCoordinatePartials (euclideanMap f) [p.1,p.2] x))) = ⊤ := by
  obtain ⟨F, hF, heq⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hf hx
  rw [← jetAt_eventuallyEq heq] at hdet
  let E := euclideanCoordinates q
  let w (i : Fin q) := vectorCoordinatePartials (euclideanMap F) (rows (.inl i)) x
  let M : Matrix (Fin q) (Fin q) ℝ := Matrix.of fun i a => E (w i) a
  have hentries : (eval (Function.uncurry (jetAt d F x))).mapMatrix
      (Matrix.of fun i : Fin q => fun a : Fin q =>
        X (a, derivativeListIndex (rows (.inl i)) ((hrows _).trans hd))) = M := by
    ext i a
    simp only [RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.of_apply, eval_X, Function.uncurry]
    rw [show (jetAt d F x) a (derivativeListIndex (rows (.inl i)) ((hrows _).trans hd)) =
        coordinatePartials (fun y => F y a) (rows (.inl i)) x from
      jetAt_eq_coordinatePartials hF x a _ (derivativeListIndex _ ((hrows _).trans hd)).property]
    exact (euclideanMap_coordinatePartial_eq hF _ _ _).symm
  rw [residualPivotMinorPolynomial, RingHom.map_det, hentries] at hdet
  have hunit : IsUnit M := by
    rw [Matrix.isUnit_iff_isUnit_det]
    exact isUnit_iff_ne_zero.mpr hdet
  have hli : LinearIndependent ℝ M := Matrix.linearIndependent_rows_iff_isUnit.mpr hunit
  have htop := hli.span_eq_top_of_card_eq_finrank' (by
    rw [Module.finrank_fintype_fun_eq_card])
  let S := Submodule.span ℝ (Set.range (Sum.elim
    (fun i => vectorCoordinatePartials (euclideanMap f) [i] x)
    (fun p : Fin n × Fin n => vectorCoordinatePartials (euclideanMap f) [p.1,p.2] x)))
  have hW (i : Fin q) : w i ∈ S := by
    have hg : euclideanMap F =ᶠ[𝓝 x] euclideanMap f :=
      heq.mono fun y hy => congrArg E.symm hy
    have hw := (vectorPartials_eventuallyEq hg (rows (.inl i))).eq_of_nhds
    change w i = _ at hw
    rw [hw]
    apply Submodule.subset_span
    let j : Fin q ⊕ r := .inl i
    have hlen := hrows j
    cases hj : rows j with
    | nil => exact (hne j hj).elim
    | cons a l =>
      cases l with
      | nil => exact ⟨Sum.inl a, rfl⟩
      | cons b l =>
        cases l with
        | nil => exact ⟨Sum.inr (a,b), rfl⟩
        | cons c l => simp [hj] at hlen <;> omega
  let L := E.toLinearEquiv.toLinearMap
  have hs : Submodule.span ℝ (Set.range M) ≤ S.map L := by
    rw [Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    exact ⟨w i, hW i, rfl⟩
  change S = ⊤
  apply top_unique
  intro v _
  have hv : L v ∈ S.map L := hs (by rw [htop]; exact Submodule.mem_top)
  obtain ⟨w', hw', hv'⟩ := hv
  exact E.injective hv' ▸ hw'

/-- One ordinary jet polynomial whose nonzero locus implies local Euclidean
rigidity for every compatible smooth map. Density is in the finite jet space. -/
@[expose] def HasDenseLocalMotionPolynomial (n : ℕ) : Prop :=
    let q := n * (n+1) / 2 - 1
    ∃ (s : ℕ) (R : MvPolynomial (JetVariable n q s) ℝ), R ≠ 0 ∧
      (IsOpen {u : OrdinaryJet n q s | eval (Function.uncurry u) R ≠ 0} ∧
        Dense {u : OrdinaryJet n q s | eval (Function.uncurry u) R ≠ 0}) ∧
      ∀ {U : Set (Fin n → ℝ)}, IsOpen U →
        ∀ {f g : (Fin n → ℝ) → Fin q → ℝ}, ContDiffOn ℝ ∞ f U → ContDiffOn ℝ ∞ g U →
        (∀ i j, Set.EqOn (ChartBridge.inducedMetricCoeff f i j)
          (ChartBridge.inducedMetricCoeff g i j) U) →
        ∀ x ∈ U, eval (Function.uncurry (jetAt s f x)) R ≠ 0 →
        ∃ (A : EuclideanSpace ℝ (Fin q) →L[ℝ] EuclideanSpace ℝ (Fin q))
          (b : EuclideanSpace ℝ (Fin q)),
          (∀ u v, ⟪A u, A v⟫ = ⟪u, v⟫) ∧
          (euclideanMap g =ᶠ[𝓝 x] fun y => A (euclideanMap f y) + b)

/-- Combine the residual and metric recovery certificates at a common jet order. -/
theorem exists_denseLocalMotionChart_of_residual
    (hn : 2 ≤ n) (hdegree : e+2 ≤ d) (hd : 3 ≤ d)
    (rows : Fin (n * (n+1) / 2 - 1) ⊕ r → List (Fin n))
    (hne : ∀ j, rows j ≠ []) (hrows : ∀ j, (rows j).length ≤ 2)
    (P : MvPolynomial (JetVariable n (n * (n+1) / 2 - 1) d) ℝ) (hP : P ≠ 0)
    (hnull : ∀ u, eval (Function.uncurry u) P ≠ 0 →
      Module.finrank ℝ (prolongedResidualAt (e := e) rows u).ker ≤ 1 + (n * (n+1) / 2 - 1))
    (hspan : ∀ {U : Set (Fin n → ℝ)} {f : (Fin n → ℝ) → Fin (n * (n+1) / 2 - 1) → ℝ},
      IsOpen U → ContDiffOn ℝ ∞ f U → ∀ x ∈ U,
      eval (Function.uncurry (jetAt d f x)) P ≠ 0 →
      Submodule.span ℝ (Set.range (Sum.elim
        (fun i => vectorCoordinatePartials (euclideanMap f) [i] x)
        (fun p : Fin n × Fin n => vectorCoordinatePartials (euclideanMap f) [p.1,p.2] x))) = ⊤) :
    HasDenseLocalMotionPolynomial n := by
  classical
  unfold HasDenseLocalMotionPolynomial
  dsimp only
  let q := n * (n+1) / 2 - 1
  obtain ⟨K, Q, hQ, hmatch⟩ := exists_maximalTarget_smoothRecoveryChart n hn
  let s := max (K+1) d
  let order : Bool → ℕ := fun b => if b then K+1 else d
  let poly : (b : Bool) → MvPolynomial (JetVariable n q (order b)) ℝ :=
    fun b => match b with | false => P | true => Q
  have horder (b : Bool) : order b ≤ s := by
    cases b
    · exact le_max_right _ _
    · exact le_max_left _ _
  have hpoly (b : Bool) : poly b ≠ 0 := by
    cases b
    · exact hP
    · exact hQ
  obtain ⟨R, hR, hcert⟩ :=
    exists_common_jet_nonvanishing_polynomial order horder poly hpoly
  have htop := isOpen_dense_ordinaryJet_eval_ne_zero R hR
  refine ⟨s, R, hR, htop, ?_⟩
  intro U hU f g hf hg hmetric x hx hxR
  let G := U ∩ (jetAt s f) ⁻¹' {u : OrdinaryJet n q s | eval (Function.uncurry u) R ≠ 0}
  have hOpen : IsOpen G := (contDiffOn_jetAt s hU hf).continuousOn.isOpen_inter_preimage hU htop.1
  have hGU : G ⊆ U := Set.inter_subset_left
  have hxG : x ∈ G := ⟨hx, hxR⟩
  have hPg (y : Fin n → ℝ) (hy : y ∈ G) :
      eval (Function.uncurry (jetAt d f y)) P ≠ 0 := by
    have hh := (hcert (jetAt s f y)).mp hy.2 false
    exact hh
  have hQg (y : Fin n → ℝ) (hy : y ∈ G) :
      eval (Function.uncurry (jetAt (K+1) f y)) Q ≠ 0 := by
    have hh := (hcert (jetAt s f y)).mp hy.2 true
    exact hh
  apply exists_local_euclideanMotion_of_firstSecond_matching rows hne hrows hdegree hd
    hOpen (hf.mono hGU) (hg.mono hGU) hxG ?_ ?_ ?_
    (fun i j => (hmetric i j).mono hGU)
  · intro y hy
    exact hspan hU hf y (hGU hy) (hPg y hy)
  · intro y hy
    exact hnull _ (hPg y hy)
  · intro y hy b
    obtain ⟨c, hfirst, hsecond⟩ := hmatch hU hf hg
      (fun y hy i j => (hmetric i j hy).symm) y (hGU hy) (hQg y hy) b
    refine ⟨c, ?_⟩
    intro j
    have hlen := hrows j
    have hjne := hne j
    cases hj : rows j with
    | nil => exact (hjne hj).elim
    | cons i tail =>
      cases tail with
      | nil => exact (hfirst i).symm
      | cons k rest =>
        cases rest with
        | nil => exact (hsecond i k).symm
        | cons l more => simp [hj] at hlen <;> omega

/-- A single scalar model with invertible pivot block and the model nullity
bound supplies the dense local-motion polynomial. -/
theorem exists_denseLocalMotionChart_of_residualModel
    (hn : 2 ≤ n) (hdegree : e+2 ≤ d) (hd : 3 ≤ d)
    (rows : Fin (n * (n+1) / 2 - 1) ⊕ r → List (Fin n))
    (hne : ∀ j, rows j ≠ []) (hrows : ∀ j, (rows j).length ≤ 2)
    (model : OrdinaryJet n (n * (n+1) / 2 - 1) d)
    (hpivot : eval 0 (modelPivotRows rows model).det ≠ 0)
    (hmodel : Module.finrank ℝ (prolongedResidualAt (e := e) rows model).ker ≤
      1 + (n * (n+1) / 2 - 1)) : HasDenseLocalMotionPolynomial n := by
  have hd' : 2 ≤ d := by omega
  let Q := residualPivotMinorPolynomial rows hrows hd'
  have hQ : eval (Function.uncurry model) Q ≠ 0 := by
    simpa only [Q, eval_residualPivotMinorPolynomial_model] using hpivot
  obtain ⟨P, hP, _, hchart⟩ :=
    exists_prolongedResidualRankChart rows model _ Q hQ hmodel
  apply exists_denseLocalMotionChart_of_residual hn hdegree hd rows hne hrows P hP
  · exact fun u hu => (hchart u hu).2
  · intro U f hU hf x hx hP
    exact span_firstSecond_of_residualPivotMinor rows hne hrows hd' hU hf hx (hchart _ hP).1

end GenericRigidity.Local
