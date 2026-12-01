module

public import GenericRigidity.GraphElimination
public import GenericRigidity.Local.ProlongedElimination

@[expose] public section
noncomputable section
namespace GenericRigidity.Graph
open ScalarModel
variable {k n q : ℕ}

def pivotPair (v : Vertical k) : Sym2 (Var k) :=
  Sym2.mk (pivotRow v).1 (pivotRow v).2

private theorem orient_injective_unordered {s t : Selection k 2}
    (h : ((orient s).1 = (orient t).1 ∧ (orient s).2 = (orient t).2) ∨
      ((orient s).1 = (orient t).2 ∧ (orient s).2 = (orient t).1)) : s = t := by
  apply Subtype.ext
  rw [(orient_spec s).2, (orient_spec t).2]
  rcases h with ⟨ha,hb⟩ | ⟨ha,hb⟩ <;> simp [ha,hb,Finset.pair_comm]

theorem pivotPair_injective : Function.Injective (pivotPair (k := k)) := by
  intro v w h
  rcases v with s | (i | i) <;> rcases w with t | (j | j)
  all_goals simp [pivotPair, pivotRow] at h ⊢
  all_goals first | exact orient_injective_unordered h | exact h

def modelRows (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q) :
    Fin q ↪ Local.DerivativeRow n where
  toFun a := (τ.symm a).elim (fun i => Sum.inl (e i)) (fun v => Sum.inr (Sym2.map e (pivotPair v)))
  inj' := by
    intro a b h
    apply τ.symm.injective
    change (τ.symm a).elim _ _ = (τ.symm b).elim _ _ at h
    rcases ha : τ.symm a with i | i <;> rcases hb : τ.symm b with j | j <;> rw [ha,hb] at h
    all_goals simp at h ⊢
    · exact h
    · exact pivotPair_injective (Sym2.map.injective e.injective h)

def complementPair : Var k ⊕ Unit → Sym2 (Var k)
  | .inl i => Sym2.mk i i
  | .inr _ => Sym2.mk (.inr false) (.inr true)

theorem complementPair_injective : Function.Injective (complementPair (k := k)) := by
  intro v w h
  rcases v with i | ⟨⟩ <;> rcases w with j | ⟨⟩
  all_goals simp [complementPair] at h ⊢
  all_goals grind

theorem pivotPair_ne_complementPair (v : Vertical k) (w : Var k ⊕ Unit) :
    pivotPair v ≠ complementPair w := by
  rcases v with s | (i | i) <;> rcases w with j | ⟨⟩
  all_goals simp [pivotPair, pivotRow, complementPair]
  all_goals grind [orient_spec]

theorem pivotPair_or_complementPair (p : Sym2 (Var k)) :
    p ∈ Set.range pivotPair ∨ p ∈ Set.range complementPair := by
  classical
  induction p using Sym2.ind with
  | _ a b =>
    rcases a with i | (_ | _) <;> rcases b with j | (_ | _)
    · by_cases hij : i = j
      · subst j; exact Or.inr ⟨.inl (.inl i),rfl⟩
      let s : Selection k 2 := ⟨{i,j}, by simp [hij]⟩
      refine Or.inl ⟨.inl s, ?_⟩
      have hs := (orient_spec s).2
      change ({i,j} : Finset _) = {(orient s).1, (orient s).2} at hs
      have hi : i ∈ ({(orient s).1, (orient s).2} : Finset _) := hs ▸ (by simp)
      have hj : j ∈ ({(orient s).1, (orient s).2} : Finset _) := hs ▸ (by simp)
      simp at hi hj
      simp [pivotPair, pivotRow]
      grind
    · exact Or.inl ⟨.inr (.inr i), Sym2.eq_swap⟩
    · exact Or.inl ⟨.inr (.inl i), Sym2.eq_swap⟩
    · exact Or.inl ⟨.inr (.inr j),rfl⟩
    · exact Or.inr ⟨.inl (.inr false),rfl⟩
    · exact Or.inr ⟨.inr (),rfl⟩
    · exact Or.inl ⟨.inr (.inl j),rfl⟩
    · exact Or.inr ⟨.inr (),Sym2.eq_swap⟩
    · exact Or.inr ⟨.inl (.inr true),rfl⟩


def modelComplement (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q)
    (w : Var k ⊕ Unit) : {r // r ∉ Set.range (modelRows e τ)} :=
  ⟨Sum.inr (Sym2.map e (complementPair w)), by
    rintro ⟨a,ha⟩
    change (τ.symm a).elim _ _ = _ at ha
    rcases h : τ.symm a with i | v <;> rw [h] at ha
    · cases ha
    · exact pivotPair_ne_complementPair v w
        (Sym2.map.injective e.injective (Sum.inr.inj ha))⟩

theorem modelComplement_bijective (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q) :
    Function.Bijective (modelComplement e τ) := by
  constructor
  · intro a b hab
    exact complementPair_injective (Sym2.map.injective e.injective (Sum.inr.inj (congrArg Subtype.val hab)))
  · rintro ⟨r,hr⟩
    rcases r with i | p
    · exact False.elim (hr ⟨τ (.inl (e.symm i)), by simp [modelRows]⟩)
    · obtain ⟨⟨i,j⟩,rfl⟩ := Sym2.mk_surjective p
      rcases pivotPair_or_complementPair (Sym2.mk (e.symm i) (e.symm j)) with ⟨v,hv⟩ | ⟨w,hw⟩
      · exact False.elim (hr ⟨τ (.inr v), by simp [modelRows,hv]⟩)
      · refine ⟨w, Subtype.ext ?_⟩
        simp [modelComplement,hw]

def modelComplementEquiv (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q) :
    Var k ⊕ Unit ≃ {r // r ∉ Set.range (modelRows e τ)} :=
  Equiv.ofBijective _ (modelComplement_bijective e τ)

def modelMap (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q)
    (z : Fin n → ℝ) (a : Fin q) : ℝ := chartEval e (coordinatePolynomial (τ.symm a)) z

open Jets Matrix
open scoped ContDiff

theorem modelMap_contDiff (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q) :
    ContDiff ℝ ∞ (modelMap e τ) := by
  apply contDiff_pi.mpr
  intro a
  change ContDiff ℝ ∞ (chartEval e _)
  rw [chartEval_eq]
  exact contDiff_eval _

private theorem smoothCoordinate_word {f : (Fin n → ℝ) → ℝ} (hf : ContDiff ℝ ∞ f)
    (z : Fin n → ℝ) (w : List (Fin n)) :
    smoothCoordinate f z (w : Multiset (Fin n)).toFinsupp = coordinatePartials f w z := by
  apply congrFun (coordinatePartials_perm hf _) z
  apply Multiset.coe_eq_coe.mp
  simp

theorem smoothCoordinate_row_first {f : (Fin n → ℝ) → ℝ} (hf : ContDiff ℝ ∞ f)
    (z : Fin n → ℝ) (i : Fin n) :
    smoothCoordinate f z (Local.rowExponent (.inl i)) = coordDeriv i f z := by
  simpa [Local.rowExponent,coordinatePartials] using smoothCoordinate_word hf z [i]

theorem smoothCoordinate_row_second {f : (Fin n → ℝ) → ℝ} (hf : ContDiff ℝ ∞ f)
    (z : Fin n → ℝ) (i j : Fin n) :
    smoothCoordinate f z (Local.rowExponent (.inr (Sym2.mk i j))) =
      coordDeriv i (coordDeriv j f) z := by
  have h : (([j,i] : List (Fin n)) : Multiset (Fin n)).toFinsupp =
      Finsupp.single i 1 + Finsupp.single j 1 := by
    change Multiset.toFinsupp ({j} + {i}) = _
    rw [map_add, Multiset.toFinsupp_singleton, Multiset.toFinsupp_singleton,add_comm]
  simpa [h,Local.rowExponent,coordinatePartials] using smoothCoordinate_word hf z [j,i]

def modelMatrix (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q) (z : Fin n → ℝ) :
    Matrix (Local.DerivativeRow n) (Fin q) ℝ :=
  Local.derivativeMatrix (by decide : 2 ≤ 2) (jetAt 2 (modelMap e τ) z)

theorem modelMatrix_first (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q)
    (z : Fin n → ℝ) (i : Var k) (a : Fin q) :
    modelMatrix e τ z (.inl (e i)) a = gradientAt (z ∘ e) (coordinatePolynomial (τ.symm a)) i := by
  let P := coordinatePolynomial (τ.symm a)
  have hs : ContDiff ℝ ∞ (chartEval e P) := by rw [chartEval_eq]; exact contDiff_eval _
  change smoothCoordinate (chartEval e P) z (Local.rowExponent (.inl (e i))) = _
  rw [smoothCoordinate_row_first hs, coordDeriv_chartEval]
  rfl

theorem modelMatrix_second (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q)
    (z : Fin n → ℝ) (i j : Var k) (a : Fin q) :
    modelMatrix e τ z (.inr (Sym2.mk (e i) (e j))) a =
      hessianAt (z ∘ e) (coordinatePolynomial (τ.symm a)) i j := by
  let P := coordinatePolynomial (τ.symm a)
  have hs : ContDiff ℝ ∞ (chartEval e P) := by rw [chartEval_eq]; exact contDiff_eval _
  change smoothCoordinate (chartEval e P) z (Local.rowExponent (.inr (Sym2.mk (e i) (e j)))) = _
  rw [smoothCoordinate_row_second hs, coordDeriv_chartEval, coordDeriv_chartEval]
  rfl

theorem modelMatrix_mulVec_first (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q)
    (z : Fin n → ℝ) (c : Fin q → ℝ) (i : Var k) :
    ((modelMatrix e τ z) *ᵥ c) (.inl (e i)) = (graphCombination (z ∘ e) (c ∘ τ)).1 i := by
  classical
  simp only [Matrix.mulVec, dotProduct, modelMatrix_first, graphCombination, Prod.fst_sum,
    Prod.smul_fst, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, columnAt, Function.comp_apply]
  rw [← τ.sum_comp]
  simp [mul_comm]

theorem modelMatrix_mulVec_second (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q)
    (z : Fin n → ℝ) (c : Fin q → ℝ) (i j : Var k) :
    ((modelMatrix e τ z) *ᵥ c) (.inr (Sym2.mk (e i) (e j))) =
      (graphCombination (z ∘ e) (c ∘ τ)).2 i j := by
  classical
  simp only [Matrix.mulVec, dotProduct, modelMatrix_second, graphCombination, Prod.snd_sum,
    Prod.smul_snd, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, columnAt, Function.comp_apply]
  rw [← τ.sum_comp]
  simp [mul_comm]

theorem model_selectedDet_ne_zero (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q)
    (z : Fin n → ℝ) (hz : ∀ i, z (e i) ≠ 0) :
    Local.selectedDet (modelRows e τ) (modelMap e τ) z ≠ 0 := by
  classical
  let J := modelMatrix e τ z
  let I := modelRows e τ
  change (J.submatrix I id).det ≠ 0
  apply IsUnit.ne_zero
  apply (Matrix.isUnit_iff_isUnit_det _).mp
  apply Matrix.mulVec_injective_iff_isUnit.mp
  intro c b heq
  let Y := graphCombination (z ∘ e) (b ∘ τ)
  have hrow (a : Fin q) : (J *ᵥ c) (I a) = (J *ᵥ b) (I a) := congrFun heq a
  have hc : c ∘ τ = matchingCoefficients (z ∘ e) Y.1 Y.2 := by
    apply matchingCoefficients_unique (z ∘ e) hz
    · funext i
      simpa [I,J,modelRows,modelMatrix_mulVec_first,Y] using hrow (τ (.inl i))
    · intro v
      simpa [I,J,modelRows,pivotPair,modelMatrix_mulVec_second,Y] using hrow (τ (.inr v))
  have hb : b ∘ τ = matchingCoefficients (z ∘ e) Y.1 Y.2 :=
    matchingCoefficients_unique _ hz _ _ _ rfl (fun _ => rfl)
  exact τ.surjective.injective_comp_right (hc.trans hb.symm)

def rowHessian (e : Var k ≃ Fin n) (b : Local.DerivativeRow n → ℝ) (i j : Var k) : ℝ :=
  b (.inr (Sym2.mk (e i) (e j)))

theorem model_selectedCoeffs (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q)
    (z : Fin n → ℝ) (hz : ∀ i, z (e i) ≠ 0) (b : Local.DerivativeRow n → ℝ) :
    (Local.selectedCoeffs (modelMatrix e τ z) (modelRows e τ) b) ∘ τ =
      matchingCoefficients (z ∘ e) (fun i => b (.inl (e i))) (rowHessian e b) := by
  let J := modelMatrix e τ z
  let I := modelRows e τ
  let c := Local.selectedCoeffs J I b
  have h := Local.selectedRows_fit J I b (model_selectedDet_ne_zero e τ z hz)
  apply matchingCoefficients_unique (z ∘ e) hz
  · funext i
    have hi : (J *ᵥ c) (I (τ (.inl i))) = b (I (τ (.inl i))) := congrFun h _
    simpa [I,J,modelRows,modelMatrix_mulVec_first,c] using hi
  · intro v
    have hv : (J *ᵥ c) (I (τ (.inr v))) = b (I (τ (.inr v))) := congrFun h _
    simpa [I,J,modelRows,pivotPair,modelMatrix_mulVec_second,c,rowHessian] using hv

def complementIndices : Var k ⊕ Unit → Var k × Var k
  | .inl i => (i,i)
  | .inr _ => (.inr false,.inr true)

theorem model_rowResidual (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q)
    (z : Fin n → ℝ) (hz : ∀ i, z (e i) ≠ 0) (b : Local.DerivativeRow n → ℝ) (w : Var k ⊕ Unit) :
    Local.rowResidual (modelMatrix e τ z) (modelRows e τ) b (modelComplement e τ w) =
      eliminated (z ∘ e) (rowHessian e b) (complementIndices w).1 (complementIndices w).2 := by
  rcases w with i | ⟨⟩
  all_goals
    simp only [Local.rowResidual, modelComplement, complementPair, Sym2.map_mk,
      modelMatrix_mulVec_second, model_selectedCoeffs e τ z hz, matchingCoefficients_column,
      eliminated, Pi.sub_apply, rowHessian, complementIndices]

theorem model_eliminatedOnMaps (e : Var k ≃ Fin n) (τ : (Var k ⊕ Vertical k) ≃ Fin q)
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {u : (Fin n → ℝ) → ℝ} (hu : ContDiffOn ℝ ∞ u U)
    {z : Fin n → ℝ} (hz : z ∈ U) (ht : z ∈ coordinateTorus e) (w : Var k ⊕ Unit) :
    Local.eliminatedOnMaps (modelRows e τ) (modelMap e τ) u (modelComplement e τ w) z =
      eliminated (z ∘ e) (fun i j => smoothHessian e u i j z)
        (complementIndices w).1 (complementIndices w).2 := by
  let b := Local.derivativeColumn (by decide : 2 ≤ 2) (fun β => smoothCoordinate u z β.val)
  change Local.rowResidual (modelMatrix e τ z) (modelRows e τ) b _ = _
  rw [model_rowResidual e τ z ht]
  suffices h : rowHessian e b = (fun i j => smoothHessian e u i j z) by rw [h]
  funext i j
  obtain ⟨g,hg,he⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hz hu
  change smoothCoordinate u z (Local.rowExponent (.inr (Sym2.mk (e i) (e j)))) = _
  rw [← smoothCoordinate_congr he, smoothCoordinate_row_second hg]
  exact (coordinatePartials_eventuallyEq he [e j,e i]).eq_of_nhds

open scoped Topology

theorem model_evaluatedProlongation_kernel_iff (e : Var k ≃ Fin n)
    (τ : (Var k ⊕ Vertical k) ≃ Fin q) {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    {x : Fin n → ℝ} (hx : x ∈ U) (ht : x ∈ coordinateTorus e)
    {u : (Fin n → ℝ) → ℝ} (hu : ContDiffOn ℝ ∞ u U) :
    Local.evaluatedProlongation (modelRows e τ) (k+2) (jetAt (2+(k+2)) (modelMap e τ) x) *ᵥ
      (fun β => smoothCoordinate u x β.val) = 0 ↔
      ∃ P ∈ graphSpace k, MatchThrough (k+4) u (chartEval e P) x x := by
  let T := U ∩ coordinateTorus e
  have hT : IsOpen T := hU.inter (isOpen_coordinateTorus e)
  have hxT : x ∈ T := ⟨hx,ht⟩
  rw [Local.evaluatedProlongation_kernel_iff_on _ _ hT hxT
    (modelMap_contDiff e τ).contDiffOn (hu.mono Set.inter_subset_left)
    (fun z hz => model_selectedDet_ne_zero e τ z hz.2)]
  refine Iff.trans ?_ (model_eliminated_jet_iff e hU hx ht hu)
  have hw (w : Var k ⊕ Unit) :
      VanishesToOrder (k+2) (Local.eliminatedOnMaps (modelRows e τ) (modelMap e τ) u
        (modelComplement e τ w)) x ↔
      VanishesToOrder (k+2) (fun z => eliminated (z ∘ e) (fun i j => smoothHessian e u i j z)
        (complementIndices w).1 (complementIndices w).2) x := by
    apply vanishesToOrder_congr
    filter_upwards [hT.mem_nhds hxT] with z hz
    exact model_eliminatedOnMaps e τ hU hu hz.1 hz.2 w
  constructor
  · intro h
    exact ⟨fun i => (hw (.inl i)).mp (h _), (hw (.inr ())).mp (h _)⟩
  · rintro ⟨hd,hab⟩ r
    obtain ⟨w,rfl⟩ := (modelComplement_bijective e τ).2 r
    apply (hw w).mpr
    rcases w with i | ⟨⟩
    · exact hd i
    · exact hab

end GenericRigidity.Graph
