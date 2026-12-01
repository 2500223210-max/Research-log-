module

public import GenericRigidity.Jets.MetricSymbol
public import GenericRigidity.Local.PolynomialRelationSymbol

/-! # The common metric symbol on independent symmetric entries -/

@[expose] public section
noncomputable section

open MvPolynomial
open GenericRigidity.Jets
open scoped BigOperators

namespace GenericRigidity.LocalRigidity

variable {n K : ℕ}

/-- The actual metric principal symbol as a functional on the independent form entries. -/
def symmetricMetricSymbol (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (ξ : Fin n → ℝ) : (Sym2 (Fin n) → ℝ) →ₗ[ℝ] ℝ where
  toFun := metricPrincipalSymbol P m ξ
  map_add' b c := by
    unfold metricPrincipalSymbol
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro z _
    by_cases h : order z.2.val = K <;> simp [h, mul_add]
  map_smul' t b := by
    unfold metricPrincipalSymbol
    simp only [RingHom.id_apply, smul_eq_mul, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro z _
    by_cases h : order z.2.val = K <;> simp [h, mul_left_comm]

/-- The covector polynomial obtained by testing the principal symbol on the coordinate
unit in the independent Hessian entry `d`. -/
def metricSymbolPairPolynomial (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (d : Sym2 (Fin n)) : MvPolynomial (Fin n) ℝ :=
  ∑ α : JetIndex n K, monomial α.val
    (if order α.val = K then eval m (pderiv (d, α) P) else 0)

theorem coeff_metricSymbolPairPolynomial (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (d : Sym2 (Fin n)) (α : JetIndex n K) :
    (metricSymbolPairPolynomial P m d).coeff α.val =
      if order α.val = K then eval m (pderiv (d, α) P) else 0 := by
  classical
  simp [metricSymbolPairPolynomial, coeff_monomial, Subtype.coe_inj]

theorem eval_metricSymbolPairPolynomial (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (d : Sym2 (Fin n)) (ξ : Fin n → ℝ) :
    eval ξ (metricSymbolPairPolynomial P m d) = symmetricMetricSymbol P m ξ (Pi.single d 1) := by
  classical
  change _ = metricPrincipalSymbol P m ξ (Pi.single d 1)
  rw [metricSymbolPairPolynomial, map_sum, metricPrincipalSymbol, Fintype.sum_prod_type]
  symm
  rw [Finset.sum_eq_single d]
  · apply Finset.sum_congr rfl
    intro α _
    by_cases h : order α.val = K <;> simp [h, eval_monomial, Finsupp.prod_pow, covectorPower]
  · intro s _ hs
    apply Finset.sum_eq_zero
    intro α _
    simp [Pi.single_eq_of_ne hs]
  · simp

/-- A surviving partial in the highest block gives an explicit nonzero covector
polynomial on whose principal open set the metric symbol is a nonzero functional. -/
theorem exists_nonzero_principalOpen_symmetricMetricSymbol
    (P : MvPolynomial (MetricVariable n K) ℝ) (m : MetricVariable n K → ℝ)
    (d : Sym2 (Fin n)) (α : JetIndex n K) (hα : order α.val = K)
    (hne : eval m (pderiv (d, α) P) ≠ 0) :
    ∃ q : MvPolynomial (Fin n) ℝ, q ≠ 0 ∧ ∀ ξ, eval ξ q ≠ 0 → symmetricMetricSymbol P m ξ ≠ 0 := by
  refine ⟨metricSymbolPairPolynomial P m d, ?_, ?_⟩
  · intro hz
    have h := coeff_metricSymbolPairPolynomial P m d α
    simp [hz, hα] at h
    exact hne h.symm
  · intro ξ hξ hz
    apply hξ
    rw [eval_metricSymbolPairPolynomial, hz, LinearMap.zero_apply]

private theorem product_wordDirections (l : List (Fin n))
    (ξ : EuclideanSpace ℝ (Fin n) →L[ℝ] ℝ) :
    (∏ t, ξ ((euclideanTuple n).symm (wordDirections l t))) =
      (l.map (fun i => ξ ((euclideanTuple n).symm (Pi.single i 1)))).prod := by
  induction l with
  | nil => simp
  | cons i l ih =>
    refine (Fin.prod_univ_castSucc (n := l.length) (fun t =>
      ξ ((euclideanTuple n).symm (wordDirections (i :: l) t)))).trans ?_
    simp only [wordDirections]
    simp only [Fin.snoc_castSucc, Fin.snoc_last, List.map_cons, List.prod_cons]
    rw [ih, mul_comm]

private theorem product_metricVariableDirections (z : MetricVariable n K)
    (ξ : EuclideanSpace ℝ (Fin n) →L[ℝ] ℝ) :
    (∏ t, ξ (metricVariableDirections z t)) =
      covectorPower (fun i => ξ ((euclideanTuple n).symm (Pi.single i 1))) z.2.val := by
  change (∏ t, ξ ((euclideanTuple n).symm (wordDirections z.2.val.toMultiset.toList t))) = _
  rw [product_wordDirections, Multiset.prod_map_toList, Finset.prod_multiset_map_count,
    Finsupp.toFinset_toMultiset]
  simp only [Finsupp.count_toMultiset]
  change z.2.val.prod _ = _
  rw [Finsupp.prod_pow]
  rfl

/-- Coordinate evaluation of the genuine Euclidean symbol agrees with the primary
metric principal symbol on independent Hessian entries. The chosen representative of
an unordered pair is exactly the representative used to form the metric jet. -/
theorem polynomialMetricSymbol_eq_symmetricMetricSymbol (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (ξ : EuclideanSpace ℝ (Fin n) →L[ℝ] ℝ)
    (S : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n) → ℝ) :
    polynomialMetricSymbol P m ξ S =
      symmetricMetricSymbol P m (fun i => ξ ((euclideanTuple n).symm (Pi.single i 1)))
        (fun d => S ((euclideanTuple n).symm (Pi.single d.out.1 1))
          ((euclideanTuple n).symm (Pi.single d.out.2 1))) := by
  apply Finset.sum_congr rfl
  intro z _
  have ho : metricVariableOrder z = order z.2.val := by
    simp [metricVariableOrder, metricVariableWord, Finsupp.card_toMultiset, order, Function.id_def]
  rw [product_metricVariableDirections, ho]
  by_cases hz : order z.2.val = K <;> simp [hz, metricVariableLeft, metricVariableRight]

/-- The Euclidean covector with the prescribed values on coordinate unit vectors. -/
def euclideanCovectorOfCoordinates (a : Fin n → ℝ) : EuclideanSpace ℝ (Fin n) →L[ℝ] ℝ :=
  (∑ i, a i • (ContinuousLinearMap.proj (R := ℝ) i :
    (Fin n → ℝ) →L[ℝ] ℝ)).comp (euclideanTuple n).toContinuousLinearMap

@[simp] theorem euclideanCovectorOfCoordinates_basis (a : Fin n → ℝ) (i : Fin n) :
    euclideanCovectorOfCoordinates a ((euclideanTuple n).symm (Pi.single i 1)) = a i := by
  classical
  simp [euclideanCovectorOfCoordinates, Pi.single_apply]

/-- Evaluation in either model agrees for every covector in the polynomial's
coordinate domain, including covectors selected by a nonvanishing minor. -/
theorem symmetricMetricSymbol_eq_polynomialMetricSymbol (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (a : Fin n → ℝ)
    (S : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n) → ℝ) :
    symmetricMetricSymbol P m a (fun d =>
      S ((euclideanTuple n).symm (Pi.single d.out.1 1))
        ((euclideanTuple n).symm (Pi.single d.out.2 1))) =
      polynomialMetricSymbol P m (euclideanCovectorOfCoordinates a) S := by
  rw [polynomialMetricSymbol_eq_symmetricMetricSymbol]
  simp

end GenericRigidity.LocalRigidity
