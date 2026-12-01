# Finite ordinary-jet total derivatives — interface v1

Owner: root. Planned source `GenericRigidity/Jets/TotalDerivative.lean`; independent of other sessions' Exceptional modules. Inputs fixed at our previous checked source 051c0bf39cb3e888c8a4df2e1ee64739193cf2dc: Jets.Basic, Taylor, Metric. SmoothJet will only be imported after its exact derivative-shift API is compiled and recorded.

`includeJetVariable (h : s ≤ t) : JetVariable n q s → JetVariable n q t` preserves the component and multi-index. `shiftJetVariable (i : Fin n) : JetVariable n q s → JetVariable n q (s+1)` adds the coordinate unit multi-index. These are explicit ordinary derivative coordinates, with no factorial scaling.

For `P : MvPolynomial (JetVariable n q s) ℝ`, define

```lean
totalDerivative i P :=
  ∑ v : JetVariable n q s,
    rename (includeJetVariable (Nat.le_succ s)) (pderiv v P) *
      X (shiftJetVariable i v)
```

Prove the constant, variable, sum and product laws, the numerical evaluation formula, and the ordinary polynomial-composition derivative formula for a family of differentiable scalar functions. On importing SmoothJet, the intended geometric compatibility is

```lean
fderiv ℝ (fun x => eval (Function.uncurry (jetAt s f x)) P) x (Pi.single i 1)
  = eval (Function.uncurry (jetAt (s+1) f x)) (totalDerivative i P)
```

under the standard `ContDiff ℝ ∞ f` hypothesis. This will not be asserted proved until the actual derivative-shift and chain-rule proofs compile. These conventional definitions are independent of bad-jet predicates and the final rigidity target.
