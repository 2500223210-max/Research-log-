# Selected first/second-derivative row elimination

Owned module GenericRigidity.Local.JetElimination, namespace GenericRigidity.Local. A row selector I : κ ↪ ρ identifies one row per coefficient, B := J.submatrix I id is square, and the complementary row type is {r : ρ // r ∉ Set.range I}.

```lean
selectedCoeffs (J : Matrix ρ κ ℝ) (I : κ ↪ ρ) (v : ρ → ℝ) : κ → ℝ
rowResidual (J : Matrix ρ κ ℝ) (I : κ ↪ ρ) (v : ρ → ℝ) :
    {r : ρ // r ∉ Set.range I} → ℝ
rowResidual_eq_zero_iff (J : Matrix ρ κ ℝ) (I : κ ↪ ρ) (v : ρ → ℝ)
    (h : (J.submatrix I id).det ≠ 0) :
    rowResidual J I v = 0 ↔ v ∈ Set.range J.mulVec
```

Concrete rows use Fin n ⊕ Sym2 (Fin n), with ordinary derivative multiindex eᵢ or eᵢ+eⱼ, including repeated indices. The selected scalar coefficient vector is unique for every compatible v. No full-rank assumption away from the selected determinant chart.
