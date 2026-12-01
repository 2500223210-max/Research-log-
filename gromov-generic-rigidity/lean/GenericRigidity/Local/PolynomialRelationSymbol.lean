module

public import GenericRigidity.Local.RelationSymbol
public import GenericRigidity.Local.OrdinaryToWord
public import GenericRigidity.Jets.SmoothMetric
public import GenericRigidity.Jets.TotalDerivative
public import Mathlib.Analysis.InnerProductSpace.PiL2

/-! # The ordinary polynomial metric relation on actual Euclidean charts

The polynomial metric jet in tuple coordinates computes genuine Euclidean Gram
derivatives, including for locally smooth maps. Its formal partial derivatives
therefore give the same symbol as differentiation of the metric variations.
-/

@[expose] public section
noncomputable section

open Set Filter MvPolynomial
open scoped ContDiff Topology BigOperators

namespace GenericRigidity.LocalRigidity

open GenericRigidity.Jets

variable {n q K : ℕ}

/-- Continuous linear coordinate identification between Euclidean norm and tuple norm. -/
def euclideanTuple (n : ℕ) : EuclideanSpace ℝ (Fin n) ≃L[ℝ] (Fin n → ℝ) :=
  PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin n => ℝ)

/-- Ordered coordinate derivative word chosen by the upstream algebraic jet API. -/
def metricVariableWord (z : MetricVariable n K) : List (Fin n) := z.2.val.toMultiset.toList

def metricVariableOrder (z : MetricVariable n K) : ℕ := (metricVariableWord z).length

theorem metricVariableOrder_le (z : MetricVariable n K) : metricVariableOrder z ≤ K := by
  simpa only [metricVariableOrder, metricVariableWord, Multiset.length_toList,
    Finsupp.card_toMultiset, Function.id_def, order] using z.2.property

def metricVariableLeft (z : MetricVariable n K) : EuclideanSpace ℝ (Fin n) :=
  (euclideanTuple n).symm (Pi.single z.1.out.1 1)

def metricVariableRight (z : MetricVariable n K) : EuclideanSpace ℝ (Fin n) :=
  (euclideanTuple n).symm (Pi.single z.1.out.2 1)

def metricVariableDirections (z : MetricVariable n K) : Fin (metricVariableOrder z) → EuclideanSpace ℝ (Fin n) :=
  fun l => (euclideanTuple n).symm (wordDirections (metricVariableWord z) l)

/-- Actual finite metric jet in the same order and indexing as metricJetFamily. -/
def euclideanMetricJet (K : ℕ) (f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin q))
    (x : EuclideanSpace ℝ (Fin n)) : MetricVariable n K → ℝ :=
  selectedMetricJet metricVariableOrder metricVariableLeft metricVariableRight metricVariableDirections f x

private theorem smoothMetric_eq_coordinateGram
    {f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin q)} (hf : ContDiff ℝ ∞ f) (i j : Fin n) :
    smoothMetric (euclideanTuple q ∘ f ∘ (euclideanTuple n).symm) i j =
      coordinateGram f ((euclideanTuple n).symm (Pi.single i 1)) ((euclideanTuple n).symm (Pi.single j 1)) ∘
        (euclideanTuple n).symm := by
  funext x
  let e := (euclideanTuple n).symm
  have hc (a : Fin q) (i : Fin n) : coordDeriv i (fun y => (euclideanTuple q (f (e y))) a) x =
      (fderiv ℝ f (e x) (e (Pi.single i 1))) a := by
    let L : EuclideanSpace ℝ (Fin q) →L[ℝ] ℝ :=
      (ContinuousLinearMap.proj a : (Fin q → ℝ) →L[ℝ] ℝ).comp (euclideanTuple q).toContinuousLinearMap
    have hd := L.hasFDerivAt.comp x (((hf.differentiable (by simp) (e x)).hasFDerivAt).comp x
      e.toContinuousLinearMap.hasFDerivAt)
    exact congrArg (fun A : (Fin n → ℝ) →L[ℝ] ℝ => A (Pi.single i 1)) hd.fderiv
  change ∑ a, coordDeriv i (fun y => (euclideanTuple q (f (e y))) a) x *
    coordDeriv j (fun y => (euclideanTuple q (f (e y))) a) x = inner ℝ _ _
  simp only [hc, PiLp.inner_apply, Real.inner_apply]
  rfl

/-- For a globally smooth Euclidean map, every actual metric jet entry is evaluation
of the published universal quadratic polynomial at the actual raw-coordinate map jet. -/
theorem euclideanMetricJet_eq_eval_metricJetFamily
    {f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin q)} (hf : ContDiff ℝ ∞ f)
    (x : EuclideanSpace ℝ (Fin n)) (z : MetricVariable n K) :
    euclideanMetricJet K f x z = eval (Function.uncurry (jetAt (K+1)
      (euclideanTuple q ∘ f ∘ (euclideanTuple n).symm) (euclideanTuple n x))) (metricJetFamily q K z) := by
  let c := euclideanTuple n
  let F := euclideanTuple q ∘ f ∘ c.symm
  let i := z.1.out.1
  let j := z.1.out.2
  let v := c.symm (Pi.single i 1)
  let w := c.symm (Pi.single j 1)
  let l := metricVariableWord z
  have hF : ContDiff ℝ ∞ F :=
    ((euclideanTuple q).toContinuousLinearMap.contDiff.comp hf).comp c.symm.toContinuousLinearMap.contDiff
  have hcoef := smoothMetric_eq_coordinateGram hf i j
  have hgram : ContDiff ℝ ∞ (coordinateGram f v w) := by
    rw [← contDiffOn_univ]
    exact contDiffOn_coordinateGram isOpen_univ hf.contDiffOn v w
  have hsm : ContDiff ℝ ∞ (smoothMetric F i j) := by
    rw [hcoef]
    exact hgram.comp c.symm.toContinuousLinearMap.contDiff
  have hsrc := c.symm.toContinuousLinearMap.iteratedFDeriv_comp_right hgram (c x)
    (i := l.length) (by simp)
  have hjet := smoothCoordinate_smoothMetric (s := K) hF (c x) i j z.2
  rw [smoothCoordinate, coordinatePartials_eq_iteratedFDeriv hsm] at hjet
  have hpol : metricJetFamily q K z = metricJetPoly q K i j z.2 := by
    change metricJetFamily q K (z.1, z.2) = _
    rw [← Sym2.mk_fst_out_snd_out z.1, metricJetFamily_mk]
  rw [hpol, eval_metricJetPoly, ← hjet, hcoef]
  change _ = iteratedFDeriv ℝ l.length (coordinateGram f v w ∘ c.symm.toContinuousLinearMap)
    (c x) (wordDirections l)
  rw [hsrc]
  change euclideanMetricJet K f x z = iteratedFDeriv ℝ l.length (coordinateGram f v w)
    (c.symm (c x)) (fun u => c.symm (wordDirections l u))
  rw [c.symm_apply_apply]
  rfl

/-- A polynomial relation in the universal metric jet variables vanishes on the actual
selected Gram jet of every locally smooth map, including maps with singular differential. -/
theorem eval_euclideanMetricJet_eq_zero_of_relation
    {P : MvPolynomial (MetricVariable n K) ℝ} (hP : aeval (metricJetFamily q K) P = 0)
    {f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin q)} {U : Set (EuclideanSpace ℝ (Fin n))}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) {x : EuclideanSpace ℝ (Fin n)} (hx : x ∈ U) :
    eval (euclideanMetricJet K f x) P = 0 := by
  obtain ⟨g, hg, hfg⟩ := exists_global_smooth_germ_of_contDiffOn hU hf hx
  have heq : euclideanMetricJet K f x = euclideanMetricJet K g x := by
    funext z
    have he : coordinateGram f (metricVariableLeft z) (metricVariableRight z) =ᶠ[𝓝 x]
        coordinateGram g (metricVariableLeft z) (metricVariableRight z) := by
      filter_upwards [hfg.fderiv (𝕜 := ℝ)] with y hy
      simp only [coordinateGram, hy]
    exact congrArg (fun T : EuclideanSpace ℝ (Fin n) [×(metricVariableOrder z)]→L[ℝ] ℝ =>
      T (metricVariableDirections z)) ((he.iteratedFDeriv ℝ (metricVariableOrder z)).eq_of_nhds)
  let A := Function.uncurry (jetAt (K+1) (euclideanTuple q ∘ g ∘ (euclideanTuple n).symm)
    (euclideanTuple n x))
  have hvals : euclideanMetricJet K g x = fun z => (aeval A : MvPolynomial (JetVariable n q (K+1)) ℝ
      →ₐ[ℝ] ℝ) (metricJetFamily q K z) := funext (euclideanMetricJet_eq_eval_metricJetFamily hg x)
  rw [heq, hvals]
  change aeval (fun z => aeval A (metricJetFamily q K z)) P = 0
  rw [← comp_aeval_apply, hP, map_zero]

/-- The top-order metric symbol is the formal partial derivative contraction of
the ordinary metric-jet relation, evaluated at the genuine Euclidean metric jet. -/
def polynomialMetricSymbol (P : MvPolynomial (MetricVariable n K) ℝ) (m : MetricVariable n K → ℝ)
    (ξ : EuclideanSpace ℝ (Fin n) →L[ℝ] ℝ)
    (S : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n) → ℝ) : ℝ :=
  ∑ z, eval m (pderiv z P) *
    (if metricVariableOrder z = K then (∏ l, ξ (metricVariableDirections z l)) *
      S (metricVariableLeft z) (metricVariableRight z) else 0)

private theorem polynomialMetricSymbol_eq_fderiv (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (ξ : EuclideanSpace ℝ (Fin n) →L[ℝ] ℝ)
    (S : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n) → ℝ) :
    polynomialMetricSymbol P m ξ S = fderiv ℝ (fun z => eval z P) m (fun z =>
      if metricVariableOrder z = K then (∏ l, ξ (metricVariableDirections z l)) *
        S (metricVariableLeft z) (metricVariableRight z) else 0) := by
  let v (z : MetricVariable n K) := if metricVariableOrder z = K then
    (∏ l, ξ (metricVariableDirections z l)) * S (metricVariableLeft z) (metricVariableRight z) else 0
  have h := fderiv_eval_family P (fun i z => z i) m v
    (fun i => (hasFDerivAt_apply i m (𝕜 := ℝ)).differentiableAt)
  change (∑ z, eval m (pderiv z P) * v z) = fderiv ℝ (fun z => eval z P) m v
  simpa only [(hasFDerivAt_apply _ _ (𝕜 := ℝ)).fderiv, ContinuousLinearMap.proj_apply]
    using h.symm

private theorem differentiableAt_polynomial_eval {ι : Type*} [Fintype ι]
    (P : MvPolynomial ι ℝ) (m : ι → ℝ) :
    DifferentiableAt ℝ (fun z => eval z P) m := by
  have h := differentiableAt_eval_family (E := ι → ℝ) P (fun i (z : ι → ℝ) => z i) m
    (fun i => (hasFDerivAt_apply i m (𝕜 := ℝ)).differentiableAt)
  exact h

/-- The formal top-order polynomial metric symbol annihilates the symmetric
product of a covector with any other covector. -/
theorem polynomial_tangent_symbol_eq_zero {P : MvPolynomial (MetricVariable n K) ℝ}
    (hP : aeval (metricJetFamily q K) P = 0)
    {f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin q)} {U : Set (EuclideanSpace ℝ (Fin n))}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (hi : ∀ y ∈ U, Function.Injective (fderiv ℝ f y))
    {x : EuclideanSpace ℝ (Fin n)} (hx : x ∈ U) (ξ η : EuclideanSpace ℝ (Fin n) →L[ℝ] ℝ) :
    polynomialMetricSymbol P (euclideanMetricJet K f x) ξ (fun a b => ξ a * η b + ξ b * η a) = 0 := by
  rw [polynomialMetricSymbol_eq_fderiv]
  apply fderiv_relation_tangent_symbol_eq_zero (f := f) (U := U) (x := x) (P := fun z => eval z P) metricVariableOrder metricVariableLeft metricVariableRight
    metricVariableDirections K metricVariableOrder_le hU hf hi hx _ _ ξ η
  · exact differentiableAt_polynomial_eval P _
  · intro z hz
    exact eval_euclideanMetricJet_eq_zero_of_relation hP hU hz hx

/-- The same formal top-order polynomial metric symbol annihilates all covariant
Hessians of the components of every smooth map with the same actual metric. -/
theorem polynomial_hessian_symbol_eq_zero {P : MvPolynomial (MetricVariable n K) ℝ}
    (hP : aeval (metricJetFamily q K) P = 0)
    {f g : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin q)} {U : Set (EuclideanSpace ℝ (Fin n))}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
    (hi : ∀ y ∈ U, Function.Injective (fderiv ℝ f y))
    (hm : ∀ a b, EqOn (coordinateGram f a b) (coordinateGram g a b) U)
    {x : EuclideanSpace ℝ (Fin n)} (hx : x ∈ U) (ξ : EuclideanSpace ℝ (Fin n) →L[ℝ] ℝ)
    (v : EuclideanSpace ℝ (Fin q)) :
    polynomialMetricSymbol P (euclideanMetricJet K f x) ξ (fun a b =>
      fderiv ℝ (fderiv ℝ (ambientComponent g v)) x a b -
      fderiv ℝ (ambientComponent g v) x (coordinateTangentCorrection f a b x)) = 0 := by
  rw [polynomialMetricSymbol_eq_fderiv]
  apply fderiv_relation_hessian_symbol_eq_zero (f := f) (g := g) (U := U) (x := x) (P := fun z => eval z P) metricVariableOrder metricVariableLeft metricVariableRight
    metricVariableDirections K metricVariableOrder_le hU hf hg hi hm hx _ _ _ ξ v
  · exact differentiableAt_polynomial_eval P _
  all_goals
    intro z hz
    exact eval_euclideanMetricJet_eq_zero_of_relation hP hU hz hx

end GenericRigidity.LocalRigidity
