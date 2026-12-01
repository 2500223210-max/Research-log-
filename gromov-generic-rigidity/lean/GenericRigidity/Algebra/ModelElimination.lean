module

public import GenericRigidity.Algebra.GraphGeometry
public import GenericRigidity.Algebra.RowElimination
public import GenericRigidity.Jets.MatrixVanishing

/-! Selected-row elimination on the actual explicit polynomial graph. -/

@[expose] public noncomputable section

namespace GenericRigidity.Algebra.ModelElimination

open GraphGeometry ScalarModel MvPolynomial
open GenericRigidity.Jets.Ordinary
open scoped BigOperators Topology ContDiff

variable {k : ℕ}

abbrev W (k : ℕ) := Component k → ℝ
abbrev R (k : ℕ) := Var k ⊕ Unit → ℝ

/-- Retain every gradient and each ij, Bi, Ai Hessian row; leave the diagonal and AB. -/
def splitRows (k : ℕ) : Data k ≃ₗ[ℝ] W k × R k where
  toFun t := (Sum.elim t.1 (fun j => t.2 (.inr (.inl j))),
    Sum.elim (fun v => t.2 (.inl v)) (fun _ => t.2 (.inr (.inr ()))))
  invFun p := (fun v => p.1 (.inl v), Sum.elim (fun v => p.2 (.inl v))
    (Sum.elim (fun j => p.1 (.inr j)) (fun _ => p.2 (.inr ()))))
  left_inv t := by
    apply Prod.ext
    · rfl
    · funext i
      rcases i with i | (i | ⟨⟩) <;> rfl
  right_inv p := by
    apply Prod.ext <;> funext i <;> cases i <;> rfl
  map_add' t u := by apply Prod.ext <;> funext i <;> cases i <;> rfl
  map_smul' r t := by apply Prod.ext <;> funext i <;> cases i <;> rfl

def selected (z : Var k → ℝ) : W k →ₗ[ℝ] W k :=
  (LinearMap.fst ℝ _ _).comp ((splitRows k).toLinearMap.comp (graphColumnMap z))

def remaining (z : Var k → ℝ) : W k →ₗ[ℝ] R k :=
  (LinearMap.snd ℝ _ _).comp ((splitRows k).toLinearMap.comp (graphColumnMap z))

def raw (z : Var k → ℝ) : Data k →ₗ[ℝ] R k where
  toFun t := Sum.elim (graphConstraintMap z t).1 (fun _ => (graphConstraintMap z t).2)
  map_add' t u := by funext i; cases i <;> simp
  map_smul' r t := by funext i; cases i <;> simp

theorem raw_complement (z : Var k → ℝ) (r : R k) :
    raw z ((splitRows k).symm (0,r)) =
      Sum.elim (fun i => r (.inl i)) (fun _ => z A * z B * r (.inr ())) := by
  funext i
  rcases i with i | ⟨⟩
  · rfl
  · simp [raw, graphConstraintMap_apply, mixedConstraint, scaleData, splitRows, rowPair]

theorem raw_graph (z : Var k → ℝ) (hz : ∀ i, z i ≠ 0) (w : W k) :
    raw z (graphColumnMap z w) = 0 := by
  have H : graphConstraintMap z (graphColumnMap z w) = 0 :=
    by
      change graphColumnMap z w ∈ LinearMap.ker (graphConstraintMap z)
      rw [← range_graphColumnMap_eq_ker z hz]
      exact ⟨w,rfl⟩
  funext i
  cases i <;> simp [raw, H]

theorem selected_injective (z : Var k → ℝ) (hz : ∀ i, z i ≠ 0) : Function.Injective (selected z) := by
  apply LinearMap.ker_eq_bot.mp
  apply LinearMap.ker_eq_bot'.mpr
  intro w hw
  have hs : (splitRows k) (graphColumnMap z w) = (0,remaining z w) :=
    Prod.ext hw rfl
  have hg : graphColumnMap z w = (splitRows k).symm (0,remaining z w) := (splitRows k).eq_symm_apply.mpr hs
  have hraw := raw_graph z hz w
  rw [hg, raw_complement] at hraw
  have hrem : remaining z w = 0 := by
    funext i
    rcases i with i | ⟨⟩
    · exact congrFun hraw (.inl i)
    · have hlast : z A * z B * remaining z w (.inr ()) = 0 := congrFun hraw (.inr ())
      exact (mul_eq_zero.mp hlast).resolve_left (mul_ne_zero (hz A) (hz B))
  have hcol : graphColumnMap z w = 0 := by simp [hg, hrem]
  exact (graphColumnMap_injective z hz) (hcol.trans (map_zero _).symm)

def selectedEquiv (z : Var k → ℝ) (hz : ∀ i, z i ≠ 0) : W k ≃ₗ[ℝ] W k :=
  LinearEquiv.ofInjectiveEndo (selected z) (selected_injective z hz)

/-- On its natural minor chart this is the remaining derivative block minus
the lower graph block times the inverse selected block applied to the selected data. -/
def eliminated (z : Var k → ℝ) : Data k →ₗ[ℝ] R k := by
  classical
  exact if hz : ∀ i, z i ≠ 0 then
    (RowElimination.eliminate (selectedEquiv z hz) (remaining z)).comp (splitRows k).toLinearMap else 0

theorem eliminated_apply (z : Var k → ℝ) (hz : ∀ i, z i ≠ 0) (t : Data k) :
    eliminated z t = ((splitRows k) t).2 - remaining z ((selectedEquiv z hz).symm ((splitRows k) t).1) := by
  simp [eliminated, hz]

theorem raw_eq_scaled_eliminated (z : Var k → ℝ) (hz : ∀ i, z i ≠ 0) (t : Data k) :
    raw z t = Sum.elim (fun i => eliminated z t (.inl i)) (fun _ => (z A*z B)*eliminated z t (.inr ())) := by
  let C := (raw z).comp (splitRows k).symm.toLinearMap
  have hC (w : W k) : C (selectedEquiv z hz w, remaining z w) = 0 := by
    change raw z ((splitRows k).symm ((splitRows k) (graphColumnMap z w))) = _
    rw [LinearEquiv.symm_apply_apply, raw_graph z hz]
  have he := LinearMap.congr_fun (RowElimination.factor_of_annihilates_graph (selectedEquiv z hz)
    (remaining z) C hC) ((splitRows k) t)
  have he' : raw z t = raw z ((splitRows k).symm (0, eliminated z t)) := by
    simpa [C, RowElimination.remainingRows, eliminated, hz] using he
  exact he'.trans (raw_complement z _)

/-- Eliminated derivative residual of a scalar polynomial at its actual absolute position. -/
def eliminatedPolynomial (p : Poly k) (c : GraphDomain k) : R k :=
  eliminated (c ∘ graphCoordinates k) (packedDerivativeAt (c ∘ graphCoordinates k) p)

/-- Smooth row data for the original diagonal equations and the scalar L row. -/
def rawPolynomial (p : Poly k) (x : GraphDomain k) : R k :=
  Sum.elim (fun i => graphEval (pderiv i (pderiv i p)) x) (fun _ => graphEval (L p) x)

theorem rawPolynomial_apply (p : Poly k) (x : GraphDomain k) :
    raw (x ∘ graphCoordinates k) (packedDerivativeAt (x ∘ graphCoordinates k) p) = rawPolynomial p x := by
  funext i
  cases i <;> simp [raw, rawPolynomial, graphConstraintMap_packedDerivativeAt,
    graphEval, renameEquiv_apply, eval_rename]

theorem contDiff_rawPolynomial (p : Poly k) : ContDiff ℝ ∞ (rawPolynomial p) := by
  apply contDiff_pi.mpr
  rintro (i | ⟨⟩) <;> exact smooth_graphEval _

def torus (k : ℕ) : Set (GraphDomain k) := {x | ∀ i : Var k, graphAxis i x ≠ 0}

theorem isOpen_torus (k : ℕ) : IsOpen (torus k) := by
  have h (i : Var k) : IsOpen {x : GraphDomain k | graphAxis i x ≠ 0} :=
    isOpen_ne_fun (contDiff_graphAxis i).continuous continuous_const
  simpa [torus, ← Set.ofPred_forall] using isOpen_iInter_of_finite h

theorem one_mem_torus (k : ℕ) : (fun _ => 1) ∈ torus k := fun _ => one_ne_zero

/-- Projection onto the single AB residual entry, as a fixed endomorphism. -/
def lastProjection (k : ℕ) : R k →L[ℝ] R k :=
  (ContinuousLinearMap.proj (R := ℝ) (.inr ())).smulRight (Pi.single (.inr ()) 1)

def undoWeight (k : ℕ) (x : GraphDomain k) : R k →L[ℝ] R k :=
  ContinuousLinearMap.id ℝ _ + ((graphAxis A x * graphAxis B x)⁻¹ - 1) • lastProjection k

theorem contDiffOn_undoWeight (k : ℕ) : ContDiffOn ℝ ∞ (undoWeight k) (torus k) := by
  have h : ContDiffOn ℝ ∞ (fun x : GraphDomain k => (graphAxis A x * graphAxis B x)⁻¹) (torus k) :=
    ((contDiff_graphAxis A).contDiffOn.mul (contDiff_graphAxis B).contDiffOn).inv
      fun x hx => mul_ne_zero (hx A) (hx B)
  exact contDiffOn_const.add ((h.sub contDiffOn_const).smul_const (lastProjection k))

theorem undoWeight_one (k : ℕ) : undoWeight k (fun _ => 1) = ContinuousLinearMap.id ℝ _ := by
  simp [undoWeight, graphAxis]

/-- Explicit inverse row change on arbitrary first/second derivative data. -/
theorem eliminated_eq_undoWeight (t : Data k) {x : GraphDomain k} (hx : x ∈ torus k) :
    eliminated (x ∘ graphCoordinates k) t = undoWeight k x (raw (x ∘ graphCoordinates k) t) := by
  let z := x ∘ graphCoordinates k
  have he := raw_eq_scaled_eliminated z hx t
  funext i
  rcases i with i | ⟨⟩
  · have hd := congrFun he (.inl i)
    simpa [undoWeight, lastProjection, Pi.single_apply, z] using hd.symm
  · have hab := congrFun he (.inr ())
    let ab := graphAxis A x * graphAxis B x
    have hab0 : ab ≠ 0 := mul_ne_zero (hx A) (hx B)
    change raw z t (.inr ()) = ab * eliminated z t (.inr ()) at hab
    simp only [undoWeight, add_apply, ContinuousLinearMap.id_apply, smul_apply,
      lastProjection, ContinuousLinearMap.smulRight_apply, ContinuousLinearMap.proj_apply,
      Pi.add_apply, Pi.smul_apply, Pi.single_eq_same, smul_eq_mul, mul_one]
    change _ = raw z t (.inr ()) + (ab⁻¹ - 1) * raw z t (.inr ())
    rw [hab]
    field_simp
    ring

theorem eliminatedPolynomial_eq_undoWeight (p : Poly k) {x : GraphDomain k} (hx : x ∈ torus k) :
    eliminatedPolynomial p x = undoWeight k x (rawPolynomial p x) := by
  rw [← rawPolynomial_apply]
  exact eliminated_eq_undoWeight _ hx

/-- On the fixed all-ones model chart, eliminating the selected derivative
rows preserves vanishing through any finite order on polynomial data. -/
theorem eliminatedPolynomial_vanishes_iff (s : ℕ) (p : Poly k) :
    VanishesThrough s (fun _ => 1) (eliminatedPolynomial p) ↔
      VanishesThrough s (fun _ => 1) (rawPolynomial p) := by
  apply vanishesThrough_iff_of_rowChange_germ (A := undoWeight k) (isOpen_torus k)
    (one_mem_torus k) (contDiffOn_undoWeight k) (contDiff_rawPolynomial p).contDiffOn
  · rw [undoWeight_one]
    exact ⟨ContinuousLinearEquiv.refl ℝ _, rfl⟩
  · filter_upwards [(isOpen_torus k).mem_nhds (one_mem_torus k)] with x hx
    exact eliminatedPolynomial_eq_undoWeight p hx

/-- The actual eliminated row system on the graph gives exactly the finite
residual kernel on the D-jet at ones. -/
theorem eliminatedJetKernel_eq (k : ℕ) :
    {J | VanishesThrough (k+2) (fun _ => 1)
      (eliminatedPolynomial (graphJetRepresentative k (k+4) (fun _ => 1) J))} =
    (LinearMap.ker (finiteGraphResidual k (fun _ => 1)) : Set (OrdinaryJet (k+2) 1 (k+4))) := by
  ext J
  let c : GraphDomain k := fun _ => 1
  let p := graphJetRepresentative k (k+4) c J
  change VanishesThrough (k+2) c (eliminatedPolynomial p) ↔ finiteGraphResidual k c J = 0
  rw [eliminatedPolynomial_vanishes_iff, vanishesThrough_iff_multiIndex_on
    (U := Set.univ) isOpen_univ (Set.mem_univ _) (contDiff_rawPolynomial p).contDiffOn]
  rw [finiteGraphResidual_apply]
  constructor
  · intro he
    apply Prod.ext
    · funext v α
      exact he (.inl v) α
    · funext α
      exact he (.inr ()) α
  · intro he v α
    rcases v with i | ⟨⟩
    · exact congrFun (congrFun (congrArg Prod.fst he) i) α
    · exact congrFun (congrArg Prod.snd he) α

/-- Submodule with carrier defined by prolongation of the eliminated rows. -/
def eliminatedJetKernel (k : ℕ) : Submodule ℝ (OrdinaryJet (k+2) 1 (k+4)) :=
  (LinearMap.ker (finiteGraphResidual k (fun _ => 1))).copy _ (eliminatedJetKernel_eq k)

theorem eliminatedJetKernel_eq_ker (k : ℕ) :
    eliminatedJetKernel k = LinearMap.ker (finiteGraphResidual k (fun _ => 1)) :=
  SetLike.coe_injective (eliminatedJetKernel_eq k)

theorem finrank_eliminatedJetKernel (k : ℕ) :
    Module.finrank ℝ (eliminatedJetKernel k) = (k+2)*(k+3)/2 := by
  rw [eliminatedJetKernel_eq_ker, finrank_finiteGraphKernel]

/-- Actual first and second coordinate derivative column of a scalar function. -/
def smoothData (u : GraphDomain k → ℝ) (x : GraphDomain k) : Data k :=
  (fun i => graphPartial i u x, fun r => graphPartial (rowPair r).1 (graphPartial (rowPair r).2 u) x)

def eliminatedSmooth (u : GraphDomain k → ℝ) (x : GraphDomain k) : R k :=
  eliminated (x ∘ graphCoordinates k) (smoothData u x)

def rawSmooth (u : GraphDomain k → ℝ) (x : GraphDomain k) : R k :=
  Sum.elim (fun v => graphPartial v (graphPartial v u) x) (fun _ => smoothGraphL k u x)

theorem raw_smoothData (u : GraphDomain k → ℝ) (hu : ContDiff ℝ ∞ u) (x : GraphDomain k) :
    raw (x ∘ graphCoordinates k) (smoothData u x) = rawSmooth u x := by
  funext i
  rcases i with i | ⟨⟩
  · rfl
  · change mixedConstraint (scaleData (x ∘ graphCoordinates k) (smoothData u x)).2 = smoothGraphL k u x
    rw [smoothGraphL_eq_unordered k u hu]
    simp [mixedConstraint, scaleData, rowPair, smoothData, smoothGraphMixed, graphAxis,
      Finset.sum_filter, Finset.sum_apply]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    by_cases h : i < j <;> simp [h, graphAxis]

theorem contDiff_rawSmooth (u : GraphDomain k → ℝ) (hu : ContDiff ℝ ∞ u) :
    ContDiff ℝ ∞ (rawSmooth u) := by
  apply contDiff_pi.mpr
  rintro (i | ⟨⟩)
  · exact contDiff_graphPartial _ (contDiff_graphPartial _ hu)
  · change ContDiff ℝ ∞ (smoothGraphL k u)
    apply ContDiff.add _ (contDiff_smoothGraphMixed _ _ hu)
    apply ContDiff.sub
    · exact (by simpa only [← Finset.sum_apply] using ContDiff.sum (fun i (_ : i ∈ Finset.univ) =>
        ContDiff.sum (fun j (_ : j ∈ Finset.univ.erase i) => contDiff_smoothGraphMixed (ScalarModel.x i) (ScalarModel.x j) hu)))
    · simpa only [← Finset.sum_apply] using ContDiff.sum (fun i (_ : i ∈ Finset.univ) =>
        contDiff_smoothGraphMixed A (ScalarModel.x i) hu)

theorem eliminatedSmooth_congr_germ {u v : GraphDomain k → ℝ} {c : GraphDomain k}
    (h : u =ᶠ[𝓝 c] v) : eliminatedSmooth u =ᶠ[𝓝 c] eliminatedSmooth v := by
  have first (i : Var k) : graphPartial i u =ᶠ[𝓝 c] graphPartial i v := coordinatePartial_congr_germ _ h
  have second (i j : Var k) : graphPartial i (graphPartial j u) =ᶠ[𝓝 c] graphPartial i (graphPartial j v) :=
    coordinatePartial_congr_germ _ (first j)
  filter_upwards [Filter.eventually_all.mpr first,
    Filter.eventually_all.mpr (fun i => Filter.eventually_all.mpr (second i))] with x hf hs
  unfold eliminatedSmooth
  congr 1
  exact Prod.ext (funext hf) (funext fun r => hs (rowPair r).1 (rowPair r).2)

/-- The eliminated equations of an arbitrary smooth representative vanish to
order D−2 at ones exactly for the computed finite graph-jet kernel. -/
theorem eliminatedSmooth_vanishes_iff (u : GraphDomain k → ℝ) (hu : ContDiff ℝ ∞ u) :
    VanishesThrough (k+2) (fun _ => 1) (eliminatedSmooth u) ↔
      graphScalarJet (k+4) (fun _ => 1) u ∈ LinearMap.ker (finiteGraphResidual k (fun _ => 1)) := by
  let c : GraphDomain k := fun _ => 1
  have H : VanishesThrough (k+2) c (eliminatedSmooth u) ↔ VanishesThrough (k+2) c (rawSmooth u) := by
    apply vanishesThrough_iff_of_rowChange_germ (A := undoWeight k) (isOpen_torus k)
      (one_mem_torus k) (contDiffOn_undoWeight k) (contDiff_rawSmooth u hu).contDiffOn
    · rw [undoWeight_one]; exact ⟨ContinuousLinearEquiv.refl ℝ _, rfl⟩
    · filter_upwards [(isOpen_torus k).mem_nhds (one_mem_torus k)] with x hx
      rw [← raw_smoothData u hu x]
      exact eliminated_eq_undoWeight _ hx
  change VanishesThrough (k+2) c (eliminatedSmooth u) ↔ finiteGraphResidual k c (graphScalarJet (k+4) c u) = 0
  rw [H, vanishesThrough_iff_multiIndex_on (U := Set.univ) isOpen_univ (Set.mem_univ _) (contDiff_rawSmooth u hu).contDiffOn]
  rw [show finiteGraphResidual k c (graphScalarJet (k+4) c u) = smoothGraphResidual k c u from
    (smoothGraphResidual_eq_finiteGraphResidual k c u hu).symm]
  constructor
  · intro he
    apply Prod.ext
    · funext v α; exact he (.inl v) α
    · funext α; exact he (.inr ()) α
  · intro he v α
    rcases v with i | ⟨⟩
    · exact congrFun (congrFun (congrArg Prod.fst he) i) α
    · exact congrFun (congrArg Prod.snd he) α

theorem eliminatedSmooth_vanishes_iff_on {U : Set (GraphDomain k)} (hU : IsOpen U)
    (hc : (fun _ => 1) ∈ U) (u : GraphDomain k → ℝ) (hu : ContDiffOn ℝ ∞ u U) :
    VanishesThrough (k+2) (fun _ => 1) (eliminatedSmooth u) ↔
      graphScalarJet (k+4) (fun _ => 1) u ∈ LinearMap.ker (finiteGraphResidual k (fun _ => 1)) := by
  obtain ⟨v,hv,hg⟩ := exists_global_smooth_of_contDiffOn hU hc hu
  rw [← vanishesThrough_congr_germ (eliminatedSmooth_congr_germ hg), ← graphScalarJet_congr_germ hg]
  exact eliminatedSmooth_vanishes_iff v hv

end GenericRigidity.Algebra.ModelElimination
