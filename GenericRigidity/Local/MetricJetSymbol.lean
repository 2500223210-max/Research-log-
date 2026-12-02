module

public import GenericRigidity.Local.MetricSymbol

/-! Transport the polynomial symbol calculation to arbitrary ordinary jets. -/

@[expose] public section

namespace GenericRigidity.Local.MetricSymbol

open GenericRigidity.Jets MvPolynomial

noncomputable section

variable {n q K : ℕ}

/-- The output metric jet in independent symmetric coordinates. -/
def metricJetEntries (u : OrdinaryJet n q (K+1)) : MetricJetEntries n K :=
  fun z => eval (Function.uncurry u) (metricJetFamily q K z)

theorem tensorJet_polynomialMetricEntries_taylor (u : OrdinaryJet n q (K+1)) :
    tensorJet (polynomialMetricEntries (taylorPolynomial u)) = metricJetEntries u := by
  funext z
  obtain ⟨p, α⟩ := z
  refine Sym2.inductionOn p (fun i j => ?_)
  simp [tensorJet, polynomialMetricEntries, metricJetEntries, eval_metricJetPoly,
    metricJet_taylorPolynomial]

/-- Read the single first derivative from an ordinary jet. -/
def firstEntry (u : OrdinaryJet n q (K+1)) (a : Fin q) (i : Fin n) : ℝ :=
  u a ⟨Finsupp.single i 1, by
    change Finsupp.degree (Finsupp.single i 1) ≤ K+1
    rw [Finsupp.degree_single]
    omega⟩

/-- Read the mixed or diagonal second derivative from a jet of order at least two. -/
def secondEntry (u : OrdinaryJet n q (K+1)) (hK : 1 ≤ K) (a : Fin q) (i j : Fin n) : ℝ :=
  u a ⟨Finsupp.single i 1 + Finsupp.single j 1, by
    change Finsupp.degree (Finsupp.single i 1 + Finsupp.single j 1) ≤ K+1
    rw [map_add, Finsupp.degree_single, Finsupp.degree_single]
    omega⟩

theorem polynomialCoordinate_pderiv_taylor_zero (u : OrdinaryJet n q (K+1))
    (a : Fin q) (i : Fin n) :
    polynomialCoordinate (pderiv i (taylorPolynomial u a)) 0 = firstEntry u a i := by
  rw [polynomialCoordinate_pderiv, zero_add]
  exact polynomialCoordinate_taylorPolynomial u a ⟨_, _⟩

theorem polynomialCoordinate_pderiv_pderiv_taylor_zero (u : OrdinaryJet n q (K+1))
    (hK : 1 ≤ K) (a : Fin q) (i j : Fin n) :
    polynomialCoordinate (pderiv i (pderiv j (taylorPolynomial u a))) 0 =
      secondEntry u hK a i j := by
  rw [polynomialCoordinate_pderiv, polynomialCoordinate_pderiv, zero_add]
  exact polynomialCoordinate_taylorPolynomial u a ⟨_, _⟩

theorem secondEntry_symm (u : OrdinaryJet n q (K+1)) (hK : 1 ≤ K)
    (a : Fin q) (i j : Fin n) : secondEntry u hK a i j = secondEntry u hK a j i := by
  unfold secondEntry
  congr 1
  exact Subtype.ext (add_comm _ _)

/-- The immersion pairing read from ordinary first derivatives. -/
def tangentCovectorOfJet (u : OrdinaryJet n q (K+1)) (A : Fin q → ℝ) : Fin n → ℝ :=
  fun i => ∑ a, A a * firstEntry u a i

/-- The ambient tangent vector with the given source frame coefficients. -/
def tangentFrameOfJet (u : OrdinaryJet n q (K+1)) (weights : Fin n → ℝ) : Fin q → ℝ :=
  fun a => ∑ i, weights i * firstEntry u a i

theorem tangentCovector_taylor (u : OrdinaryJet n q (K+1)) :
    tangentCovector (taylorPolynomial u) = tangentCovectorOfJet u := by
  funext A i
  simp only [tangentCovector, tangentCovectorOfJet, polynomialCoordinate_pderiv_taylor_zero]

theorem tangentFrame_taylor (u : OrdinaryJet n q (K+1)) :
    tangentFrame (taylorPolynomial u) = tangentFrameOfJet u := by
  funext weights a
  simp only [tangentFrame, tangentFrameOfJet, polynomialCoordinate_pderiv_taylor_zero]

/-- Ordinary scalar second derivatives corrected by pairing with the second
derivatives of the reference map. The ambient correction uses the first
derivatives when it is supplied by `tangentFrameOfJet`. -/
def hessianEntriesOfJet (u v : OrdinaryJet n q (K+1)) (hK : 1 ≤ K)
    (b : Fin q) (A : Fin q → ℝ) : SymmetricEntries n :=
  Sym2.lift ⟨fun i j => secondEntry v hK b i j - ∑ a, A a * secondEntry u hK a i j,
    fun i j => by dsimp only; simp only [secondEntry_symm _ _ _ j i]⟩

private theorem correctedHessian_taylor_ofJet (u v : OrdinaryJet n q (K+1))
    (hK : 1 ≤ K) (b : Fin q) (A : Fin q → ℝ) :
    (fun p => polynomialCoordinate
      (correctedHessian (taylorPolynomial u) (fun a => C (A a)) (taylorPolynomial v b) p) 0) =
      hessianEntriesOfJet u v hK b A := by
  funext p
  refine Sym2.inductionOn p (fun i j => ?_)
  simp only [correctedHessian, Sym2.lift_mk, hessianEntriesOfJet, pairedSecondDerivatives,
    polynomialCoordinate_zero, map_mul, map_add, map_sub, map_sum, constantCoeff_C]
  simp only [← polynomialCoordinate_zero, polynomialCoordinate_pderiv_pderiv_taylor_zero _ hK,
    secondEntry_symm _ _ _ j i, mul_add, Finset.sum_add_distrib]
  ring

theorem principalSymbol_ordinaryJet_tangent (P : MvPolynomial (MetricVariable n K) ℝ)
    (hP : aeval (metricJetFamily q K) P = 0) (u : OrdinaryJet n q (K+1))
    (hspan : Function.Surjective (tangentCovectorOfJet u)) (ξ η : Fin n → ℝ) :
    principalSymbol (linearization P (metricJetEntries u)) ξ (symProduct ξ η) = 0 := by
  have hs : Function.Surjective (tangentCovector (taylorPolynomial u)) := by
    simpa only [tangentCovector_taylor] using hspan
  simpa only [tensorJet_polynomialMetricEntries_taylor] using
    principalSymbol_metric_tangent P hP (taylorPolynomial u) hs ξ η

/-- The finite Hessian symbol equation for any compatible base correction. -/
theorem principalSymbol_ordinaryJet_hessian_at_base
    (P : MvPolynomial (MetricVariable n K) ℝ) (hP : aeval (metricJetFamily q K) P = 0)
    (u v : OrdinaryJet n q (K+1)) (hK : 1 ≤ K) (b : Fin q)
    (hm : metricJetEntries v = metricJetEntries u)
    (hspan : Function.Surjective (tangentCovectorOfJet u)) (A : Fin q → ℝ)
    (hA : tangentCovectorOfJet u A = (fun i => firstEntry v b i)) (ξ : Fin n → ℝ) :
    principalSymbol (linearization P (metricJetEntries u)) ξ (hessianEntriesOfJet u v hK b A) =
      0 := by
  have hs : Function.Surjective (tangentCovector (taylorPolynomial u)) := by
    simpa only [tangentCovector_taylor] using hspan
  have hm' : tensorJet (K := K) (polynomialMetricEntries (taylorPolynomial v)) =
      tensorJet (polynomialMetricEntries (taylorPolynomial u)) := by
    simpa only [tensorJet_polynomialMetricEntries_taylor] using hm
  have hA' (i : Fin n) : tangentCovector (taylorPolynomial u) A i =
      polynomialCoordinate (pderiv i (taylorPolynomial v b)) 0 := by
    simpa only [tangentCovector_taylor, polynomialCoordinate_pderiv_taylor_zero] using
      congrFun hA i
  simpa only [correctedHessian_taylor_ofJet _ _ hK, tensorJet_polynomialMetricEntries_taylor] using
    principalSymbol_metric_hessian_at_base P hP (taylorPolynomial u) (taylorPolynomial v) b
      hm' hs A hA' ξ

/-- A common finite metric jet imposes the Hessian symbol equation on every
scalar component using an ambient correction in the source tangent span. -/
theorem exists_ordinaryJet_hessian_symbol (P : MvPolynomial (MetricVariable n K) ℝ)
    (hP : aeval (metricJetFamily q K) P = 0)
    (u v : OrdinaryJet n q (K+1)) (hK : 1 ≤ K) (b : Fin q)
    (hm : metricJetEntries v = metricJetEntries u)
    (hspan : Function.Surjective (tangentCovectorOfJet u)) :
    ∃ weights : Fin n → ℝ,
      let A := tangentFrameOfJet u weights
      tangentCovectorOfJet u A = (fun i => firstEntry v b i) ∧
        ∀ ξ, principalSymbol (linearization P (metricJetEntries u)) ξ
          (hessianEntriesOfJet u v hK b A) = 0 := by
  have hs : Function.Surjective (tangentCovector (taylorPolynomial u)) := by
    simpa only [tangentCovector_taylor] using hspan
  have hm' : tensorJet (K := K) (polynomialMetricEntries (taylorPolynomial v)) =
      tensorJet (polynomialMetricEntries (taylorPolynomial u)) := by
    simpa only [tensorJet_polynomialMetricEntries_taylor] using hm
  obtain ⟨weights, hw, hsym⟩ := exists_tangent_hessian_symbol P hP
    (taylorPolynomial u) (taylorPolynomial v) b hm' hs
  refine ⟨weights, ?_, ?_⟩
  · funext i
    simpa only [tangentCovector_taylor, tangentFrame_taylor,
      polynomialCoordinate_pderiv_taylor_zero] using hw i
  · simpa only [correctedHessian_taylor_ofJet _ _ hK, tensorJet_polynomialMetricEntries_taylor,
      tangentFrame_taylor] using hsym

end
end GenericRigidity.Local.MetricSymbol
