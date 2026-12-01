# Principal-open scalar kernel on the actual elimination matrix

Owned GenericRigidity.Local.GenericElimination. Use the existing foreign theorem LocalRigidity.exists_kernel_span_locus at PolynomialRank.lean blob 50fc0eb62bef92cc1b66e4dea4c7faa190289666 (d0e87820). No second general rank proof.

```lean
exists_genericEliminationPolynomial (I : Fin q ↪ DerivativeRow n) (d : ℕ)
    (F₀ : OrdinaryJet n q (2+d))
    (hI₀ : ((derivativeMatrix (Nat.le_add_right 2 d) F₀).submatrix I id).det ≠ 0)
    (hmodel : LinearMap.ker (evaluatedProlongation I d F₀).mulVecLin =
      Submodule.span ℝ (Set.range (affineJetFamily F₀))) :
    ∃ P : MvPolynomial (JetVariable n q (2+d)) ℝ, P ≠ 0 ∧
      eval (Function.uncurry F₀) P ≠ 0 ∧ ∀ F : OrdinaryJet n q (2+d),
        eval (Function.uncurry F) P ≠ 0 →
          ((derivativeMatrix (Nat.le_add_right 2 d) F).submatrix I id).det ≠ 0 ∧
          LinearMap.ker (evaluatedProlongation I d F).mulVecLin =
            Submodule.span ℝ (Set.range (affineJetFamily F))
```

The caller still supplies one actual numerical model jet, its selected minor, and its full kernel equality. At arbitrary other jets, both linear independence and membership of the affine family follow from checked concrete results. A graph-witness specialization will need to be connected separately.

The second specialization, `exists_graphEliminationPolynomial`, takes only coordinate enumerations `e : ScalarModel.Var k ≃ Fin n` and `τ : (ScalarModel.Var k ⊕ Graph.Vertical k) ≃ Fin q`. With `d = k+2`, `I = Graph.modelRows e τ`, the witness jet is the order `2+d` jet of the graph at all ones. Its determinant and exact kernel come directly from GraphMinorRows and GraphKernel. Its conclusion is the displayed polynomial conclusion with this explicit model.
