module

public import GenericRigidity.Exceptional.CombinedDensity
public import GenericRigidity.Jets.Truncation
public import GenericRigidity.Global.LocalMotionFields
public import GenericRigidity.Local.LocalMotionPolynomial
public import GenericRigidity.TargetReduction

/-! # Generic metric rigidity from the combined closed exceptional fiber -/

@[expose] public section

open Set Filter Function MvPolynomial
open GenericRigidity.Jets GenericRigidity.Exceptional GenericRigidity.Whitney
open scoped Manifold Topology ContDiff RealInnerProductSpace

namespace GenericRigidity.Gluing

variable {n : ℕ} {M : Type*} [TopologicalSpace M]
  [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
  [IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M]
  [T2Space M] [SecondCountableTopology M] [PreconnectedSpace M]

/-- Use a positive maximal target, expressed as d+1 so all combined-fiber
results use the same labels. The test polynomial can have any order, even zero. -/
private theorem maximal_of_polynomial {s d : ℕ} (htarget : d+2 = n*(n+1)/2)
    (R : MvPolynomial (JetVariable n (d+1) s) ℝ) (hR : R ≠ 0)
    (hlocal : ∀ {U : Set (Fin n → ℝ)}, IsOpen U →
      ∀ {f g : (Fin n → ℝ) → Fin (d+1) → ℝ}, ContDiffOn ℝ ∞ f U → ContDiffOn ℝ ∞ g U →
      (∀ i j, EqOn (ChartBridge.inducedMetricCoeff f i j) (ChartBridge.inducedMetricCoeff g i j) U) →
      ∀ x ∈ U, eval (uncurry (jetAt s f x)) R ≠ 0 →
      ∃ (A : EuclideanSpace ℝ (Fin (d+1)) →L[ℝ] EuclideanSpace ℝ (Fin (d+1)))
        (b : EuclideanSpace ℝ (Fin (d+1))),
        (∀ u v, ⟪A u, A v⟫ = ⟪u, v⟫) ∧
        (Local.euclideanMap g =ᶠ[𝓝 x] fun y => A (Local.euclideanMap f y) + b)) :
    GenericMetricRigidity n (d+1) M := by
  classical
  intro _ _ _
  let X := EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin n)
  let Y := EuclideanSpace.equiv (𝕜 := ℝ) (ι := Fin (d+1))
  let P := rename (includeJetVariable (Nat.le_succ s)) R
  have hP : P ≠ 0 := fun hz => hR (rename_injective _ (includeJetVariable_injective _)
    (hz.trans (map_zero _).symm))
  have hs : 2 ≤ (s+1)+1 := by omega
  obtain ⟨m, _, r, hr, ⟨a, ha, hend⟩, _, hcrit, _, _⟩ := exists_finite_critical_bad_family P hP
  have hrel := coordinateRelations_combinedBadFiber hs htarget r m (by
    simpa only [Fintype.card_prod, Fintype.card_fin, card_jetIndex] using hcrit)
  obtain ⟨ι, hι, ⟨C⟩⟩ := exists_countable_compactChartCover (E := EuclideanSpace ℝ (Fin n)) (M := M)
  letI : Countable ι := hι
  obtain ⟨ho, hd⟩ := isOpen_dense_combinedCoverAvoidance_constant
    hs X Y (nonemptyChartCover C) r m hrel
  refine ⟨_, ho, hd, ?_⟩
  intro f hf g hmetric
  apply global_motion_of_combinedChartAvoidance hs X Y (nonemptyChartTest C)
    (fun i => interior (C.block i.val)) (fun _ => isOpen_interior)
    (fun _ => interior_subset) (exists_nonempty_block_interior C)
    (fun _ => r) (fun _ => m) (fun _ => a) (fun _ => ha) (fun _ => hend) f g hf
  intro x hx
  obtain ⟨i, hi, hval⟩ := mem_iUnion.mp hx
  let e := C.chart i.val
  have hex : x ∈ e.source := C.block_subset_source i.val (interior_subset hi)
  have hxe : X (e x) ∈ euclideanChartTarget e := e.map_source hex
  have hrank : eval (uncurry (jetAt (s+1) (euclideanChartCoordinates e f) (X (e x)))) (r 0) ≠ 0 :=
    hval
  rw [hr, show P = rename (includeJetVariable (Nat.le_succ s)) R from rfl,
    eval_rename, jetAt_includeVariable] at hrank
  have he := C.compatible i.val
  obtain ⟨L, b, hL, hgr⟩ := hlocal (isOpen_euclideanChartTarget e)
    (contDiffOn_euclideanChartCoordinates e he f) (contDiffOn_euclideanChartCoordinates e he g)
    (inducedMetricCoeff_eqOn_of_pullbackMetric_eq e he f g hmetric.symm) _ hxe hrank
  have hg : (fun y => g (ordinaryChartParam e y)) =ᶠ[𝓝 (X (e x))]
      fun y => L (f (ordinaryChartParam e y)) + b := by
    filter_upwards [hgr] with y hy
    rw [← toLp_euclideanChartCoordinates e f y, ← toLp_euclideanChartCoordinates e g y]
    exact hy
  obtain ⟨Q, hQ⟩ := eventuallyEq_manifold_of_euclideanChartMotion e f g hex L b hL hg
  exact ⟨Q, b, hQ⟩

/-- Any actual local-motion polynomial in the maximal dimension yields generic
rigidity there via the ordinary closed exceptional fibers. -/
theorem genericMetricRigidity_maximal_of_localPolynomial (hn : 2 ≤ n)
    (hp : Local.HasDenseLocalMotionPolynomial n) :
    GenericMetricRigidity n (n*(n+1)/2-1) M := by
  unfold Local.HasDenseLocalMotionPolynomial at hp
  dsimp only at hp
  have hprod : 2*3 ≤ n*(n+1) := Nat.mul_le_mul hn (by omega)
  generalize hq : n*(n+1)/2-1 = q at hp ⊢
  cases q with
  | zero => omega
  | succ d =>
    obtain ⟨s, R, hR, _, hlocal⟩ := hp
    exact maximal_of_polynomial (by omega) R hR hlocal

/-- Full generic metric rigidity in the paper's dimension range for arbitrary
smooth comparison maps, including on noncompact or empty sources. -/
theorem genericMetricRigidity (n q : ℕ) (M : Type*) [TopologicalSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    [IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M]
    [T2Space M] [SecondCountableTopology M] [PreconnectedSpace M] :
    GenericMetricRigidity n q M := by
  intro hn hq hlt
  have hmax : GenericMetricRigidity n (n*(n+1)/2-1) M :=
    genericMetricRigidity_maximal_of_localPolynomial hn (Local.exists_denseLocalMotionPolynomial n hn)
  exact (genericMetricRigidity_of_maximal hmax q) hn hq hlt

end GenericRigidity.Gluing
