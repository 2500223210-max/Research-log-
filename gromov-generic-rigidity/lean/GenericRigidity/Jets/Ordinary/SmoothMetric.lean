module

public import GenericRigidity.Jets.MetricJet
public import GenericRigidity.Jets.JetCongruence

/-! Evaluation of the finite metric jet polynomial on a smooth Euclidean map. -/

@[expose] public noncomputable section

namespace GenericRigidity.Jets.Ordinary

open GenericRigidity.Jets.MetricPolynomial
open MvPolynomial
open scoped ContDiff BigOperators

variable {n q s : ℕ} {f : (Fin n → ℝ) → Fin q → ℝ}

/-- The ordinary derivatives of a map, considered at all multiorders. -/
def smoothCoordinates (f : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) (v : Coordinate n q) : ℝ :=
  partialWord v.2.toMultiset.toList (fun y => f y v.1) x

private theorem count_exponentWord (m : Fin n →₀ ℕ) (i : Fin n) :
    m.toMultiset.toList.count i = m i := by
  rw [← Multiset.coe_count, Multiset.coe_toList, Finsupp.count_toMultiset]

private theorem partialWord_snoc (w : List (Fin n)) (i : Fin n) (g : (Fin n → ℝ) → ℝ) :
    partialWord (w ++ [i]) g = coordinatePartial i (partialWord w g) := by
  induction w generalizing g with
  | nil => rfl
  | cons j w ih => exact ih (coordinatePartial j g)

theorem coordinatePartial_smoothCoordinates (hf : ContDiff ℝ ∞ f) (a : Fin q)
    (m : Fin n →₀ ℕ) (i : Fin n) :
    coordinatePartial i (fun x => smoothCoordinates f x (a,m)) =
      fun x => smoothCoordinates f x (a,m + Finsupp.single i 1) := by
  change coordinatePartial i (partialWord _ _) = partialWord _ _
  rw [← partialWord_snoc]
  apply partialWord_perm _ (contDiff_pi.mp hf a)
  apply List.perm_iff_count.mpr
  intro j
  rw [List.count_append, count_exponentWord, count_exponentWord]
  by_cases h : i = j <;> simp [h]

theorem contDiff_eval_smoothCoordinates (hf : ContDiff ℝ ∞ f) (P : MetricPolynomial.Polynomial n q) :
    ContDiff ℝ ∞ (fun x => eval (smoothCoordinates f x) P) := by
  induction P using MvPolynomial.induction_on with
  | C r => simpa using (contDiff_const (c := r) : ContDiff ℝ ∞ (fun _ : Fin n → ℝ => r))
  | add P Q hP hQ => simpa [Pi.add_def] using hP.add hQ
  | mul_X P v hP =>
    have hv := contDiff_partialWord v.2.toMultiset.toList (contDiff_pi.mp hf v.1)
    simpa [smoothCoordinates, Pi.mul_def] using hP.mul hv

/-- The formal total derivative computes the actual derivative after substituting
the smooth jet field. This holds for every polynomial on the all-order jet ring. -/
theorem coordinatePartial_eval_smoothCoordinates (hf : ContDiff ℝ ∞ f)
    (i : Fin n) (P : MetricPolynomial.Polynomial n q) :
    coordinatePartial i (fun x => eval (smoothCoordinates f x) P) =
      fun x => eval (smoothCoordinates f x) (totalDerivative i P) := by
  induction P using MvPolynomial.induction_on with
  | C r =>
    funext x
    simp [coordinatePartial]
  | add P Q hP hQ =>
    simp only [map_add]
    rw [coordinatePartial_add_of_contDiff i (contDiff_eval_smoothCoordinates hf P)
      (contDiff_eval_smoothCoordinates hf Q), hP, hQ]
  | mul_X P v hP =>
    rcases v with ⟨a,m⟩
    have hv : ContDiff ℝ ∞ (fun x => smoothCoordinates f x (a,m)) :=
      contDiff_partialWord _ (contDiff_pi.mp hf a)
    simp only [map_mul, eval_X, Derivation.leibniz, smul_eq_mul, map_add, totalDerivative_X]
    rw [coordinatePartial_mul_of_contDiff i (contDiff_eval_smoothCoordinates hf P) hv,
      hP, coordinatePartial_smoothCoordinates hf a m i]
    funext x
    ring

theorem eval_iteratedTotalDerivative_smoothCoordinates (hf : ContDiff ℝ ∞ f)
    (w : List (Fin n)) (P : MetricPolynomial.Polynomial n q) :
    (fun x => eval (smoothCoordinates f x) (iteratedTotalDerivative w P)) =
      partialWord w (fun x => eval (smoothCoordinates f x) P) := by
  have hrev : (fun x => eval (smoothCoordinates f x) (iteratedTotalDerivative w P)) =
      partialWord w.reverse (fun x => eval (smoothCoordinates f x) P) := by
    induction w with
    | nil => rfl
    | cons i w ih =>
      rw [List.reverse_cons, partialWord_snoc, ← ih]
      exact (coordinatePartial_eval_smoothCoordinates hf i _).symm
  exact hrev.trans (partialWord_perm w.reverse_perm (contDiff_eval_smoothCoordinates hf P))

/-- The (i,j)-entry of the Euclidean pullback metric in ordinary coordinates. -/
def smoothMetricCoefficient (f : (Fin n → ℝ) → Fin q → ℝ) (i j : Fin n) (x : Fin n → ℝ) : ℝ :=
  ∑ a : Fin q, coordinatePartial i (fun y => f y a) x * coordinatePartial j (fun y => f y a) x

theorem eval_metricCoefficient_smoothCoordinates (i j : Fin n) :
    (fun x => eval (smoothCoordinates f x) (metricCoefficient i j)) = smoothMetricCoefficient f i j := by
  funext x
  simp [smoothMetricCoefficient, eval_metricCoefficient, smoothCoordinates,
    Finsupp.toMultiset_single, partialWord]

theorem contDiff_smoothMetricCoefficient (hf : ContDiff ℝ ∞ f) (i j : Fin n) :
    ContDiff ℝ ∞ (smoothMetricCoefficient f i j) := by
  rw [← eval_metricCoefficient_smoothCoordinates]
  exact contDiff_eval_smoothCoordinates hf _

/-- The coordinate expression in terms of Fréchet derivatives on the standard
coordinate unit vectors. -/
theorem smoothMetricCoefficient_eq_fderiv (hf : ContDiff ℝ ∞ f) (i j : Fin n) (x : Fin n → ℝ) :
    smoothMetricCoefficient f i j x = ∑ a : Fin q,
      fderiv ℝ (fun y => f y a) x (Pi.single i 1) *
      fderiv ℝ (fun y => f y a) x (Pi.single j 1) := by
  apply Finset.sum_congr rfl
  intro a _
  have ha := (contDiff_pi.mp hf a).differentiable (by simp) x
  rw [coordinatePartial_eq_fderiv i _ x ha, coordinatePartial_eq_fderiv j _ x ha]

/-- The finite formal metric array on the ordinary (s+1)-jet of f gives the
genuine ordinary derivatives through s of its Euclidean metric coefficients. -/
theorem formalMetricJet_smoothJetAt (hf : ContDiff ℝ ∞ f) (c : Fin n → ℝ)
    (α : MultiIndex n s) (i j : Fin n) :
    formalMetricJet (smoothJetAt (s+1) f c) i j α =
      partialWord (directions α) (smoothMetricCoefficient f i j) c := by
  change eval (smoothCoordinates f c ∘ ordinaryCoordinateInclusion) (metricJetPolynomial α i j) = _
  rw [eval_metricJetPolynomial, metricDerivative]
  have h := congrFun (eval_iteratedTotalDerivative_smoothCoordinates hf (directions α)
    (metricCoefficient i j)) c
  simpa only [eval_metricCoefficient_smoothCoordinates] using h

end GenericRigidity.Jets.Ordinary
