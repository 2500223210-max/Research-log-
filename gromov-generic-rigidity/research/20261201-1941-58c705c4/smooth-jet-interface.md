# Smooth coordinate jet interface

Module GenericRigidity.Jets.SmoothJet, namespace GenericRigidity.Jets. Planned core signatures for standard real coordinate spaces:

```lean
variable {n : ℕ} {f : (Fin n → ℝ) → ℝ}
theorem contDiff_coordinatePartials (hf : ContDiff ℝ ∞ f) (l : List (Fin n)) :
    ContDiff ℝ ∞ (coordinatePartials f l)
def wordDirections : (l : List (Fin n)) → Fin l.length → Fin n → ℝ
theorem coordinatePartials_eq_iteratedFDeriv (hf : ContDiff ℝ ∞ f)
    (l : List (Fin n)) (x : Fin n → ℝ) :
    coordinatePartials f l x = iteratedFDeriv ℝ l.length f x (wordDirections l)
theorem coordinatePartials_perm (hf : ContDiff ℝ ∞ f) {l m : List (Fin n)} (h : l.Perm m) :
    coordinatePartials f l = coordinatePartials f m
```

Directions are supplied in reverse chronological order to match mathlib's right-currying formula. Use equality of word derivatives through a given order to transport the established polynomial product/metric formulas to smooth functions at arbitrary coordinate points.

The three planned core signatures were implemented as written. The additional basic interface exports jetAt_coordinate_shift hF x a α i hb, where hb proves the incremented index has order ≤ s+1. Its conclusion is the derivative of y ↦ jetAt s F y a α at x on the ith coordinate vector, equal to the corresponding shifted coordinate of jetAt (s+1) F x.

The C∞ metric and product theorems are in a second, downstream module GenericRigidity.Jets.SmoothMetric so the basic interface can be built independently. The following stable conclusions use the multiindex's chosen direction word:

```lean
smoothCoordinate_smoothMetric (hF : ContDiff ℝ ∞ F) (x : Fin n → ℝ)
    (i j : Fin n) (α : JetIndex n s) :
    smoothCoordinate (smoothMetric F i j) x α.val = metricJet (jetAt (s+1) F x) i j α

smoothCoordinate_mul (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (x : Fin n → ℝ) (α : MultiIndex n) :
    smoothCoordinate (fun z => f z * g z) x α =
      ∑ t ∈ Finset.antidiagonal α, (splitWeight t.1 t.2 : ℝ) *
        (smoothCoordinate f x t.1 * smoothCoordinate g x t.2)
```
