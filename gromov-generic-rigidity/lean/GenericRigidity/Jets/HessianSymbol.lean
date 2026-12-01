module

public import GenericRigidity.Jets.MetricSymbol

@[expose] public section
noncomputable section
namespace GenericRigidity.Jets

open MvPolynomial Set Filter
open scoped ContDiff Topology

variable {n q K : ℕ}

/-- Pair the first derivatives of F with a field along F. -/
def gradientPair (F A : (Fin n → ℝ) → Fin q → ℝ) (i : Fin n) (x : Fin n → ℝ) : ℝ :=
  ∑ a, coordDeriv i (fun z => F z a) x * A x a

/-- Pair a second derivative of F with the undifferentiated field A. -/
def secondPair (F A : (Fin n → ℝ) → Fin q → ℝ) (i j : Fin n) (x : Fin n → ℝ) : ℝ :=
  ∑ a, coordDeriv j (coordDeriv i (fun z => F z a)) x * A x a

private def mixedPair (F A : (Fin n → ℝ) → Fin q → ℝ) (i j : Fin n) (x : Fin n → ℝ) : ℝ :=
  ∑ a, coordDeriv i (fun z => F z a) x * coordDeriv j (fun z => A z a) x

/-- Symmetrized Hessian after subtracting a field matching the gradient. -/
def hessianResidual (F A : (Fin n → ℝ) → Fin q → ℝ) (u : (Fin n → ℝ) → ℝ) :
    SymmetricField n :=
  Sym2.lift ⟨fun i j x => (coordDeriv j (coordDeriv i u) x - secondPair F A i j x +
    (coordDeriv i (coordDeriv j u) x - secondPair F A j i x)) / 2,
    fun i j => by funext x; dsimp only; rw [add_comm]⟩

theorem contDiffOn_coordDeriv {f : (Fin n → ℝ) → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (i : Fin n) : ContDiffOn ℝ ∞ (coordDeriv i f) U :=
  (hf.fderiv_of_isOpen (m := ∞) hU (by simp)).clm_apply contDiffOn_const

private theorem cdAt {f : (Fin n → ℝ) → ℝ} {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) {x : Fin n → ℝ} (hx : x ∈ U) : DifferentiableAt ℝ f x :=
  ((hf x hx).contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp)

private theorem contDiffOn_secondPair {F A : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    (hF : ContDiffOn ℝ ∞ F U) (hA : ContDiffOn ℝ ∞ A U) (i j : Fin n) :
    ContDiffOn ℝ ∞ (secondPair F A i j) U :=
  ContDiffOn.sum fun b _ => (contDiffOn_coordDeriv hU
    (contDiffOn_coordDeriv hU ((contDiffOn_pi.mp hF) b) i) j).mul ((contDiffOn_pi.mp hA) b)

theorem contDiffOn_hessianResidual {F A : (Fin n → ℝ) → Fin q → ℝ} {u : (Fin n → ℝ) → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) (hF : ContDiffOn ℝ ∞ F U)
    (hA : ContDiffOn ℝ ∞ A U) (hu : ContDiffOn ℝ ∞ u U) (b : Sym2 (Fin n)) :
    ContDiffOn ℝ ∞ (hessianResidual F A u b) U := by
  induction b using Sym2.inductionOn with
  | _ i j =>
    exact (((contDiffOn_coordDeriv hU (contDiffOn_coordDeriv hU hu i) j).sub
      (contDiffOn_secondPair hU hF hA i j)).add
      ((contDiffOn_coordDeriv hU (contDiffOn_coordDeriv hU hu j) i).sub
        (contDiffOn_secondPair hU hF hA j i))).div_const _

private theorem deriv_gradientPair {F A : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) (hF : ContDiffOn ℝ ∞ F U)
    (hA : ContDiffOn ℝ ∞ A U) {x : Fin n → ℝ} (hx : x ∈ U) (i j : Fin n) :
    coordDeriv j (gradientPair F A i) x = secondPair F A i j x + mixedPair F A i j x := by
  have hf b := cdAt hU (contDiffOn_coordDeriv hU ((contDiffOn_pi.mp hF) b) i) hx
  have ha b := cdAt hU ((contDiffOn_pi.mp hA) b) hx
  unfold gradientPair secondPair mixedPair
  rw [← Finset.sum_add_distrib]
  unfold coordDeriv
  rw [fderiv_fun_sum (fun b _ => (hf b).fun_mul (ha b))]
  simp only [sum_apply]
  apply Finset.sum_congr rfl
  intro b _
  rw [fderiv_fun_mul (hf b) (ha b)]
  simp [mul_comm, add_comm]

/-- Differentiation of the gradient matching identity on the chart domain. -/
private theorem mixedPair_matched {F A : (Fin n → ℝ) → Fin q → ℝ} {u : (Fin n → ℝ) → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) (hF : ContDiffOn ℝ ∞ F U)
    (hA : ContDiffOn ℝ ∞ A U) (hmatch : ∀ i, EqOn (gradientPair F A i) (coordDeriv i u) U)
    {x : Fin n → ℝ} (hx : x ∈ U) (i j : Fin n) :
    mixedPair F A i j x = coordDeriv j (coordDeriv i u) x - secondPair F A i j x := by
  have he : gradientPair F A i =ᶠ[𝓝 x] coordDeriv i u :=
    Filter.mem_of_superset (hU.mem_nhds hx) fun _ hy => hmatch i hy
  have hh := congrArg (fun L : (Fin n → ℝ) →L[ℝ] ℝ => L (Pi.single j 1)) he.fderiv_eq
  change coordDeriv j (gradientPair F A i) x = coordDeriv j (coordDeriv i u) x at hh
  rw [deriv_gradientPair hU hF hA hx i j] at hh
  linarith

/-- A field along F multiplied by a scalar cutoff or test function. -/
def scaleField (φ : (Fin n → ℝ) → ℝ) (A : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) (a : Fin q) :=
  φ x * A x a

private theorem metricVariation_scaled {F A : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) (hA : ContDiffOn ℝ ∞ A U)
    {φ : (Fin n → ℝ) → ℝ} (hφ : ContDiffOn ℝ ∞ φ U) {x : Fin n → ℝ} (hx : x ∈ U)
    (i j : Fin n) :
    metricVariation F (scaleField φ A) i j x =
      gradientPair F A i x * coordDeriv j φ x + coordDeriv i φ x * gradientPair F A j x +
      φ x * (mixedPair F A i j x + mixedPair F A j i x) := by
  have hscale (b : Fin q) (k : Fin n) :
      coordDeriv k (fun z => scaleField φ A z b) x =
      φ x * coordDeriv k (fun z => A z b) x + A x b * coordDeriv k φ x := by
    unfold scaleField coordDeriv
    rw [fderiv_fun_mul (cdAt hU hφ hx) (cdAt hU ((contDiffOn_pi.mp hA) b) hx)]
    simp
  simp only [metricVariation, gradientPair, mixedPair, hscale, Finset.sum_mul, mul_add, Finset.mul_sum,
    ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro b _
  ring

/-- The tangent and component variations differ by twice the multiplier times
the symmetric residual Hessian, whenever a matches the scalar gradient. -/
theorem metricVariation_matched_on {F A : (Fin n → ℝ) → Fin q → ℝ} {u φ : (Fin n → ℝ) → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) (hF : ContDiffOn ℝ ∞ F U)
    (hA : ContDiffOn ℝ ∞ A U) (hφ : ContDiffOn ℝ ∞ φ U)
    (hmatch : ∀ i, EqOn (gradientPair F A i) (coordDeriv i u) U) (b : Sym2 (Fin n)) :
    EqOn (metricVariationField F (scaleField φ A) b)
      (fun z => symDifferentials u φ b z + 2 * φ z * hessianResidual F A u b z) U := by
  induction b using Sym2.inductionOn with
  | _ i j =>
    intro z hz
    simp only [metricVariationField, symDifferentials, hessianResidual, Sym2.lift_mk]
    rw [metricVariation_scaled hU hA hφ hz, hmatch i hz, hmatch j hz,
      mixedPair_matched hU hF hA hmatch hz i j, mixedPair_matched hU hF hA hmatch hz j i]
    ring

private theorem smoothCoordinate_add_global {f g : (Fin n → ℝ) → ℝ} (hf : ContDiff ℝ ∞ f)
    (hg : ContDiff ℝ ∞ g) (x : Fin n → ℝ) (α : MultiIndex n) :
    smoothCoordinate (fun z => f z + g z) x α = smoothCoordinate f x α + smoothCoordinate g x α := by
  let l := α.toMultiset.toList
  change coordinatePartials (f+g) l x = coordinatePartials f l x + coordinatePartials g l x
  rw [coordinatePartials_eq_iteratedFDeriv (f := f + g) (hf.add hg),
    coordinatePartials_eq_iteratedFDeriv hf, coordinatePartials_eq_iteratedFDeriv hg,
    iteratedFDeriv_add_apply (hf.contDiffAt.of_le (by simp)) (hg.contDiffAt.of_le (by simp))]
  rfl

theorem smoothCoordinate_add_on {f g : (Fin n → ℝ) → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U) (α : MultiIndex n) :
    smoothCoordinate (fun z => f z + g z) x α = smoothCoordinate f x α + smoothCoordinate g x α := by
  obtain ⟨F, hF, hFf⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hx hf
  obtain ⟨G, hG, hGg⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hx hg
  have he : (fun z => F z + G z) =ᶠ[𝓝 x] fun z => f z + g z := hFf.add hGg
  rw [← smoothCoordinate_congr he, smoothCoordinate_add_global hF hG, smoothCoordinate_congr hFf,
    smoothCoordinate_congr hGg]

theorem metricLinearization_congr_on {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    {x : Fin n → ℝ} (hx : x ∈ U) (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) {B C : SymmetricField n} (h : ∀ b, EqOn (B b) (C b) U) :
    metricLinearization P m B x = metricLinearization P m C x := by
  apply Finset.sum_congr rfl
  intro v _
  congr 1
  exact smoothCoordinate_congr (Filter.mem_of_superset (hU.mem_nhds hx) fun y hy => h v.1 hy) _

theorem metricLinearization_add_on {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    {x : Fin n → ℝ} (hx : x ∈ U) (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) {B C : SymmetricField n}
    (hB : ∀ b, ContDiffOn ℝ ∞ (B b) U) (hC : ∀ b, ContDiffOn ℝ ∞ (C b) U) :
    metricLinearization P m (fun b y => B b y + C b y) x =
      metricLinearization P m B x + metricLinearization P m C x := by
  unfold metricLinearization
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro v _
  rw [smoothCoordinate_add_on hU hx (hB v.1) (hC v.1), mul_add]

private theorem contDiffOn_symDifferentials {u φ : (Fin n → ℝ) → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) (hu : ContDiffOn ℝ ∞ u U) (hφ : ContDiffOn ℝ ∞ φ U) (b : Sym2 (Fin n)) :
    ContDiffOn ℝ ∞ (symDifferentials u φ b) U := by
  induction b using Sym2.inductionOn with
  | _ i j =>
    exact ((contDiffOn_coordDeriv hU hu i).mul (contDiffOn_coordDeriv hU hφ j)).add
      ((contDiffOn_coordDeriv hU hφ i).mul (contDiffOn_coordDeriv hU hu j))

/-- The common symbol annihilates the Hessian residual whenever smooth first
derivative matching is provided on the chart domain. -/
theorem metricPrincipalSymbol_hessianMatched_on {F G A : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hF : ContDiffOn ℝ ∞ F U) (hG : ContDiffOn ℝ ∞ G U) (hA : ContDiffOn ℝ ∞ A U)
    (hm : ∀ i j, EqOn (smoothMetric F i j) (smoothMetric G i j) U)
    (a : Fin q) (hmatch : ∀ i, EqOn (gradientPair F A i) (coordDeriv i (fun y => G y a)) U)
    (ξ : Fin n → ℝ) (P : MvPolynomial (MetricVariable n K) ℝ)
    (hP : aeval (metricJetFamily q K) P = 0) :
    metricPrincipalSymbol P (smoothMetricJet K F x) ξ
      (fun b => hessianResidual F A (fun y => G y a) b x) = 0 := by
  let u := fun y => G y a
  let m := smoothMetricJet K F x
  let H := hessianResidual F A u
  let ψ := symbolMultiplier K ξ x
  let φ (y : Fin n → ℝ) := ψ y / 2
  have hu : ContDiffOn ℝ ∞ u U := (contDiffOn_pi.mp hG) a
  have hψ : ContDiffOn ℝ ∞ ψ U := (contDiff_symbolMultiplier K ξ x).contDiffOn
  have hφ : ContDiffOn ℝ ∞ φ U := hψ.div_const _
  have hH (b) : ContDiffOn ℝ ∞ (H b) U := contDiffOn_hessianResidual hU hF hA hu b
  have hv : ContDiffOn ℝ ∞ (scaleField φ A) U :=
    contDiffOn_pi.mpr fun b => hφ.mul ((contDiffOn_pi.mp hA) b)
  have hcomp := metricLinearization_common_component_on hU hx hG hm a hφ P hP
  have hvar := metricLinearization_variation_on hU hx hF hv P hP
  have hdecomp (b) : EqOn (metricVariationField F (scaleField φ A) b)
      (fun z => symDifferentials u φ b z + ψ z * H b z) U := by
    intro y hy
    rw [metricVariation_matched_on hU hF hA hφ hmatch b hy]
    change _ + 2 * (ψ y / 2) * H b y = _ + ψ y * H b y
    ring
  rw [metricLinearization_congr_on hU hx P _ hdecomp,
    metricLinearization_add_on hU hx P _ (contDiffOn_symDifferentials hU hu hφ) (fun b => hψ.mul (hH b)),
    hcomp, zero_add] at hvar
  exact (metricLinearization_multiplier_on hU hx P m ξ H hH).symm.trans hvar

end GenericRigidity.Jets
