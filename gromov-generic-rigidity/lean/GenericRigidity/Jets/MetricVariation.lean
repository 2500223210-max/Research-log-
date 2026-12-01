module

public import GenericRigidity.Jets.LocalSmoothJet
public import GenericRigidity.Jets.TotalDerivative
public import GenericRigidity.Jets.PolynomialRelation

@[expose] public section
noncomputable section
namespace GenericRigidity.Jets

open MvPolynomial
open scoped ContDiff

variable {n q s : ℕ}

theorem smoothMetric_swap (F : (Fin n → ℝ) → Fin q → ℝ) (i j : Fin n) :
    smoothMetric F i j = smoothMetric F j i := by
  funext x
  simp only [smoothMetric, mul_comm]

/-- The actual finite coordinate jet of the Euclidean pullback metric, indexed
once for each unordered source-coordinate pair. -/
def smoothMetricJet (s : ℕ) (F : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ)
    (v : MetricVariable n s) : ℝ :=
  Sym2.lift ⟨fun i j => smoothCoordinate (smoothMetric F i j) x v.2.val,
    fun i j => congrArg (fun m => smoothCoordinate m x v.2.val) (smoothMetric_swap F i j)⟩ v.1

theorem smoothMetricJet_eq_eval {F : (Fin n → ℝ) → Fin q → ℝ} (hF : ContDiff ℝ ∞ F)
    (x : Fin n → ℝ) (v : MetricVariable n s) :
    smoothMetricJet s F x v = eval (Function.uncurry (jetAt (s+1) F x)) (metricJetFamily q s v) := by
  obtain ⟨z, α⟩ := v
  induction z using Sym2.inductionOn with
  | _ i j =>
    simpa [smoothMetricJet, eval_metricJetPoly] using smoothCoordinate_smoothMetric hF x i j α

theorem eval_smoothMetricJet_relation {F : (Fin n → ℝ) → Fin q → ℝ} (hF : ContDiff ℝ ∞ F)
    (x : Fin n → ℝ) (P : MvPolynomial (MetricVariable n s) ℝ)
    (hP : aeval (metricJetFamily q s) P = 0) : eval (smoothMetricJet s F x) P = 0 := by
  rw [show smoothMetricJet s F x = _ from funext (smoothMetricJet_eq_eval hF x)]
  exact eval_polynomial_relation _ _ hP _

/-- Affine variation of a map in a smooth vector field along that map. -/
def variedMap (F W : (Fin n → ℝ) → Fin q → ℝ) (t : ℝ) (x : Fin n → ℝ) (a : Fin q) :=
  F x a + t * W x a

theorem contDiff_variedMap {F W : (Fin n → ℝ) → Fin q → ℝ} (hF : ContDiff ℝ ∞ F)
    (hW : ContDiff ℝ ∞ W) (t : ℝ) : ContDiff ℝ ∞ (variedMap F W t) :=
  contDiff_pi.mpr fun a => ((contDiff_pi.mp hF) a).add (contDiff_const.mul ((contDiff_pi.mp hW) a))

/-- The mixed term in the metric of F+tW. -/
def metricVariation (F W : (Fin n → ℝ) → Fin q → ℝ) (i j : Fin n) (x : Fin n → ℝ) : ℝ :=
  ∑ a, (coordDeriv i (fun z => F z a) x * coordDeriv j (fun z => W z a) x +
    coordDeriv i (fun z => W z a) x * coordDeriv j (fun z => F z a) x)

theorem metricVariation_swap (F W : (Fin n → ℝ) → Fin q → ℝ) (i j : Fin n) :
    metricVariation F W i j = metricVariation F W j i := by
  funext x
  apply Finset.sum_congr rfl
  intro a _
  ring

def smoothVariationJet (s : ℕ) (F W : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ)
    (v : MetricVariable n s) : ℝ :=
  Sym2.lift ⟨fun i j => smoothCoordinate (metricVariation F W i j) x v.2.val,
    fun i j => congrArg (fun m => smoothCoordinate m x v.2.val) (metricVariation_swap F W i j)⟩ v.1

private theorem coordDeriv_affine {f g : (Fin n → ℝ) → ℝ} (hf : ContDiff ℝ ∞ f)
    (hg : ContDiff ℝ ∞ g) (t : ℝ) (i : Fin n) :
    coordDeriv i (fun x => f x + t * g x) = fun x => coordDeriv i f x + t * coordDeriv i g x := by
  funext x
  have hf' := hf.differentiable (by simp) x
  have hg' := hg.differentiable (by simp) x
  simp [coordDeriv, fderiv_fun_add hf' (hg'.const_mul t), fderiv_const_mul hg' t]

theorem smoothMetric_variedMap {F W : (Fin n → ℝ) → Fin q → ℝ} (hF : ContDiff ℝ ∞ F)
    (hW : ContDiff ℝ ∞ W) (t : ℝ) (i j : Fin n) (x : Fin n → ℝ) :
    smoothMetric (variedMap F W t) i j x =
      smoothMetric F i j x + t * metricVariation F W i j x + t^2 * smoothMetric W i j x := by
  simp only [smoothMetric, metricVariation, variedMap, Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro a _
  rw [coordDeriv_affine ((contDiff_pi.mp hF) a) ((contDiff_pi.mp hW) a),
    coordDeriv_affine ((contDiff_pi.mp hF) a) ((contDiff_pi.mp hW) a)]
  ring

private theorem partials_affine {f g : (Fin n → ℝ) → ℝ} (hf : ContDiff ℝ ∞ f)
    (hg : ContDiff ℝ ∞ g) (t : ℝ) (l : List (Fin n)) :
    coordinatePartials (fun x => f x + t * g x) l =
      fun x => coordinatePartials f l x + t * coordinatePartials g l x := by
  induction l generalizing f g with
  | nil => rfl
  | cons i l ih =>
    change coordinatePartials (coordDeriv i _) l = _
    rw [coordDeriv_affine hf hg]
    exact ih (contDiff_coordDeriv hf i) (contDiff_coordDeriv hg i)

private theorem smooth_metric {F : (Fin n → ℝ) → Fin q → ℝ} (hF : ContDiff ℝ ∞ F)
    (i j : Fin n) : ContDiff ℝ ∞ (smoothMetric F i j) :=
  ContDiff.sum fun a _ => (contDiff_coordDeriv ((contDiff_pi.mp hF) a) i).mul
    (contDiff_coordDeriv ((contDiff_pi.mp hF) a) j)

private theorem smooth_variation {F W : (Fin n → ℝ) → Fin q → ℝ} (hF : ContDiff ℝ ∞ F)
    (hW : ContDiff ℝ ∞ W) (i j : Fin n) : ContDiff ℝ ∞ (metricVariation F W i j) :=
  ContDiff.sum fun a _ => ((contDiff_coordDeriv ((contDiff_pi.mp hF) a) i).mul
    (contDiff_coordDeriv ((contDiff_pi.mp hW) a) j)).add
    ((contDiff_coordDeriv ((contDiff_pi.mp hW) a) i).mul
    (contDiff_coordDeriv ((contDiff_pi.mp hF) a) j))

theorem smoothMetricJet_variedMap {F W : (Fin n → ℝ) → Fin q → ℝ} (hF : ContDiff ℝ ∞ F)
    (hW : ContDiff ℝ ∞ W) (t : ℝ) (x : Fin n → ℝ) (v : MetricVariable n s) :
    smoothMetricJet s (variedMap F W t) x v = smoothMetricJet s F x v +
      t * smoothVariationJet s F W x v + t^2 * smoothMetricJet s W x v := by
  obtain ⟨z, α⟩ := v
  induction z using Sym2.inductionOn with
  | _ i j =>
    simp only [smoothMetricJet, smoothVariationJet, Sym2.lift_mk, smoothCoordinate]
    rw [funext (smoothMetric_variedMap hF hW t i j)]
    rw [partials_affine ((smooth_metric hF i j).add (contDiff_const.mul (smooth_variation hF hW i j)))
        (smooth_metric hW i j),
      partials_affine (smooth_metric hF i j) (smooth_variation hF hW i j)]

/-- The first variation of a universal relation: its linearization annihilates
the actual symmetric metric-variation jet of every smooth variation field. -/
theorem metricRelation_linearization {F W : (Fin n → ℝ) → Fin q → ℝ} (hF : ContDiff ℝ ∞ F)
    (hW : ContDiff ℝ ∞ W) (x : Fin n → ℝ) (P : MvPolynomial (MetricVariable n s) ℝ)
    (hP : aeval (metricJetFamily q s) P = 0) :
    ∑ v, eval (smoothMetricJet s F x) (pderiv v P) * smoothVariationJet s F W x v = 0 := by
  let a := smoothMetricJet s F x
  let b := smoothVariationJet s F W x
  let c := smoothMetricJet s W x
  let f (v : MetricVariable n s) (t : ℝ) := a v + t * b v + t^2 * c v
  have hcurve (t : ℝ) : (fun v => f v t) = smoothMetricJet s (variedMap F W t) x := by
    funext v
    exact (smoothMetricJet_variedMap hF hW t x v).symm
  have hzero : (fun t : ℝ => eval (fun v => f v t) P) = fun _ => 0 := by
    funext t
    rw [hcurve]
    exact eval_smoothMetricJet_relation (contDiff_variedMap hF hW t) x P hP
  have hdiff (v : MetricVariable n s) : HasDerivAt (f v) (b v) 0 := by
    convert (((hasDerivAt_const (0 : ℝ) (a v)).add ((hasDerivAt_id 0).mul_const (b v))).add
      (((hasDerivAt_id (0 : ℝ)).mul (hasDerivAt_id 0)).mul_const (c v))) using 1 <;> simp [f, pow_two]
    rfl
  have hsum := fderiv_eval_family P f 0 1 (fun v => (hdiff v).differentiableAt)
  rw [hzero] at hsum
  simpa only [fderiv_const, zero_apply, fderiv_apply_one_eq_deriv, deriv_const,
    (hdiff _).deriv, f, zero_mul, add_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
    zero_pow] using hsum.symm

/-- A symmetric tensor field described by its independent coordinate entries. -/
abbrev SymmetricField (n : ℕ) := Sym2 (Fin n) → (Fin n → ℝ) → ℝ

/-- The linearization of a metric relation at the indicated metric jet,
acting on an arbitrary symmetric field. -/
def metricLinearization (P : MvPolynomial (MetricVariable n s) ℝ)
    (m : MetricVariable n s → ℝ) (B : SymmetricField n) (x : Fin n → ℝ) : ℝ :=
  ∑ v, eval m (pderiv v P) * smoothCoordinate (B v.1) x v.2.val

def metricVariationField (F W : (Fin n → ℝ) → Fin q → ℝ) : SymmetricField n :=
  Sym2.lift ⟨metricVariation F W, metricVariation_swap F W⟩

theorem metricLinearization_variation {F W : (Fin n → ℝ) → Fin q → ℝ} (hF : ContDiff ℝ ∞ F)
    (hW : ContDiff ℝ ∞ W) (x : Fin n → ℝ) (P : MvPolynomial (MetricVariable n s) ℝ)
    (hP : aeval (metricJetFamily q s) P = 0) :
    metricLinearization P (smoothMetricJet s F x) (metricVariationField F W) x = 0 := by
  rw [← metricRelation_linearization (s := s) hF hW x P hP]
  apply Finset.sum_congr rfl
  rintro ⟨z, α⟩ _
  induction z using Sym2.inductionOn with
  | _ i j => rfl

/-- One ambient component of a map is varied by the scalar field φ. -/
def componentVariation (a : Fin q) (φ : (Fin n → ℝ) → ℝ) (x : Fin n → ℝ) (b : Fin q) : ℝ :=
  if b = a then φ x else 0

/-- Twice the symmetric product of scalar differentials, without a half factor. -/
def symDifferentials (u φ : (Fin n → ℝ) → ℝ) : SymmetricField n :=
  Sym2.lift ⟨fun i j x => coordDeriv i u x * coordDeriv j φ x + coordDeriv i φ x * coordDeriv j u x,
    fun i j => by funext x; ring⟩

theorem metricVariationField_component (F : (Fin n → ℝ) → Fin q → ℝ) (a : Fin q)
    (φ : (Fin n → ℝ) → ℝ) :
    metricVariationField F (componentVariation a φ) = symDifferentials (fun x => F x a) φ := by
  classical
  funext z x
  induction z using Sym2.inductionOn with
  | _ i j =>
    simp only [metricVariationField, symDifferentials, Sym2.lift_mk, metricVariation]
    rw [Finset.sum_eq_single a]
    · simp [componentVariation]
    · intro b _ hba
      simp [componentVariation, hba, coordDeriv]
    · simp

theorem metricLinearization_component {F : (Fin n → ℝ) → Fin q → ℝ} (hF : ContDiff ℝ ∞ F)
    (a : Fin q) {φ : (Fin n → ℝ) → ℝ} (hφ : ContDiff ℝ ∞ φ) (x : Fin n → ℝ)
    (P : MvPolynomial (MetricVariable n s) ℝ) (hP : aeval (metricJetFamily q s) P = 0) :
    metricLinearization P (smoothMetricJet s F x) (symDifferentials (fun z => F z a) φ) x = 0 := by
  rw [← metricVariationField_component]
  apply metricLinearization_variation hF _ x P hP
  apply contDiff_pi.mpr
  intro b
  by_cases hb : b = a
  · simpa [componentVariation, hb] using hφ
  · simp [componentVariation, hb, contDiff_const]

theorem smoothMetricJet_of_eq {F G : (Fin n → ℝ) → Fin q → ℝ}
    (h : ∀ i j, smoothMetric F i j = smoothMetric G i j) (x : Fin n → ℝ) :
    smoothMetricJet s F x = smoothMetricJet s G x := by
  funext ⟨z, α⟩
  induction z using Sym2.inductionOn with
  | _ i j => simp [smoothMetricJet, h]

/-- Both maps are tested by the same linearization whenever their metrics agree. -/
theorem metricLinearization_common_component {F G : (Fin n → ℝ) → Fin q → ℝ}
    (hG : ContDiff ℝ ∞ G) (h : ∀ i j, smoothMetric F i j = smoothMetric G i j)
    (a : Fin q) {φ : (Fin n → ℝ) → ℝ} (hφ : ContDiff ℝ ∞ φ) (x : Fin n → ℝ)
    (P : MvPolynomial (MetricVariable n s) ℝ) (hP : aeval (metricJetFamily q s) P = 0) :
    metricLinearization P (smoothMetricJet s F x) (symDifferentials (fun z => G z a) φ) x = 0 := by
  rw [smoothMetricJet_of_eq h x]
  exact metricLinearization_component hG a hφ x P hP

section OpenDomain

open Filter Set
open scoped Topology

private theorem component_deriv_congr {F G : (Fin n → ℝ) → Fin q → ℝ} {x : Fin n → ℝ}
    (h : ∀ a, (fun z => F z a) =ᶠ[𝓝 x] fun z => G z a) (i : Fin n) (a : Fin q) :
    coordDeriv i (fun z => F z a) =ᶠ[𝓝 x] coordDeriv i (fun z => G z a) :=
  ((h a).fderiv (𝕜 := ℝ)).mono fun _ he =>
    congrArg (fun L : (Fin n → ℝ) →L[ℝ] ℝ => L (Pi.single i 1)) he

private theorem metricVariation_congr {F G W V : (Fin n → ℝ) → Fin q → ℝ} {x : Fin n → ℝ}
    (hF : ∀ a, (fun z => F z a) =ᶠ[𝓝 x] fun z => G z a)
    (hW : ∀ a, (fun z => W z a) =ᶠ[𝓝 x] fun z => V z a) (u : Sym2 (Fin n)) :
    metricVariationField F W u =ᶠ[𝓝 x] metricVariationField G V u := by
  induction u using Sym2.inductionOn with
  | _ i j =>
    filter_upwards [eventually_all.mpr (component_deriv_congr hF i),
      eventually_all.mpr (component_deriv_congr hF j),
      eventually_all.mpr (component_deriv_congr hW i),
      eventually_all.mpr (component_deriv_congr hW j)] with z hfi hfj hwi hwj
    change metricVariation F W i j z = metricVariation G V i j z
    unfold metricVariation
    apply Finset.sum_congr rfl
    intro a _
    rw [hfi a, hfj a, hwi a, hwj a]

theorem smoothMetricJet_eq_eval_on {F : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hF : ContDiffOn ℝ ∞ F U) (v : MetricVariable n s) :
    smoothMetricJet s F x v = eval (Function.uncurry (jetAt (s+1) F x)) (metricJetFamily q s v) := by
  obtain ⟨z, α⟩ := v
  induction z using Sym2.inductionOn with
  | _ i j =>
    simpa [smoothMetricJet, eval_metricJetPoly] using smoothCoordinate_smoothMetric_on hU hx hF i j α

theorem eval_smoothMetricJet_relation_on {F : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hF : ContDiffOn ℝ ∞ F U) (P : MvPolynomial (MetricVariable n s) ℝ)
    (hP : aeval (metricJetFamily q s) P = 0) : eval (smoothMetricJet s F x) P = 0 := by
  rw [show smoothMetricJet s F x = _ from funext (smoothMetricJet_eq_eval_on hU hx hF)]
  exact eval_polynomial_relation _ _ hP _

/-- The relation linearization on an open coordinate domain, where the map
and its variation need only be smooth on that domain. -/
theorem metricLinearization_variation_on {F W : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hF : ContDiffOn ℝ ∞ F U) (hW : ContDiffOn ℝ ∞ W U) (P : MvPolynomial (MetricVariable n s) ℝ)
    (hP : aeval (metricJetFamily q s) P = 0) :
    metricLinearization P (smoothMetricJet s F x) (metricVariationField F W) x = 0 := by
  choose g hg hgf using fun a : Fin q =>
    exists_contDiff_eventuallyEq_of_contDiffOn hU hx ((contDiffOn_pi.mp hF) a)
  choose v hv hvw using fun a : Fin q =>
    exists_contDiff_eventuallyEq_of_contDiffOn hU hx ((contDiffOn_pi.mp hW) a)
  let G (z : Fin n → ℝ) (a : Fin q) := g a z
  let V (z : Fin n → ℝ) (a : Fin q) := v a z
  have hG : ContDiff ℝ ∞ G := contDiff_pi.mpr hg
  have hV : ContDiff ℝ ∞ V := contDiff_pi.mpr hv
  have hj : jetAt (s+1) G x = jetAt (s+1) F x := by
    funext a β
    exact smoothCoordinate_congr (hgf a) β.val
  have hm : smoothMetricJet s G x = smoothMetricJet s F x := by
    funext w
    rw [smoothMetricJet_eq_eval hG, smoothMetricJet_eq_eval_on hU hx hF, hj]
  rw [← metricLinearization_variation hG hV x P hP, hm]
  apply Finset.sum_congr rfl
  intro w _
  congr 1
  exact smoothCoordinate_congr (metricVariation_congr (F := G) (W := V) hgf hvw w.1).symm w.2.val

theorem smoothMetricJet_of_eqOn {F G : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (h : ∀ i j, EqOn (smoothMetric F i j) (smoothMetric G i j) U) :
    smoothMetricJet s F x = smoothMetricJet s G x := by
  funext ⟨z, α⟩
  induction z using Sym2.inductionOn with
  | _ i j => exact smoothCoordinate_congr (Filter.mem_of_superset (hU.mem_nhds hx) fun _ hy => h i j hy) _

theorem metricLinearization_common_component_on {F G : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hG : ContDiffOn ℝ ∞ G U) (h : ∀ i j, EqOn (smoothMetric F i j) (smoothMetric G i j) U)
    (a : Fin q) {φ : (Fin n → ℝ) → ℝ} (hφ : ContDiffOn ℝ ∞ φ U)
    (P : MvPolynomial (MetricVariable n s) ℝ) (hP : aeval (metricJetFamily q s) P = 0) :
    metricLinearization P (smoothMetricJet s F x) (symDifferentials (fun z => G z a) φ) x = 0 := by
  rw [smoothMetricJet_of_eqOn hU hx h, ← metricVariationField_component]
  apply metricLinearization_variation_on hU hx hG _ P hP
  apply contDiffOn_pi.mpr
  intro b
  by_cases hb : b = a
  · simpa [componentVariation, hb] using hφ
  · simp [componentVariation, hb, contDiffOn_const]

end OpenDomain
end GenericRigidity.Jets
