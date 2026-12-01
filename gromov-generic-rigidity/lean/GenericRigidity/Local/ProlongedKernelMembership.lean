module

public import GenericRigidity.Local.KernelChartRigidity
public import GenericRigidity.Local.EliminationKernel
public import GenericRigidity.GraphMinorRows
public import GenericRigidity.Jets.PrimaryAdapter

/-! # Smooth equations and the scalar-kernel chart's prolonged matrix -/

@[expose] public noncomputable section

namespace GenericRigidity.LocalRigidity

open MvPolynomial Matrix Set Filter
open scoped ContDiff Topology

variable {n q s : ℕ} {t : Type*} [Fintype t] [DecidableEq t]

/-- Read the chosen pivot from the actual derivative-row partition. -/
def partitionPivot (e : Fin q ⊕ t ≃ Local.DerivativeRow n) : Fin q ↪ Local.DerivativeRow n :=
  ⟨e ∘ Sum.inl, e.injective.comp Sum.inl_injective⟩

/-- Each complementary index labels the actual corresponding row in the published matrix. -/
def partitionComplement (e : Fin q ⊕ t ≃ Local.DerivativeRow n) (i : t) :
    {r : Local.DerivativeRow n // r ∉ range (partitionPivot e)} := by
  refine ⟨e (.inr i), ?_⟩
  rintro ⟨a, h⟩
  cases e.injective h

/-- The actual determinant-cleared complementary residual at two numerical jets. -/
def clearedCoordinateResidual (e : Fin q ⊕ t ≃ Local.DerivativeRow n)
    (J : Jets.OrdinaryJet n q 2) (u : Jets.JetIndex n 2 → ℝ) : t → ℝ :=
  let M := Local.derivativeMatrix (by decide) J
  rowResidualNumerator (M.submatrix (e ∘ Sum.inl) id) (M.submatrix (e ∘ Sum.inr) id) *ᵥ
    (Local.derivativeColumn (by decide) u ∘ e)

/-- The polynomial form in the published total-derivative construction equals the
adjugate row, including where the selected determinant vanishes. -/
theorem evalForm_cleared_eq_coordinateResidual (e : Fin q ⊕ t ≃ Local.DerivativeRow n)
    (J : Jets.OrdinaryJet n q 2) (u : Jets.JetIndex n 2 → ℝ) (i : t) :
    Local.evalForm (Local.clearedForm (partitionPivot e) (e (.inr i))) J u =
      clearedCoordinateResidual e J u i := by
  classical
  let I := partitionPivot e
  let ev := eval (Function.uncurry J)
  let M := Local.derivativeMatrix (by decide : 2 ≤ 2) J
  let B := M.submatrix I id
  let T := Local.universalJ n q
  let S := T.submatrix I id
  have hM (a : Fin q) (r : Local.DerivativeRow n) : ev (T r a) = M r a := by
    simp [ev, T, M, Local.universalJ, Local.derivativeMatrix]
  have hB : ev.mapMatrix S = B := by ext a b; exact hM b (I a)
  have hd : ev S.det = B.det := by rw [ev.map_det, hB]
  have ha (a b : Fin q) : ev (S.adjugate a b) = B.adjugate a b :=
    congrFun (congrFun ((ev.map_adjugate S).trans (congrArg Matrix.adjugate hB)) a) b
  have hc (b : Fin q) (r : Local.DerivativeRow n) : ev ((T * S.adjugate) r b) = (M * B.adjugate) r b := by
    simp [Matrix.mul_apply, map_sum, map_mul, hM, ha]
  let v := Local.derivativeColumn (by decide : 2 ≤ 2) u
  let r := e (.inr i)
  have hleft : Local.evalForm (Local.clearedForm I r) J u =
      B.det * v r - ((M * B.adjugate) *ᵥ (v ∘ I)) r := by
    change (∑ β : Jets.JetIndex n 2, ev ((if Local.rowIndex (by decide) r = β then S.det else 0) -
      ∑ a : Fin q, if Local.rowIndex (by decide) (I a) = β then (T * S.adjugate) r a else 0) * u β) = _
    simp only [map_sub, sub_mul, Finset.sum_sub_distrib, map_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    simp [apply_ite, ite_mul, hd, hc, v, Local.derivativeColumn, Matrix.mulVec, dotProduct, Function.comp_apply]
  rw [hleft]
  change _ = (rowResidualNumerator B (M.submatrix (e ∘ Sum.inr) id) *ᵥ (v ∘ e)) i
  rw [rowResidualNumerator, Matrix.fromCols_mulVec, Matrix.neg_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec]
  change _ = -(((M.submatrix (e ∘ Sum.inr) id * B.adjugate) *ᵥ ((v ∘ e) ∘ Sum.inl)) i) + B.det * v r
  rw [sub_eq_add_neg, add_comm]
  rfl

private theorem eval_derivativeRow_polynomial (P : MvPolynomial (Fin n) ℝ) (r : Local.DerivativeRow n)
    (x : Fin n → ℝ) :
    eval x (applyDerivativeRow (GraphRows.unpackDerivativeRow r) P) =
      Jets.smoothCoordinate (fun z ↦ eval z P) x (Local.rowExponent r) := by
  rcases r with i|p
  · rw [Graph.smoothCoordinate_row_first (Jets.contDiff_eval P)]
    exact (Jets.fderiv_eval_single P x i).symm
  · induction p using Sym2.inductionOn with
    | _ i j =>
      rw [Graph.smoothCoordinate_row_second (Jets.contDiff_eval P)]
      change _ = Jets.coordDeriv i (fun z ↦ Jets.coordDeriv j (fun y ↦ eval y P) z) x
      simp only [Jets.coordDeriv, Jets.fderiv_eval_single]
      rcases le_total i j with hij|hji
      · simp only [GraphRows.unpackDerivativeRow, Sum.elim_inr, Sym2.lift_mk, min_eq_left hij, max_eq_right hij]
        exact congrArg (eval x) (pderiv_comm _ _ _)
      · simp [GraphRows.unpackDerivativeRow, applyDerivativeRow, min_eq_right hji, max_eq_left hji]


/-- The spatial polynomial obtained from the whole variable-coefficient residual,
including its action on the scalar test polynomial. -/
def polynomialResidual (e : Fin q ⊕ t ≃ Local.DerivativeRow n)
    (H : Fin q → MvPolynomial (Fin n) ℝ) (P : MvPolynomial (Fin n) ℝ) : t → MvPolynomial (Fin n) ℝ :=
  spatialResidual (GraphRows.unpackDerivativeRow ∘ e) H *ᵥ
    (fun j ↦ applyDerivativeRow (GraphRows.unpackDerivativeRow (e j)) P)

omit [Fintype t] in
private theorem map_spatial_numerator (x : Fin n → ℝ)
    (B : Matrix (Fin q) (Fin q) (MvPolynomial (Fin n) ℝ))
    (C : Matrix t (Fin q) (MvPolynomial (Fin n) ℝ)) :
    (rowResidualNumerator B C).map (eval x) = rowResidualNumerator (B.map (eval x)) (C.map (eval x)) := by
  let φ := eval x
  have hm := Matrix.map_mul (f := φ) (L := C) (M := B.adjugate)
  have ha : B.adjugate.map φ = (B.map φ).adjugate := φ.map_adjugate B
  rw [ha] at hm
  ext a j
  cases j with
  | inl i =>
    change φ (-(C * B.adjugate) a i) = -((C.map φ) * (B.map φ).adjugate) a i
    rw [map_neg]
    exact congrArg Neg.neg (congrFun (congrFun hm a) i)
  | inr i =>
    change φ (B.det * (1 : Matrix t t _) a i) = (B.map φ).det * (1 : Matrix t t ℝ) a i
    by_cases h : a = i <;> simp [Matrix.one_apply, h, φ.map_det]

/-- On genuine polynomial maps, evaluation of the entire spatial residual agrees with
the published cleared jet form as a function of the spatial point. -/
theorem eval_polynomialResidual_eq_formOnMaps (e : Fin q ⊕ t ≃ Local.DerivativeRow n)
    (H : Fin q → MvPolynomial (Fin n) ℝ) (P : MvPolynomial (Fin n) ℝ) (i : t) :
    (fun x ↦ eval x (polynomialResidual e H P i)) =
      Local.formOnMaps (Local.clearedForm (partitionPivot e) (e (.inr i)))
        (fun z a ↦ eval z (H a)) (fun z ↦ eval z P) := by
  funext x
  let J := Jets.jetAt 2 (fun z a ↦ eval z (H a)) x
  let u (α : Jets.JetIndex n 2) := Jets.smoothCoordinate (fun z ↦ eval z P) x α.val
  let M := Local.derivativeMatrix (by decide : 2 ≤ 2) J
  let rows := GraphRows.unpackDerivativeRow ∘ e
  let Y := fun j ↦ applyDerivativeRow (rows j) P
  change eval x ((spatialResidual rows H *ᵥ Y) i) = Local.evalForm _ J u
  rw [evalForm_cleared_eq_coordinateResidual]
  have he : eval x ((spatialResidual rows H *ᵥ Y) i) =
      (((spatialResidual rows H).map (eval x)) *ᵥ (eval x ∘ Y)) i :=
    (eval x).map_mulVec _ _ i
  have hB : (spatialRows (rows ∘ Sum.inl) H).map (eval x) = M.submatrix (e ∘ Sum.inl) id := by
    ext a b
    exact eval_derivativeRow_polynomial (H b) _ x
  have hC : (spatialRows (rows ∘ Sum.inr) H).map (eval x) = M.submatrix (e ∘ Sum.inr) id := by
    ext a b
    exact eval_derivativeRow_polynomial (H b) _ x
  have hY : eval x ∘ Y = Local.derivativeColumn (by decide) u ∘ e :=
    _root_.funext fun j ↦ eval_derivativeRow_polynomial P (e j) x
  rw [he, spatialResidual, map_spatial_numerator, hB, hC, hY]
  rfl

/-- Change only the proof of the common scalar order, written 2+s by the
total-derivative matrix and s+2 by the Taylor matrix. -/
def commuteProlongationOrder (α : Jets.JetIndex n (2+s)) : Jets.JetIndex n (s+2) :=
  ⟨α.val, by simpa only [Nat.add_comm 2 s] using α.property⟩

private theorem bounded_taylor_eq_primary {D : ℕ} (J : Jets.OrdinaryJet n q D) :
    Jets.Ordinary.taylorPolynomial (fun a γ ↦ boundedParameters J (a,γ)) = Jets.taylorPolynomial J := by
  funext a
  change Jets.Ordinary.taylorPolynomial ((ordinaryJetEquiv n q D).symm J) a = _
  rw [← taylorPolynomial_ordinaryJetEquiv, (ordinaryJetEquiv n q D).apply_symm_apply]

/-- At every numerical jet, every Taylor-matrix product entry is exactly the
corresponding published total-derivative matrix product entry. No regular pivot
or equation hypothesis is needed for the cleared systems. -/
theorem primaryProlongation_mulVec_eq_evaluatedProlongation
    (e : Fin q ⊕ t ≃ Local.DerivativeRow n) (J : Jets.OrdinaryJet n q (s+2))
    (u : Jets.JetIndex n (s+2) → ℝ) (i : t) (β : Jets.JetIndex n s) :
    (evalMatrix (primaryProlongation s (GraphRows.unpackDerivativeRow ∘ e)) (Function.uncurry J) *ᵥ u) (i,β) =
      (Local.evaluatedProlongation (partitionPivot e) s
        (fun a α ↦ J a (commuteProlongationOrder α)) *ᵥ (u ∘ commuteProlongationOrder)) (partitionComplement e i,β) := by
  let H := Jets.taylorPolynomial J
  let Q := Jets.taylorPolynomial (fun _ : Fin 1 ↦ u) 0
  let F := fun z a ↦ eval z (H a)
  let h := fun z ↦ eval z Q
  let rows := GraphRows.unpackDerivativeRow ∘ e
  let γ := (ordinaryIndexEquiv n s).symm β
  let u' := u ∘ ordinaryIndexEquiv n (s+2)
  have hJ : Jets.jetAt (s+2) F 0 = J := Jets.jetAt_taylorPolynomial J
  have hu : Jets.jetAt (s+2) (fun z (_ : Fin 1) ↦ h z) 0 = fun _ ↦ u := by
    have ht (a : Fin 1) : Jets.taylorPolynomial (fun _ : Fin 1 ↦ u) a = Q := by
      rw [Subsingleton.elim a 0]
    simpa only [ht] using Jets.jetAt_taylorPolynomial (fun _ : Fin 1 ↦ u)
  have hJ' : Jets.jetAt (2+s) F 0 = fun a α ↦ J a (commuteProlongationOrder α) := by
    funext a α
    exact congrFun (congrFun hJ a) (commuteProlongationOrder α)
  have hu' : (fun α : Jets.JetIndex n (2+s) ↦ Jets.smoothCoordinate h 0 α.val) = u ∘ commuteProlongationOrder := by
    funext α
    exact congrFun (congrFun hu 0) (commuteProlongationOrder α)
  have hT : Jets.Ordinary.taylorPolynomial (fun _ : Fin 1 ↦ u') 0 = Q :=
    congrFun (bounded_taylor_eq_primary (fun _ : Fin 1 ↦ u)) 0
  have hγ : Jets.Ordinary.exponent γ = β.val := congrArg Subtype.val ((ordinaryIndexEquiv n s).apply_symm_apply β)
  have hF : ContDiff ℝ ∞ F := contDiff_pi.mpr fun a ↦ Jets.contDiff_eval (H a)
  have hh : ContDiff ℝ ∞ h := Jets.contDiff_eval Q
  have hrow := Local.evaluatedProlongation_apply (partitionPivot e) s hF hh 0 (partitionComplement e i) β
  rw [hJ', hu'] at hrow
  rw [eval_primaryProlongation_mulVec]
  change (evalMatrix (polynomialProlongation s rows) (boundedParameters J) *ᵥ u') (i,γ) = _
  rw [eval_polynomialProlongation_mulVec, bounded_taylor_eq_primary, hT]
  change Jets.Ordinary.partialWord (Jets.Ordinary.directions γ) (fun z ↦ eval z (polynomialResidual e H Q i)) 0 = _
  rw [← Jets.Ordinary.coordinatePartials_eq_partialWord _ (Jets.contDiff_eval _)]
  change Jets.coordinatePartials _ (Jets.Ordinary.exponent γ).toMultiset.toList 0 = _
  rw [hγ, eval_polynomialResidual_eq_formOnMaps]
  exact hrow.symm


/-- The published total-derivative kernel for any genuine component jet supplies
membership in the Taylor matrix kernel; the original maps need no new regularity
hypotheses for this finite-coordinate transfer. -/
theorem component_mem_primaryProlongation_ker_of_evaluatedProlongation
    {r : ℕ} (e : Fin q ⊕ t ≃ Local.DerivativeRow n) (s : ℕ)
    (F : (Fin n → ℝ) → Fin q → ℝ) (G : (Fin n → ℝ) → Fin r → ℝ) (x : Fin n → ℝ) (a : Fin r)
    (hker : Local.evaluatedProlongation (partitionPivot e) s (Jets.jetAt (2+s) F x) *ᵥ
      Jets.jetAt (2+s) G x a = 0) :
    Jets.jetAt (s+2) G x a ∈ (evalMatrix (primaryProlongation s (GraphRows.unpackDerivativeRow ∘ e))
      (Function.uncurry (Jets.jetAt (s+2) F x))).mulVecLin.ker := by
  change _ *ᵥ _ = 0
  funext ⟨i,β⟩
  rw [primaryProlongation_mulVec_eq_evaluatedProlongation]
  exact congrFun hker (partitionComplement e i, β)

/-- The actual spatial derivatives of the cleared row agree entry by entry with
the concrete Taylor-matrix product of smooth maps on an open coordinate domain. -/
theorem primaryProlongation_component_apply_on {r : ℕ}
    (e : Fin q ⊕ t ≃ Local.DerivativeRow n) (s : ℕ)
    {F : (Fin n → ℝ) → Fin q → ℝ} {G : (Fin n → ℝ) → Fin r → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) (hF : ContDiffOn ℝ ∞ F U) (hG : ContDiffOn ℝ ∞ G U)
    {x : Fin n → ℝ} (hx : x ∈ U) (a : Fin r) (i : t) (β : Jets.JetIndex n s) :
    (evalMatrix (primaryProlongation s (GraphRows.unpackDerivativeRow ∘ e))
      (Function.uncurry (Jets.jetAt (s+2) F x)) *ᵥ Jets.jetAt (s+2) G x a) (i,β) =
      Jets.smoothCoordinate (fun z ↦ clearedCoordinateResidual e (Jets.jetAt 2 F z) (Jets.jetAt 2 G z a) i)
        x β.val := by
  rw [primaryProlongation_mulVec_eq_evaluatedProlongation]
  have hz := Local.evaluatedProlongation_apply_on (partitionPivot e) s hU hx hF (contDiffOn_pi.mp hG a)
    (partitionComplement e i) β
  change (Local.evaluatedProlongation (partitionPivot e) s (Jets.jetAt (2+s) F x) *ᵥ
    (fun α ↦ Jets.smoothCoordinate (fun z ↦ G z a) x α.val)) _ = _
  rw [hz]
  congr 1
  exact _root_.funext fun z ↦ evalForm_cleared_eq_coordinateResidual e (Jets.jetAt 2 F z) (Jets.jetAt 2 G z a) i

/-- Pointwise vanishing of the true cleared residual across an open patch therefore
puts the corresponding scalar component jet in the full prolonged kernel. -/
theorem component_mem_primaryProlongation_ker_of_cleared_eqOn {r : ℕ}
    (e : Fin q ⊕ t ≃ Local.DerivativeRow n) (s : ℕ)
    {F : (Fin n → ℝ) → Fin q → ℝ} {G : (Fin n → ℝ) → Fin r → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) (hF : ContDiffOn ℝ ∞ F U) (hG : ContDiffOn ℝ ∞ G U)
    {x : Fin n → ℝ} (hx : x ∈ U) (a : Fin r)
    (hzero : EqOn (fun z ↦ clearedCoordinateResidual e (Jets.jetAt 2 F z) (Jets.jetAt 2 G z a)) 0 U) :
    Jets.jetAt (s+2) G x a ∈ (evalMatrix (primaryProlongation s (GraphRows.unpackDerivativeRow ∘ e))
      (Function.uncurry (Jets.jetAt (s+2) F x))).mulVecLin.ker := by
  change _ *ᵥ _ = 0
  funext ⟨i,β⟩
  rw [primaryProlongation_component_apply_on e s hU hF hG hx]
  have he : (fun z ↦ clearedCoordinateResidual e (Jets.jetAt 2 F z) (Jets.jetAt 2 G z a) i) =ᶠ[𝓝 x]
      fun _ ↦ 0 := Filter.eventually_of_mem (hU.mem_nhds hx) fun z hz ↦ congrFun (hzero hz) i
  rw [Jets.smoothCoordinate_congr he]
  exact congrFun (Local.coordinatePartials_zero_fun β.val.toMultiset.toList) x

namespace GraphRows

/-- Direct input adapter for the local and global scalar-chart motion theorems. -/
theorem component_mem_scalarChartOperator_ker_of_evaluatedProlongation {k r : ℕ}
    (F : (Fin (k+2) → ℝ) → Fin (modelTarget k) → ℝ) (G : (Fin (k+2) → ℝ) → Fin r → ℝ)
    (x : Fin (k+2) → ℝ) (a : Fin r)
    (hker : Local.evaluatedProlongation (partitionPivot (scalarKernelChart k).partition) (k+2)
      (Jets.jetAt (2+(k+2)) F x) *ᵥ Jets.jetAt (2+(k+2)) G x a = 0) :
    Jets.jetAt (k+4) G x a ∈ (scalarChartOperator k (Jets.jetAt (k+4) F x)).ker :=
  component_mem_primaryProlongation_ker_of_evaluatedProlongation _ _ _ _ _ _ hker

end GraphRows
end GenericRigidity.LocalRigidity
