module

public import GenericRigidity.Jets.MetricVariation
public import Mathlib.LinearAlgebra.Matrix.Rank

@[expose] public section
noncomputable section
namespace GenericRigidity.Jets

open MvPolynomial
open scoped ContDiff Topology

variable {n K : ℕ}

/-- The monomial in a covector appearing in an order-K principal symbol. -/
def covectorPower (ξ : Fin n → ℝ) (α : MultiIndex n) : ℝ := ∏ i, ξ i ^ α i

private theorem coordinatePartials_translate (f : (Fin n → ℝ) → ℝ) (a : Fin n → ℝ)
    (l : List (Fin n)) :
    coordinatePartials (fun z => f (z-a)) l = fun z => coordinatePartials f l (z-a) := by
  induction l generalizing f with
  | nil => rfl
  | cons i l ih =>
    have he : coordDeriv i (fun z => f (z-a)) = fun z => coordDeriv i f (z-a) := by
      funext z
      simp [coordDeriv, fderiv_comp_sub]
    change coordinatePartials (coordDeriv i _) l = _
    rw [he]
    exact ih (coordDeriv i f)

/-- Ordinary prescribed Taylor coordinates: only the order-K block is nonzero. -/
def symbolMultiplierData (K : ℕ) (ξ : Fin n → ℝ) : OrdinaryJet n 1 K :=
  fun _ α => if order α.val = K then covectorPower ξ α.val else 0

/-- A scalar smooth polynomial attaining the prescribed directional jet at x. -/
def symbolMultiplier (K : ℕ) (ξ x : Fin n → ℝ) (z : Fin n → ℝ) : ℝ :=
  eval (z-x) (taylorPolynomial (symbolMultiplierData K ξ) 0)

theorem contDiff_symbolMultiplier (K : ℕ) (ξ x : Fin n → ℝ) :
    ContDiff ℝ ∞ (symbolMultiplier K ξ x) :=
  (contDiff_eval _).comp (contDiff_id.sub contDiff_const)

theorem smoothCoordinate_symbolMultiplier (ξ x : Fin n → ℝ) (α : JetIndex n K) :
    smoothCoordinate (symbolMultiplier K ξ x) x α.val =
      if order α.val = K then covectorPower ξ α.val else 0 := by
  let u := symbolMultiplierData K ξ
  have he := congrFun (congrFun (jetAt_taylorPolynomial u) 0) α
  change smoothCoordinate (fun y => eval y (taylorPolynomial u 0)) 0 α.val = u 0 α at he
  have ht := congrFun (coordinatePartials_translate (fun y => eval y (taylorPolynomial u 0))
    x α.val.toMultiset.toList) x
  rw [sub_self] at ht
  exact ht.trans he

@[simp] theorem smoothCoordinate_zeroIndex (f : (Fin n → ℝ) → ℝ) (x : Fin n → ℝ) :
    smoothCoordinate f x 0 = f x := by simp [smoothCoordinate, coordinatePartials]

/-- Product with a scalar multiplier whose prescribed lower derivatives vanish. -/
theorem smoothCoordinate_topJet_mul {f g : (Fin n → ℝ) → ℝ}
    (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (x : Fin n → ℝ)
    (w : MultiIndex n → ℝ) (H : ∀ β : JetIndex n K,
      smoothCoordinate g x β.val = if order β.val = K then w β.val else 0)
    (α : JetIndex n K) :
    smoothCoordinate (fun z => g z * f z) x α.val =
      (if order α.val = K then w α.val else 0) * f x := by
  classical
  rw [smoothCoordinate_mul hg hf]
  rw [Finset.sum_eq_single (α.val, 0)]
  · simp [splitWeight, H α]
  · rintro ⟨β, γ⟩ hmem hne
    have he : β + γ = α.val := Finset.mem_antidiagonal.mp hmem
    have hγ : γ ≠ 0 := by
      rintro rfl
      exact hne (by simpa using he)
    have hpos := (Finsupp.degree_eq_zero_iff γ).not.mpr hγ
    have ho : Finsupp.degree β + Finsupp.degree γ = order α.val := by
      rw [← map_add, he]
      rfl
    have hα := α.property
    have hβ : order β < K := by change Finsupp.degree β < K; omega
    rw [H (⟨β, hβ.le⟩ : JetIndex n K)]
    simp [hβ.ne]
  · simp

theorem smoothCoordinate_multiplier_mul {f : (Fin n → ℝ) → ℝ} (hf : ContDiff ℝ ∞ f)
    (ξ x : Fin n → ℝ) (α : JetIndex n K) :
    smoothCoordinate (fun z => symbolMultiplier K ξ x z * f z) x α.val =
      (if order α.val = K then covectorPower ξ α.val else 0) * f x :=
  smoothCoordinate_topJet_mul hf (contDiff_symbolMultiplier K ξ x) x _ (smoothCoordinate_symbolMultiplier ξ x) α

/-- Principal symbol acting on one symmetric tensor at the center. -/
def metricPrincipalSymbol (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (ξ : Fin n → ℝ) (b : Sym2 (Fin n) → ℝ) : ℝ :=
  ∑ v : MetricVariable n K, if order v.2.val = K then
    eval m (pderiv v P) * (covectorPower ξ v.2.val * b v.1) else 0

/-- Extract the principal symbol of the actual metric-jet linearization on an
open coordinate domain using the explicitly realized centered test multiplier. -/
theorem metricLinearization_multiplier_on {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    {x : Fin n → ℝ} (hx : x ∈ U) (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (ξ : Fin n → ℝ) (B : SymmetricField n)
    (hB : ∀ z, ContDiffOn ℝ ∞ (B z) U) :
    metricLinearization P m (fun z y => symbolMultiplier K ξ x y * B z y) x =
      metricPrincipalSymbol P m ξ (fun z => B z x) := by
  classical
  apply Finset.sum_congr rfl
  intro v _
  obtain ⟨g,hg,he⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hx (hB v.1)
  have hm : (fun y => symbolMultiplier K ξ x y * g y) =ᶠ[𝓝 x]
      fun y => symbolMultiplier K ξ x y * B v.1 y := he.mono fun y hy => congrArg (_ * ·) hy
  rw [← smoothCoordinate_congr hm v.2.val,
    smoothCoordinate_multiplier_mul hg, he.eq_of_nhds]
  split <;> simp

private theorem covectorPower_add_single (ξ : Fin n → ℝ) (α : MultiIndex n) (i : Fin n) :
    covectorPower ξ (α + Finsupp.single i 1) = covectorPower ξ α * ξ i := by
  classical
  simp only [covectorPower, Finsupp.add_apply, pow_add, Finset.prod_mul_distrib]
  congr 1
  rw [Finset.prod_eq_single i]
  · simp
  · intro b _ hb
    simp [Finsupp.single_eq_of_ne hb]
  · simp

/-- The next-order normalized multiplier differentiates to a multiplier with
top derivatives ξᵢξᵅ. -/
theorem smoothCoordinate_deriv_symbolMultiplier (ξ x : Fin n → ℝ) (i : Fin n)
    (α : JetIndex n K) :
    smoothCoordinate (coordDeriv i (symbolMultiplier (K+1) ξ x)) x α.val =
      if order α.val = K then covectorPower ξ α.val * ξ i else 0 := by
  let l := i :: α.val.toMultiset.toList
  have he : (l : Multiset (Fin n)).toFinsupp = α.val + Finsupp.single i 1 := by
    dsimp only [l]
    change (i ::ₘ (α.val.toMultiset.toList : Multiset (Fin n))).toFinsupp = _
    rw [← Multiset.singleton_add, map_add, Multiset.toFinsupp_singleton, Multiset.coe_toList,
      add_comm]
    simp
  have horder : order ((l : Multiset (Fin n)).toFinsupp) = order α.val + 1 := by
    rw [he]
    change Finsupp.degree (_ + _) = Finsupp.degree _ + 1
    rw [map_add, Finsupp.degree_single]
  have hbound : order ((l : Multiset (Fin n)).toFinsupp) ≤ K+1 :=
    horder ▸ Nat.add_le_add_right α.property 1
  change coordinatePartials (symbolMultiplier (K+1) ξ x) l x = _
  have ht := congrFun (coordinatePartials_translate
    (fun y => eval y (taylorPolynomial (symbolMultiplierData (K+1) ξ) 0)) x l) x
  rw [sub_self] at ht
  refine ht.trans ?_
  rw [coordinatePartials_taylorPolynomial_at_zero _ _ _ hbound]
  rw [he] at horder
  simp only [symbolMultiplierData, he, horder, Nat.add_right_cancel_iff, covectorPower_add_single]

private theorem coordinatePartials_add_fields {f g : (Fin n → ℝ) → ℝ}
    (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (l : List (Fin n)) :
    coordinatePartials (fun z => f z + g z) l =
      fun z => coordinatePartials f l z + coordinatePartials g l z := by
  induction l generalizing f g with
  | nil => rfl
  | cons i l ih =>
    have he : coordDeriv i (fun z => f z + g z) = fun z => coordDeriv i f z + coordDeriv i g z := by
      funext z
      simp [coordDeriv, fderiv_fun_add (hf.differentiable (by simp) z)
        (hg.differentiable (by simp) z)]
    change coordinatePartials (coordDeriv i _) l = _
    rw [he]
    exact ih (contDiff_coordDeriv hf i) (contDiff_coordDeriv hg i)

/-- Twice the symmetric product ξ⊙η on independent entries. -/
def symCovectors (ξ η : Fin n → ℝ) : Sym2 (Fin n) → ℝ :=
  Sym2.lift ⟨fun i j => ξ i * η j + η i * ξ j, fun i j => by ring⟩

private theorem coefficient_symDifferentials_multiplier {u : (Fin n → ℝ) → ℝ}
    (hu : ContDiff ℝ ∞ u) (ξ x : Fin n → ℝ) (v : MetricVariable n K) :
    smoothCoordinate (symDifferentials u (symbolMultiplier (K+1) ξ x) v.1) x v.2.val =
      (if order v.2.val = K then covectorPower ξ v.2.val else 0) *
        symCovectors ξ (fun i => coordDeriv i u x) v.1 := by
  obtain ⟨b, α⟩ := v
  induction b using Sym2.inductionOn with
  | _ i j =>
    let φ := symbolMultiplier (K+1) ξ x
    have hφ := contDiff_symbolMultiplier (K+1) ξ x
    have H (a b : Fin n) := smoothCoordinate_topJet_mul (contDiff_coordDeriv hu a)
      (contDiff_coordDeriv hφ b) x (fun β => covectorPower ξ β * ξ b) (smoothCoordinate_deriv_symbolMultiplier (K := K) ξ x b) α
    change smoothCoordinate
      (fun y => coordDeriv i u y * coordDeriv j φ y + coordDeriv i φ y * coordDeriv j u y) x α.val = _
    rw [show (fun y => coordDeriv i u y * coordDeriv j φ y + coordDeriv i φ y * coordDeriv j u y) =
      (fun y => coordDeriv j φ y * coordDeriv i u y + coordDeriv i φ y * coordDeriv j u y) by
        funext y; rw [mul_comm (coordDeriv i u y)]]
    unfold smoothCoordinate
    rw [coordinatePartials_add_fields ((contDiff_coordDeriv hφ j).mul (contDiff_coordDeriv hu i))
      ((contDiff_coordDeriv hφ i).mul (contDiff_coordDeriv hu j))]
    change smoothCoordinate _ x α.val + smoothCoordinate _ x α.val = _
    rw [H i j, H j i]
    simp only [symCovectors, Sym2.lift_mk]
    split <;> ring

/-- The single-component variation already forces annihilation of ξ⊙dFᵃ. -/
theorem metricPrincipalSymbol_component {q : ℕ} {F : (Fin n → ℝ) → Fin q → ℝ}
    (hF : ContDiff ℝ ∞ F) (x ξ : Fin n → ℝ) (a : Fin q)
    (P : MvPolynomial (MetricVariable n K) ℝ) (hP : aeval (metricJetFamily q K) P = 0) :
    metricPrincipalSymbol P (smoothMetricJet K F x) ξ (symCovectors ξ (fun i => coordDeriv i (fun z => F z a) x)) = 0 := by
  rw [← metricLinearization_component hF a (contDiff_symbolMultiplier (K+1) ξ x) x P hP]
  apply Finset.sum_congr rfl
  intro v _
  rw [coefficient_symDifferentials_multiplier ((contDiff_pi.mp hF) a)]
  split <;> simp_all

theorem metricPrincipalSymbol_component_on {q : ℕ} {F : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hF : ContDiffOn ℝ ∞ F U) (ξ : Fin n → ℝ) (a : Fin q)
    (P : MvPolynomial (MetricVariable n K) ℝ) (hP : aeval (metricJetFamily q K) P = 0) :
    metricPrincipalSymbol P (smoothMetricJet K F x) ξ (symCovectors ξ (fun i => coordDeriv i (fun z => F z a) x)) = 0 := by
  choose g hg he using fun b : Fin q =>
    exists_contDiff_eventuallyEq_of_contDiffOn hU hx ((contDiffOn_pi.mp hF) b)
  let G (y : Fin n → ℝ) (b : Fin q) := g b y
  have hG : ContDiff ℝ ∞ G := contDiff_pi.mpr hg
  have hj : jetAt (K+1) G x = jetAt (K+1) F x := by
    funext b α
    exact smoothCoordinate_congr (he b) α.val
  have hm : smoothMetricJet K G x = smoothMetricJet K F x := by
    funext v
    rw [smoothMetricJet_eq_eval hG, smoothMetricJet_eq_eval_on hU hx hF, hj]
  have hd : (fun i => coordDeriv i (fun z => G z a) x) =
      fun i => coordDeriv i (fun z => F z a) x := by
    funext i
    exact congrArg (fun L : (Fin n → ℝ) →L[ℝ] ℝ => L (Pi.single i 1)) (he a).fderiv_eq
  rw [← hm, ← hd]
  exact metricPrincipalSymbol_component hG x ξ a P hP

/-- The principal symbol tested on the symmetric product with a fixed covector
defines a linear functional on the second covector. -/
def tangentSymbolFunctional (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (ξ : Fin n → ℝ) : (Fin n → ℝ) →ₗ[ℝ] ℝ where
  toFun η := metricPrincipalSymbol P m ξ (symCovectors ξ η)
  map_add' η θ := by
    unfold metricPrincipalSymbol
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    rintro ⟨b, α⟩ _
    induction b using Sym2.inductionOn with
    | _ i j =>
      by_cases h : order α.val = K <;> simp [h, symCovectors]; ring
  map_smul' c η := by
    unfold metricPrincipalSymbol
    simp only [RingHom.id_apply, smul_eq_mul, Finset.mul_sum]
    apply Finset.sum_congr rfl
    rintro ⟨b, α⟩ _
    induction b using Sym2.inductionOn with
    | _ i j =>
      by_cases h : order α.val = K <;> simp [h, symCovectors]; ring

/-- At an immersion point the component covectors span the cotangent space.
The first principal-symbol identity follows from the component variations. -/
theorem metricPrincipalSymbol_tangent_on {q : ℕ} {F : (Fin n → ℝ) → Fin q → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hF : ContDiffOn ℝ ∞ F U) (hinj : Function.Injective (fderiv ℝ F x))
    (ξ η : Fin n → ℝ) (P : MvPolynomial (MetricVariable n K) ℝ)
    (hP : aeval (metricJetFamily q K) P = 0) :
    metricPrincipalSymbol P (smoothMetricJet K F x) ξ (symCovectors ξ η) = 0 := by
  classical
  let A := LinearMap.toMatrix' (fderiv ℝ F x).toLinearMap
  have hinjA : A.mulVec.Injective := by
    intro a b he
    apply hinj
    simpa [A, LinearMap.toMatrix'_mulVec] using he
  obtain ⟨c, hc⟩ := (Matrix.mulVec_injective_iff.mp hinjA).vecMul_surjective η
  let T := tangentSymbolFunctional P (smoothMetricJet K F x) ξ
  have hF' : DifferentiableAt ℝ F x := ((hF x hx).contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp)
  have hrow (a : Fin q) : A.row a = fun i => coordDeriv i (fun z => F z a) x := by
    funext i
    simp [A, LinearMap.toMatrix'_apply, coordDeriv, fderiv_apply hF', Matrix.row]
  have hcomb : η = ∑ a, c a • A.row a := by
    rw [← hc]
    funext i
    simp [Matrix.vecMul, dotProduct, Finset.sum_apply, Matrix.row]
  change T η = 0
  rw [hcomb, map_sum]
  apply Finset.sum_eq_zero
  intro a _
  rw [map_smul, hrow]
  change c a * metricPrincipalSymbol P (smoothMetricJet K F x) ξ _ = 0
  rw [metricPrincipalSymbol_component_on hU hx hF ξ a P hP, mul_zero]

end GenericRigidity.Jets
