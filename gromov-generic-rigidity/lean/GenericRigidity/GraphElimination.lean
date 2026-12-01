module

public import GenericRigidity.GraphConstraints
public import GenericRigidity.ScalarSmoothJet
public import GenericRigidity.Jets.Prolongation

@[expose] public section
noncomputable section
namespace GenericRigidity.Graph
open MvPolynomial ScalarModel
open scoped Topology ContDiff
variable {k n : ℕ}

def pivotCoefficients (x : Var k → ℝ) (H : Var k → Var k → ℝ) : Vertical k → ℝ :=
  if h : ∀ i, x i ≠ 0 then
    (LinearEquiv.ofBijective (pivotMapAt x) (pivotMapAt_bijective x h)).symm
      (fun r => H (pivotRow r).1 (pivotRow r).2)
  else 0

theorem pivotCoefficients_spec (x : Var k → ℝ) (hx : ∀ i, x i ≠ 0) (H : Var k → Var k → ℝ) :
    pivotMapAt x (pivotCoefficients x H) = fun r => H (pivotRow r).1 (pivotRow r).2 := by
  simp only [pivotCoefficients, dite_eq_left hx]
  exact (LinearEquiv.ofBijective (pivotMapAt x) (pivotMapAt_bijective x hx)).apply_symm_apply _

def matchedHessian (x : Var k → ℝ) (H : Var k → Var k → ℝ) :=
  ∑ v : Vertical k, pivotCoefficients x H v • hessianAt x (verticalPolynomial v)

def eliminated (x : Var k → ℝ) (H : Var k → Var k → ℝ) : Var k → Var k → ℝ :=
  H - matchedHessian x H

theorem matchedHessian_pivots (x : Var k → ℝ) (hx : ∀ i, x i ≠ 0) (H : Var k → Var k → ℝ)
    (v : Vertical k) :
    matchedHessian x H (pivotRow v).1 (pivotRow v).2 = H (pivotRow v).1 (pivotRow v).2 := by
  simpa only [matchedHessian, pivotMapAt, Fintype.linearCombination_apply, Finset.sum_apply,
    Pi.smul_apply, smul_eq_mul] using congrFun (pivotCoefficients_spec x hx H) v

private theorem matched_constraints (x : Var k → ℝ) (hx : ∀ i, x i ≠ 0) (H : Var k → Var k → ℝ) :
    (∀ i j, matchedHessian x H i j = matchedHessian x H j i) ∧
    (∀ i, matchedHessian x H i i = 0) ∧ weighted x (matchedHessian x H) = 0 := by
  have hs (i j) : matchedHessian x H i j = matchedHessian x H j i := by
    simp only [matchedHessian, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
    exact Finset.sum_congr rfl fun v _ => congrArg (_ * ·) (hessianAt_symmetric x _ i j)
  refine ⟨hs,(hessian_span_iff x hx _ hs).mp ?_⟩
  exact (Submodule.mem_span_range_iff_exists_fun ℝ).mpr ⟨_,rfl⟩

theorem eliminated_diagonal (x : Var k → ℝ) (hx : ∀ i, x i ≠ 0)
    (H : Var k → Var k → ℝ) (i : Var k) : eliminated x H i i = H i i := by
  simp [eliminated, (matched_constraints x hx H).2.1 i]

private theorem off_eq_of_pivots {H G : Var k → Var k → ℝ}
    (hH : ∀ i j, H i j = H j i) (hG : ∀ i j, G i j = G j i)
    (hp : ∀ v : Vertical k, H (pivotRow v).1 (pivotRow v).2 = G (pivotRow v).1 (pivotRow v).2)
    {i j : Fin k} (hij : i ≠ j) : H (.inl i) (.inl j) = G (.inl i) (.inl j) := by
  classical
  let s : Selection k 2 := ⟨{i,j}, by simp [hij]⟩
  have hs := (orient_spec s).2
  change ({i,j} : Finset _) = {(orient s).1, (orient s).2} at hs
  have hi : i ∈ ({(orient s).1, (orient s).2} : Finset _) := hs ▸ (by simp)
  have hj : j ∈ ({(orient s).1, (orient s).2} : Finset _) := hs ▸ (by simp)
  simp at hi hj
  have h := hp (.inl s)
  change H (.inl (orient s).1) (.inl (orient s).2) = G (.inl (orient s).1) (.inl (orient s).2) at h
  rcases (show ((orient s).1 = i ∧ (orient s).2 = j) ∨ ((orient s).1 = j ∧ (orient s).2 = i) by grind) with
    ⟨h₁,h₂⟩ | ⟨h₁,h₂⟩
  · simpa [h₁,h₂] using h
  · simpa [h₁,h₂,hH (.inl j) (.inl i),hG (.inl j) (.inl i)] using h

theorem eliminated_AB (x : Var k → ℝ) (hx : ∀ i, x i ≠ 0)
    (H : Var k → Var k → ℝ) (hs : ∀ i j, H i j = H j i) :
    x (.inr false) * x (.inr true) * eliminated x H (.inr false) (.inr true) = weighted x H := by
  classical
  let G := matchedHessian x H
  obtain ⟨hsG,_,hw⟩ := matched_constraints x hx H
  have hp := matchedHessian_pivots x hx H
  have hxx (i : Fin k) :
      (∑ j ∈ Finset.univ.erase i, x (.inl i) * x (.inl j) * G (.inl i) (.inl j)) =
        ∑ j ∈ Finset.univ.erase i, x (.inl i) * x (.inl j) * H (.inl i) (.inl j) := by
    apply Finset.sum_congr rfl
    intro j hj
    exact congrArg (_ * ·) (off_eq_of_pivots hsG hs hp (Finset.ne_of_mem_erase hj).symm)
  have hai (i : Fin k) : G (.inr false) (.inl i) = H (.inr false) (.inl i) := hp (.inr (.inr i))
  change weighted x G = 0 at hw
  simp only [weighted, hxx, hai] at hw
  change x _ * x _ * (H _ _ - G _ _) = _
  unfold weighted
  linarith


def horizontalContribution (x : Var k → ℝ) (c : Vertical k → ℝ) : Var k → ℝ :=
  ∑ v, c v • gradientAt x (verticalPolynomial v)

def matchingCoefficients (x g : Var k → ℝ) (H : Var k → Var k → ℝ) :
    Var k ⊕ Vertical k → ℝ :=
  Sum.elim (g - horizontalContribution x (pivotCoefficients x H)) (pivotCoefficients x H)

def graphCombination (x : Var k → ℝ) (c : Var k ⊕ Vertical k → ℝ) :=
  ∑ v, c v • columnAt x (coordinatePolynomial v)

private theorem horizontalGradient (x : Var k → ℝ) (i j : Var k) :
    gradientAt x (X i) j = if i = j then 1 else 0 := by
  classical
  by_cases h : i = j <;> simp [gradientAt, pderiv_X, h]

private theorem horizontalHessian (x : Var k → ℝ) (i : Var k) : hessianAt x (X i) = 0 := by
  classical
  funext j l
  by_cases h : i = l <;> simp [hessianAt, pderiv_X, h]

theorem graphCombination_fst (x : Var k → ℝ) (c : Var k ⊕ Vertical k → ℝ) :
    (graphCombination x c).1 = (fun i => c (.inl i)) + horizontalContribution x (fun v => c (.inr v)) := by
  classical
  unfold graphCombination
  rw [Fintype.sum_sum_type, Prod.fst_add, Prod.fst_sum, Prod.fst_sum]
  change (∑ i : Var k, c (.inl i) • gradientAt x (X i)) + _ = _
  congr 1
  funext j
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, horizontalGradient, mul_ite,
    mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true]

theorem graphCombination_snd (x : Var k → ℝ) (c : Var k ⊕ Vertical k → ℝ) :
    (graphCombination x c).2 = ∑ v : Vertical k, c (.inr v) • hessianAt x (verticalPolynomial v) := by
  simp [graphCombination, Fintype.sum_sum_type, Prod.snd_sum, columnAt, coordinatePolynomial, horizontalHessian]

theorem matchingCoefficients_column (x g : Var k → ℝ) (H : Var k → Var k → ℝ) :
    graphCombination x (matchingCoefficients x g H) = (g,matchedHessian x H) := by
  apply Prod.ext
  · rw [graphCombination_fst]
    change (g - _) + _ = g
    exact sub_add_cancel _ _
  · rw [graphCombination_snd]
    rfl

theorem matchingCoefficients_unique (x : Var k → ℝ) (hx : ∀ i, x i ≠ 0) (g : Var k → ℝ)
    (H : Var k → Var k → ℝ) (c : Var k ⊕ Vertical k → ℝ)
    (hg : (graphCombination x c).1 = g)
    (hp : ∀ r : Vertical k, (graphCombination x c).2 (pivotRow r).1 (pivotRow r).2 =
      H (pivotRow r).1 (pivotRow r).2) :
    c = matchingCoefficients x g H := by
  have hc : (fun v => c (.inr v)) = pivotCoefficients x H := by
    apply (pivotMapAt_bijective x hx).1
    rw [pivotCoefficients_spec x hx H]
    funext r
    simpa only [graphCombination_snd, Finset.sum_apply, pivotMapAt, Fintype.linearCombination_apply,
      Pi.smul_apply, smul_eq_mul] using hp r
  have hg' := graphCombination_fst x c
  rw [hg, hc] at hg'
  funext j
  cases j with
  | inr v => exact congrFun hc v
  | inl i =>
    change c (.inl i) = g i - horizontalContribution x (pivotCoefficients x H) i
    have hi := congrFun hg' i
    change g i = c (.inl i) + _ at hi
    linarith


open Set Filter Jets

def coordinateTorus (e : Var k ≃ Fin n) : Set (Fin n → ℝ) :=
  {z | ∀ i, z (e i) ≠ 0}

theorem isOpen_coordinateTorus (e : Var k ≃ Fin n) : IsOpen (coordinateTorus e) := by
  rw [show coordinateTorus e = ⋂ i, {z : Fin n → ℝ | z (e i) ≠ 0} by ext z; simp [coordinateTorus]]
  exact isOpen_iInter_of_finite fun i => isOpen_ne_fun (continuous_apply _) continuous_const

private theorem unit_mul_vanishing {U : Set (Fin n → ℝ)} (ho : IsOpen U) {z : Fin n → ℝ}
    (hz : z ∈ U) (d : ℕ) {a u : (Fin n → ℝ) → ℝ}
    (ha : ContDiffOn ℝ ∞ a U) (hu : ContDiffOn ℝ ∞ u U) (hne : a z ≠ 0) :
    VanishesToOrder d (fun y => a y * u y) z ↔ VanishesToOrder d u z := by
  have hi : Function.Injective (fun v : Unit → ℝ => fun _ : Unit => ∑ j : Unit, a z * v j) := by
    intro v w h
    funext j
    cases j
    simpa [hne] using congrFun h ()
  simpa using (vanishesToOrder_rows_iff_on (ι := Unit) (κ := Unit)
    (A := fun _ _ => a) (u := fun _ => u) ho hz d (fun _ _ => ha) (fun _ => hu) hi)

/-- The prolongations of the eliminated system and the diagonal plus weighted scalar equations
coincide at a torus center. Smoothness is only required on a source neighborhood. -/
theorem prolonged_elimination_iff (e : Var k ≃ Fin n) {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    {z : Fin n → ℝ} (hz : z ∈ U) (ht : z ∈ coordinateTorus e) (d : ℕ)
    (H : (Fin n → ℝ) → Var k → Var k → ℝ)
    (hs : ∀ y ∈ U, ∀ i j, H y i j = H y j i)
    (hw : ContDiffOn ℝ ∞ (fun y => weighted (y ∘ e) (H y)) U) :
    ((∀ i, VanishesToOrder d (fun y => eliminated (y ∘ e) (H y) i i) z) ∧
      VanishesToOrder d (fun y => eliminated (y ∘ e) (H y) (.inr false) (.inr true)) z) ↔
    ((∀ i, VanishesToOrder d (fun y => H y i i) z) ∧
      VanishesToOrder d (fun y => weighted (y ∘ e) (H y)) z) := by
  let T := U ∩ coordinateTorus e
  have hT : IsOpen T := hU.inter (isOpen_coordinateTorus e)
  have hzt : z ∈ T := ⟨hz,ht⟩
  have ht' : T ∈ 𝓝 z := hT.mem_nhds hzt
  have hd (i : Var k) : (fun y => eliminated (y ∘ e) (H y) i i) =ᶠ[𝓝 z] (fun y => H y i i) := by
    filter_upwards [ht'] with y hy
    exact eliminated_diagonal _ hy.2 _ i
  let a (y : Fin n → ℝ) := (y (e (.inr false)) * y (e (.inr true)))⁻¹
  have ha : ContDiffOn ℝ ∞ a T := by
    apply ContDiffOn.inv
    · exact ((contDiff_apply ℝ _ _).mul (contDiff_apply ℝ _ _)).contDiffOn
    · exact fun y hy => mul_ne_zero (hy.2 _) (hy.2 _)
  have hne : a z ≠ 0 := inv_ne_zero (mul_ne_zero (ht _) (ht _))
  have hab : (fun y => eliminated (y ∘ e) (H y) (.inr false) (.inr true)) =ᶠ[𝓝 z]
      (fun y => a y * weighted (y ∘ e) (H y)) := by
    filter_upwards [ht'] with y hy
    rw [← eliminated_AB (y ∘ e) hy.2 _ (hs y hy.1)]
    exact (inv_mul_cancel_left₀ (mul_ne_zero (hy.2 _) (hy.2 _)) _).symm
  exact and_congr (forall_congr' fun i => vanishesToOrder_congr (hd i) d)
    ((vanishesToOrder_congr hab d).trans (unit_mul_vanishing hT hzt d ha (hw.mono inter_subset_left) hne))


private theorem smoothHessian_local (e : Var k ≃ Fin n) {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    {f : (Fin n → ℝ) → ℝ} (hf : ContDiffOn ℝ ∞ f U) :
    (∀ y ∈ U, ∀ i j, smoothHessian e f i j y = smoothHessian e f j i y) ∧
      ∀ i j, ContDiffOn ℝ ∞ (smoothHessian e f i j) U := by
  have loc (y : Fin n → ℝ) (hy : y ∈ U) :
      ∃ g, ContDiff ℝ ∞ g ∧ ∀ i j, smoothHessian e g i j =ᶠ[𝓝 y] smoothHessian e f i j := by
    obtain ⟨g,hg,he⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hy hf
    exact ⟨g,hg,fun i j => coordinatePartials_eventuallyEq he [e j,e i]⟩
  constructor
  · intro y hy i j
    obtain ⟨g,hg,he⟩ := loc y hy
    rw [← (he i j).eq_of_nhds, ← (he j i).eq_of_nhds]
    exact congrFun (coordDeriv_comm hg (e j) (e i)) y
  · intro i j y hy
    obtain ⟨g,hg,he⟩ := loc y hy
    have hh : ContDiff ℝ ∞ (smoothHessian e g i j) := contDiff_coordDeriv (contDiff_coordDeriv hg _) _
    exact (hh.contDiffAt.congr_of_eventuallyEq (he i j).symm).contDiffWithinAt

theorem model_eliminated_jet_iff (e : Var k ≃ Fin n)
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ}
    (hx : x ∈ U) (ht : x ∈ coordinateTorus e) {f : (Fin n → ℝ) → ℝ} (hf : ContDiffOn ℝ ∞ f U) :
    let H := fun z i j => smoothHessian e f i j z
    ((∀ i, VanishesToOrder (k+2) (fun z => eliminated (z ∘ e) (H z) i i) x) ∧
      VanishesToOrder (k+2) (fun z => eliminated (z ∘ e) (H z) (.inr false) (.inr true)) x) ↔
      ∃ P ∈ graphSpace k, MatchThrough (k+4) f (chartEval e P) x x := by
  obtain ⟨hs, hh⟩ := smoothHessian_local e hU hf
  have hw : ContDiffOn ℝ ∞ (smoothOperator e f) U := by
    unfold smoothOperator weighted
    dsimp only [Function.comp_apply]
    fun_prop (disch := assumption)
  exact (prolonged_elimination_iff e hU hx ht (k+2) _ hs hw).trans
    (smooth_prolonged_scalar_equations_iff e hU hx hf)


def emptySelection (k : ℕ) : Selection k 0 := ⟨∅,rfl⟩

def constantIndex (k : ℕ) : GraphIndex k := .inl (.inl (emptySelection k), false)

def horizontalIndex : Var k → GraphIndex k
  | .inl i => .inl (.inr (singletonSelection i), false)
  | .inr false => .inr (.inl (.inl (emptySelection k)))
  | .inr true => .inl (.inl (emptySelection k), true)

def coordinateIndex (v : Var k ⊕ Vertical k) : GraphIndex k := v.elim horizontalIndex verticalIndex

private theorem constantExponent (k : ℕ) : graphExponent (constantIndex k) = 0 := by
  ext v
  rcases v with i | (_ | _) <;> simp [constantIndex, graphExponent, emptySelection, expOf]

private theorem horizontalExponent (i : Var k) :
    graphExponent (horizontalIndex i) = Finsupp.single i 1 := by
  classical
  ext j
  rcases i with i | (_ | _) <;> rcases j with j | (_ | _) <;>
    simp [horizontalIndex, graphExponent, singletonSelection, emptySelection, expOf,
      Finsupp.single_apply, eq_comm]

private theorem index_exhaustive (v : GraphIndex k) :
    v = constantIndex k ∨ ∃ i, v = coordinateIndex i := by
  have empty (s : Selection k 0) : s = emptySelection k := Subtype.ext (Finset.card_eq_zero.mp s.property)
  have singleton (s : Selection k 1) : ∃ i, s = singletonSelection i := by
    obtain ⟨i,h⟩ := Finset.card_eq_one.mp s.property
    exact ⟨i,Subtype.ext h⟩
  rcases v with ⟨s | s,b⟩ | ((s | s) | s)
  · rw [empty s]
    cases b with
    | false => exact Or.inl rfl
    | true => exact Or.inr ⟨.inl (.inr true),rfl⟩
  · obtain ⟨i,rfl⟩ := singleton s
    cases b with
    | false => exact Or.inr ⟨.inl (.inl i),rfl⟩
    | true => exact Or.inr ⟨.inr (.inr (.inl i)),rfl⟩
  · rw [empty s]
    exact Or.inr ⟨.inl (.inr false),rfl⟩
  · exact Or.inr ⟨.inr (.inl s),rfl⟩
  · obtain ⟨i,rfl⟩ := singleton s
    exact Or.inr ⟨.inr (.inr (.inr i)),rfl⟩

private theorem monomialCoordinate (v : Var k ⊕ Vertical k) :
    monomial (graphExponent (coordinateIndex v)) (1 : ℝ) = coordinatePolynomial v := by
  cases v with
  | inl i => exact congrArg (fun m => monomial m (1 : ℝ)) (horizontalExponent i)
  | inr _ => rfl

theorem graphSpace_eq_span_coordinates (k : ℕ) :
    graphSpace k = Submodule.span ℝ ({1} ∪ Set.range (coordinatePolynomial (k := k))) := by
  rw [graphSpace_eq_span]
  congr 1
  ext P
  constructor
  · rintro ⟨v,rfl⟩
    rcases index_exhaustive v with rfl | ⟨i,rfl⟩
    · exact Or.inl (congrArg (fun m => monomial m (1 : ℝ)) (constantExponent k))
    · exact Or.inr ⟨i,(monomialCoordinate i).symm⟩
  · rintro (h | ⟨i,rfl⟩)
    · obtain rfl : P = 1 := h
      exact ⟨constantIndex k, congrArg (fun m => monomial m (1 : ℝ)) (constantExponent k)⟩
    · exact ⟨coordinateIndex i,monomialCoordinate i⟩

end GenericRigidity.Graph
