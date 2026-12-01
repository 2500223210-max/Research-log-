# Smooth metric polynomial evaluation

Fixed repository e31ed878fe9fcc406a344d02ff1ff1c6155f3de1; smooth-coordinate dependency SHA256 6289cab6c98828e96f10d5ce58b4d84cd229663a1c286ac676c33066b29e622f. Namespace GenericRigidity.Jets.Ordinary, open GenericRigidity.Jets.MetricPolynomial. Let E := Fin n → ℝ and f : E → Fin q → ℝ.
```lean
def smoothCoordinates (f : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) : Coordinate n q → ℝ
def smoothMetricCoefficient (f : (Fin n → ℝ) → Fin q → ℝ) (i j : Fin n) (x : Fin n → ℝ) : ℝ
theorem coordinatePartial_eval_smoothCoordinates (hf : ContDiff ℝ ∞ f)
    (i : Fin n) (P : Polynomial n q) :
    coordinatePartial i (fun x => MvPolynomial.eval (smoothCoordinates f x) P) =
      fun x => MvPolynomial.eval (smoothCoordinates f x) (totalDerivative i P)
theorem formalMetricJet_smoothJetAt (hf : ContDiff ℝ ∞ f) (c : Fin n → ℝ)
    (α : MultiIndex n s) (i j : Fin n) :
    formalMetricJet (smoothJetAt (s+1) f c) i j α =
      partialWord (directions α) (smoothMetricCoefficient f i j) c
```
smoothMetricCoefficient is exactly the real sum ∑a (coordinatePartial i (fun y => f y a) x) * (coordinatePartial j (fun y => f y a) x). Use algebraic induction on the **actual polynomial**, mixed symmetry for the actual f, and smooth-only sum/product calculus from JetCongruence. No assumption that partial derivatives form a derivation on arbitrary nonsmooth functions.

## Public module path migration

Session 20261201-2029-4f0f24f0 registered Jets/SmoothMetric.lean. The coordinator moved our immutable source to `GenericRigidity/Jets/Ordinary/SmoothMetric.lean`; import `GenericRigidity.Jets.Ordinary.SmoothMetric`. All declaration names remain under GenericRigidity.Jets.Ordinary; the exact source SHA256 is unchanged at 33c59cdf9a4b77822762642909545e9e87f5d4d9d597a3ba9fed1e480f12c6f0. Old build output documents the earlier source under its then-current path.
