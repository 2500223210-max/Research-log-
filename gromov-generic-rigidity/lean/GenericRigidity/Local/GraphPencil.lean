module

public import GenericRigidity.Local.HessianModelDimension
public import GenericRigidity.Local.JetPivotPolynomial
public import GenericRigidity.Local.PrescribedSecondJet
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.OrzechProperty

/-! Realize the fixed graph Hessian model in finite ordinary jet coordinates. -/

@[expose] public section

namespace GenericRigidity.Local.MetricSymbol

open GenericRigidity.Jets Module MvPolynomial

noncomputable section

variable {n q K k m r : ℕ}

/-- Symmetric forms in graph coordinates and symmetric entries in ordinary coordinates. -/
def graphTensorEquiv (e : Fin n ≃ HessianGraphCoord k) :
    SymmetricEntries n ≃ₗ[ℝ] HessianSymmetricForms (HessianGraphCoord k) ℝ where
  toFun h := ⟨fun i j => h (Sym2.mk (e.symm i) (e.symm j)), fun i j => by
    exact congrArg h (Sym2.eq_iff.mpr (Or.inr ⟨rfl, rfl⟩))⟩
  invFun h := Sym2.lift ⟨fun i j => h.val (e i) (e j), fun i j => h.property _ _⟩
  left_inv h := by
    funext p
    refine Sym2.inductionOn p (fun i j => ?_)
    simp
  right_inv h := by
    apply Subtype.ext
    funext i j
    simp
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- The chosen normal basis as an ordinary list of symmetric entries. -/
def graphNormalBasisEntries (e : Fin n ≃ HessianGraphCoord k)
    (B : Basis (Fin r) ℝ (hessianGraphNormalSpace (K := ℝ) k)) :
    Fin r → SymmetricEntries n :=
  fun t => (graphTensorEquiv e).symm (B t).val

private theorem span_range_of_basis_map
    {V W ι : Type*} [AddCommGroup V] [Module ℝ V] [AddCommGroup W] [Module ℝ W]
    (f : V →ₗ[ℝ] W) (B : Basis ι ℝ V) :
    Submodule.span ℝ (Set.range fun i => f (B i)) = f.range := by
  calc
    _ = (Submodule.span ℝ (Set.range B)).map f := by
      rw [Submodule.map_span, ← Set.range_comp']
    _ = _ := by rw [B.span_eq, Submodule.map_top]

set_option maxHeartbeats 600000 in
private theorem graph_pencilRow_span
    (e : Fin n ≃ HessianGraphCoord k)
    (B : Basis (Fin r) ℝ (hessianGraphNormalSpace (K := ℝ) k))
    (rows : Fin m ≃ Fin r ⊕ Fin n) (columns : Fin (m+1) ≃ Sym2 (Fin n))
    (ξ : Fin n → ℝ) :
    (Submodule.span ℝ (Set.range fun i j => eval ξ (metricPencilRows rows columns
      (graphNormalBasisEntries e B) i j))).map
      ((tensorCoords columns).trans (graphTensorEquiv e)).toLinearMap =
      hessianGraphNormalSpace k ⊔ (hessianCovectorLinear (ξ ∘ e.symm)).range := by
  classical
  let E := (tensorCoords columns).trans (graphTensorEquiv e)
  let U := hessianCovectorLinear (ξ ∘ e.symm)
  let T := (1 / 2 : ℝ) • U
  have hTU : T.range = U.range := by
    ext w
    constructor
    · rintro ⟨v, rfl⟩
      exact ⟨(1 / 2 : ℝ) • v, by rw [map_smul]; rfl⟩
    · rintro ⟨v, rfl⟩
      refine ⟨(2 : ℝ) • v, ?_⟩
      change (1 / 2 : ℝ) • U ((2 : ℝ) • v) = U v
      rw [map_smul, smul_smul, show (1 / 2 : ℝ) * 2 = 1 by norm_num, one_smul]
  let N := hessianGraphNormalSpace (K := ℝ) k
  let p := fun i j => eval ξ (metricPencilRows rows columns (graphNormalBasisEntries e B) i j)
  let F : Fin r ⊕ Fin n → HessianSymmetricForms (HessianGraphCoord k) ℝ :=
    Sum.elim (fun t => (B t).val) (fun t => T (Pi.single (e t) 1))
  have he (i : Fin m) : E (p i) = F (rows i) := by
    cases hi : rows i with
    | inl t =>
      have harg : tensorCoords columns (p i) = graphNormalBasisEntries e B t := by
        funext w
        simp [p, metricPencilRows, tensorCoords, hi]
      change graphTensorEquiv e (tensorCoords columns (p i)) = F (.inl t)
      rw [harg]
      simp [F, graphNormalBasisEntries]
    | inr t =>
      apply Subtype.ext
      funext a b
      have harg : tensorCoords columns (p i) = symProduct ξ (Pi.single t 1) := by
        funext w
        simp [p, metricPencilRows, tensorCoords, hi, eval_covectorProductPolynomial]
      change (graphTensorEquiv e (tensorCoords columns (p i))).val a b = (F (.inr t)).val a b
      rw [harg]
      change symProduct ξ (Pi.single t 1) (Sym2.mk (e.symm a) (e.symm b)) =
        (((1 / 2 : ℝ) • U (Pi.single (e t) 1)).val) a b
      simp only [symProduct, Sym2.lift_mk, Submodule.coe_smul, Pi.smul_apply, smul_eq_mul,
        U, hessianCovectorLinear_apply_val, hessianCovectorProduct, Function.comp_apply,
        Pi.single_apply, ← e.symm_apply_eq]
      ring
  have hF : Set.range (fun i => F (rows i)) =
      Set.range (fun t : Fin r => (B t).val) ∪
      Set.range (fun t : Fin n => T (Pi.single (e t) 1)) := by
    ext w
    constructor
    · rintro ⟨a, rfl⟩
      cases ha : rows a with
      | inl t => exact Or.inl ⟨t, by simp [F, ha]⟩
      | inr t => exact Or.inr ⟨t, by simp [F, ha]⟩
    · rintro (⟨t, rfl⟩ | ⟨t, rfl⟩)
      · exact ⟨rows.symm (.inl t), by simp [F]⟩
      · exact ⟨rows.symm (.inr t), by simp [F]⟩
  have hNormal : Submodule.span ℝ (Set.range fun t : Fin r => (B t).val) = N := by
    apply le_antisymm
    · rw [Submodule.span_le]
      rintro _ ⟨t, rfl⟩
      exact (B t).property
    · intro v hv
      let vN : hessianGraphNormalSpace (K := ℝ) k := ⟨v, hv⟩
      apply (Submodule.mem_span_range_iff_exists_fun ℝ).mpr
      refine ⟨B.repr vN, ?_⟩
      have hrepr := congrArg
        (hessianGraphNormalSpace (K := ℝ) k).subtype (B.sum_repr vN)
      simpa only [map_sum, map_smul, Submodule.subtype_apply] using hrepr
  have hCovector : Submodule.span ℝ (Set.range fun t : Fin n => T (Pi.single (e t) 1)) =
      T.range := by
    let Q : Basis (HessianGraphCoord k) ℝ (HessianGraphCoord k → ℝ) :=
      Pi.basisFun ℝ (HessianGraphCoord k)
    have hQ (t : HessianGraphCoord k) : Q t = Pi.single t 1 := Pi.basisFun_apply ℝ _ t
    have he' : Set.range (fun t : Fin n => T (Pi.single (e t) 1)) =
        Set.range (fun t => T (Q t)) := by
      ext w
      constructor
      · rintro ⟨t, rfl⟩
        exact ⟨e t, by simp only [hQ]⟩
      · rintro ⟨t, rfl⟩
        exact ⟨e.symm t, by simp only [e.apply_symm_apply, hQ]⟩
    rw [he']
    exact span_range_of_basis_map T Q
  change (Submodule.span ℝ (Set.range p)).map E.toLinearMap = N ⊔ U.range
  calc
    _ = Submodule.span ℝ (Set.range fun i => E (p i)) := by
      rw [Submodule.map_span, ← Set.range_comp']
      rfl
    _ = Submodule.span ℝ (Set.range fun i => F (rows i)) :=
      congrArg (fun f : Fin m → _ => Submodule.span ℝ (Set.range f)) (funext he)
    _ = Submodule.span ℝ (Set.range (fun t : Fin r => (B t).val) ∪
          Set.range (fun t : Fin n => T (Pi.single (e t) 1))) :=
      congrArg (Submodule.span ℝ) hF
    _ = _ := (Submodule.span_union _ _).trans (congrArg₂ (· ⊔ ·) hNormal (hCovector.trans hTU))

/-- The graph's finite pencil has the normal model as its formal determinant
kernel and admits a real witness with nonzero appended determinant. -/
theorem graph_finite_pencil_model
    (e : Fin n ≃ HessianGraphCoord k)
    (B : Basis (Fin r) ℝ (hessianGraphNormalSpace (K := ℝ) k))
    (rows : Fin m ≃ Fin r ⊕ Fin n) (columns : Fin (m+1) ≃ Sym2 (Fin n)) :
    ∃ H : Submodule ℝ (Fin (m+1) → ℝ),
      (∀ b, hessianPencilDeterminant (metricPencilRows rows columns (graphNormalBasisEntries e B))
        b = 0 ↔ b ∈ H) ∧ Module.finrank ℝ H + (n+1) = m+1 ∧
      ∃ d : Fin (m+1) → ℝ, eval (fun _ : Fin n => (1 : ℝ))
        (hessianPencilDeterminant (metricPencilRows rows columns (graphNormalBasisEntries e B))
          d) ≠ 0 := by
  classical
  let E := (tensorCoords columns).trans (graphTensorEquiv e)
  let N := hessianGraphNormalSpace (K := ℝ) k
  let H := N.comap E.toLinearMap
  let A := metricPencilRows rows columns (graphNormalBasisEntries e B)
  let S (ξ : Fin n → ℝ) := Submodule.span ℝ (Set.range fun i j => eval ξ (A i j))
  let T (ξ : Fin n → ℝ) := N ⊔ (hessianCovectorLinear (ξ ∘ e.symm)).range
  have hT (ξ : Fin n → ℝ) : (S ξ).map E.toLinearMap = T ξ :=
    graph_pencilRow_span e B rows columns ξ
  have hdimT (ξ : Fin n → ℝ) (hξ : ∀ i, ξ i ≠ 0) :
      Module.finrank ℝ (S ξ) = m := by
    have hd := hessianGraphNormalSpace_sup_covectorLinear_finrank_add_one (ξ ∘ e.symm)
      (fun i => hξ (e.symm i))
    change Module.finrank ℝ (T ξ) + 1 =
      Module.finrank ℝ (HessianSymmetricForms (HessianGraphCoord k) ℝ) at hd
    rw [← hT ξ, E.finrank_map_eq, ← E.finrank_eq, Module.finrank_fintype_fun_eq_card,
      Fintype.card_fin] at hd
    omega
  have hmem (ξ : Fin n → ℝ) (b : Fin (m+1) → ℝ) : b ∈ S ξ ↔ E b ∈ T ξ := by
    rw [← hT ξ]
    constructor
    · intro hb
      exact ⟨b, hb, rfl⟩
    · rintro ⟨v, hv, he⟩
      exact E.injective he ▸ hv
  have hdet (ξ : Fin n → ℝ) (hξ : ∀ i, ξ i ≠ 0) (b : Fin (m+1) → ℝ) :
      eval ξ (hessianPencilDeterminant A b) = 0 ↔ E b ∈ T ξ := by
    have hLi : LinearIndependent ℝ (fun i j => eval ξ (A i j)) := by
      apply linearIndependent_iff_card_eq_finrank_span.mpr
      change Fintype.card (Fin m) = Module.finrank ℝ (S ξ)
      rw [hdimT ξ hξ, Fintype.card_fin]
    rw [← hmem, eval_hessianPencilDeterminant]
    have hne := (hessianPencilMatrix_det_ne_zero_iff (fun i j => eval ξ (A i j)) b).trans
      (and_iff_right hLi)
    simpa only [ne_eq, not_not] using not_congr hne
  refine ⟨H, ?_, ?_, ?_⟩
  · intro b
    change (hessianPencilDeterminant A b = 0 ↔ E b ∈ N)
    constructor
    · intro hb
      apply (hessianGraphNormalSpace_common_sup_iff (E b) (one_ne_zero (α :=
        MvPolynomial (HessianGraphCoord k) ℝ))).mp
      intro x _ hx
      have hm := (hdet (x ∘ e) (fun i => hx (e i)) b).mp (by rw [hb, map_zero])
      have he : (x ∘ e) ∘ e.symm = x := by funext i; simp
      simpa only [T, he] using hm
    · intro hb
      let Q : SourcePolynomial n := ∏ i : Fin n, X i
      have hQ : Q ≠ 0 := Finset.prod_ne_zero_iff.mpr fun i _ => X_ne_zero i
      apply eq_zero_of_eval_eq_zero_on_basicOpen hQ
      intro ξ hξ
      have hxi : ∀ i, ξ i ≠ 0 := by
        simpa [Q, Finset.prod_ne_zero_iff] using hξ
      exact (hdet ξ hxi b).mpr
        (Submodule.mem_sup.mpr ⟨E b, hb, 0, Submodule.zero_mem _, add_zero _⟩)
  · have hN := hessianGraphNormalSpace_finrank_add_codim (K := ℝ) k
    have hsource : Fintype.card (HessianGraphCoord k) = n := by
      rw [← Fintype.card_congr e, Fintype.card_fin]
    change Module.finrank ℝ N + (Fintype.card (HessianGraphCoord k) + 1) =
      Module.finrank ℝ (HessianSymmetricForms (HessianGraphCoord k) ℝ) at hN
    rw [hsource, ← E.finrank_eq, Module.finrank_fintype_fun_eq_card, Fintype.card_fin] at hN
    have hH : N.map E.symm.toLinearMap = H := Submodule.map_equiv_eq_comap_symm E.symm N
    rw [← hH, E.symm.finrank_map_eq]
    exact hN
  · let ξ₀ : Fin n → ℝ := fun _ => 1
    have hξ₀ (i : Fin n) : ξ₀ i ≠ 0 := one_ne_zero
    have hp : S ξ₀ ≠ ⊤ := by
      intro he
      have hd := hdimT ξ₀ hξ₀
      rw [he, finrank_top, Module.finrank_fintype_fun_eq_card, Fintype.card_fin] at hd
      omega
    obtain ⟨d, hd⟩ : ∃ d : Fin (m+1) → ℝ, d ∉ S ξ₀ := by
      by_contra! hall
      apply hp
      exact top_unique (fun d _ => hall d)
    exact ⟨d, fun hz => hd ((hmem ξ₀ d).mpr ((hdet ξ₀ hξ₀ d).mp hz))⟩

/-- The fixed graph normal space produces a nonzero polynomial chart for
ordinary jet Hessian-pencil recovery. The target ordering selects the
horizontal pivot components and the vertical numerator rows. -/
theorem exists_graph_pivotPencilChart
    (e : Fin n ≃ HessianGraphCoord k)
    (B : Basis (Fin r) ℝ (hessianGraphNormalSpace (K := ℝ) k))
    (rows : Fin m ≃ Fin r ⊕ Fin n) (columns : Fin (m+1) ≃ Sym2 (Fin n))
    (target : Fin q ≃ Fin n ⊕ Fin r) (hK : 1 ≤ K) :
    ∃ d : Fin (m+1) → ℝ, ∃ R : ParameterRing n q K, R ≠ 0 ∧
      ∀ u : OrdinaryJet n q (K+1), eval (Function.uncurry u) R ≠ 0 →
        let pivot : Fin n → Fin q := fun j => target.symm (.inl j)
        let A := metricPencilRows rows columns
          (fun p : Fin r => pivotHessianNumerator u u hK pivot (target.symm (.inr p)))
        (firstPivotMatrix u pivot).det ≠ 0 ∧ hessianPencilDeterminant A d ≠ 0 ∧
          n+1 ≤ Module.finrank ℝ (hessianPencilCoefficientMatrix A).mulVecLin.range := by
  let H := graphNormalBasisEntries e B
  let u₀ := horizontalModelJet (K := K) target H
  let pivot : Fin n → Fin q := fun j => target.symm (.inl j)
  let selected : Fin r → Fin q := fun j => target.symm (.inr j)
  have hp : (firstPivotMatrix u₀ pivot).det ≠ 0 := by
    rw [show firstPivotMatrix u₀ pivot = 1 from firstPivotMatrix_horizontalModelJet target H,
      Matrix.det_one]
    exact one_ne_zero
  have hH : (fun j => pivotHessianNumerator u₀ u₀ hK pivot (selected j)) = H := by
    funext j
    exact pivotHessianNumerator_horizontalModelJet target H hK j
  obtain ⟨N, hker, hcodim, d, hd⟩ := graph_finite_pencil_model e B rows columns
  obtain ⟨R, hR, hchart⟩ := exists_pivotMetricPencilChart_of_model u₀ hK pivot selected
    rows columns hp N (by simpa only [hH] using hker) hcodim d (fun _ => 1)
    (by simpa only [hH] using hd)
  exact ⟨d, R, fun h => hR (by rw [h, map_zero]), hchart⟩

/-- Existence of a pivot Hessian-pencil chart at the largest target dimension
strictly below the number of independent metric coefficients. -/
theorem exists_maximalTarget_pivotPencilChart (n K : ℕ) (hn : 2 ≤ n) (hK : 1 ≤ K) :
    let q := (n+1).choose 2 - 1
    ∃ r : ℕ, ∃ rows : Fin q ≃ Fin r ⊕ Fin n, ∃ columns : Fin (q+1) ≃ Sym2 (Fin n),
    ∃ pivot : Fin n → Fin q, ∃ selected : Fin r → Fin q, ∃ d : Fin (q+1) → ℝ,
    ∃ R : ParameterRing n q K, R ≠ 0 ∧
      ∀ u : OrdinaryJet n q (K+1), eval (Function.uncurry u) R ≠ 0 →
        let A := metricPencilRows rows columns
          (fun j => pivotHessianNumerator u u hK pivot (selected j))
        (firstPivotMatrix u pivot).det ≠ 0 ∧ hessianPencilDeterminant A d ≠ 0 ∧
          n+1 ≤ Module.finrank ℝ (hessianPencilCoefficientMatrix A).mulVecLin.range := by
  classical
  dsimp only
  let q := (n+1).choose 2 - 1
  let k := n - 2
  let N := hessianGraphNormalSpace (K := ℝ) k
  let r := Module.finrank ℝ N
  have hSource : Fintype.card (HessianGraphCoord k) = n := by
    simp only [HessianGraphCoord, Fintype.card_sum, Fintype.card_fin, Fintype.card_bool, k]
    omega
  let e : Fin n ≃ HessianGraphCoord k := Fintype.equivOfCardEq (by rw [Fintype.card_fin, hSource])
  have hQ : q + 1 = (n+1).choose 2 := by
    have hp : 0 < (n+1).choose 2 := Nat.choose_pos (by omega)
    omega
  have hAmbient := hessianSymmetricForms_finrank (ι := HessianGraphCoord k) (K := ℝ)
  rw [hSource, ← hQ] at hAmbient
  have hN := hessianGraphNormalSpace_finrank_add_codim (K := ℝ) k
  rw [hSource, hAmbient] at hN
  change r + (n+1) = q+1 at hN
  let rows : Fin q ≃ Fin r ⊕ Fin n := Fintype.equivOfCardEq (by
    simp only [Fintype.card_fin, Fintype.card_sum]
    omega)
  let columns : Fin (q+1) ≃ Sym2 (Fin n) := Fintype.equivOfCardEq (by
    rw [Fintype.card_fin, Sym2.card, Fintype.card_fin, hQ])
  let target : Fin q ≃ Fin n ⊕ Fin r := rows.trans (Equiv.sumComm _ _)
  letI graphAdd : AddCommGroup N := Submodule.addCommGroup N
  letI graphModule : @Module ℝ N _ graphAdd.toAddCommMonoid := Submodule.module N
  letI graphFree : @Module.Free ℝ N _ graphAdd.toAddCommMonoid graphModule :=
    @Module.Free.of_divisionRing ℝ N _ graphAdd graphModule
  letI graphAmbientFinite : Module.Finite ℝ (HessianSymmetricForms (HessianGraphCoord k) ℝ) :=
    Module.Finite.of_injective (hessianSymmetricFormsEquiv (HessianGraphCoord k) ℝ).toLinearMap
      (hessianSymmetricFormsEquiv (HessianGraphCoord k) ℝ).injective
  letI graphFinite : @Module.Finite ℝ N _ graphAdd.toAddCommMonoid graphModule :=
    FiniteDimensional.finiteDimensional_submodule N
  let B : Basis (Fin r) ℝ N :=
    @Module.finBasis ℝ N _ graphAdd.toAddCommMonoid graphModule graphFree _ graphFinite
  obtain ⟨d, R, hR, hchart⟩ := exists_graph_pivotPencilChart e B rows columns target hK
  exact ⟨r, rows, columns, (fun i => target.symm (.inl i)),
    (fun j => target.symm (.inr j)), d, R, hR, hchart⟩

end
end GenericRigidity.Local.MetricSymbol
