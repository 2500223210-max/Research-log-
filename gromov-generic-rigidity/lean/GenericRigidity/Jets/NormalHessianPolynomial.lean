module

public import GenericRigidity.Local.JetElimination
public import GenericRigidity.Local.TangentialLift
public import GenericRigidity.Jets.LocalSmoothJet
public import Mathlib.LinearAlgebra.Matrix.Rank

/-! # Polynomial numerators for the normal Hessian on ordinary map jets -/

@[expose] public section
noncomputable section
namespace GenericRigidity.Jets.NormalPolynomial

open MvPolynomial Matrix Set Filter
open scoped Matrix ContDiff Topology

variable {n q s : ℕ}

/-- Ordinary first derivatives as polynomial functions of the jet. -/
def jacobianPolynomial (n q s : ℕ) (hs : 2 ≤ s) :
    Matrix (Fin q) (Fin n) (MvPolynomial (JetVariable n q s) ℝ) :=
  fun a i => X (a, GenericRigidity.Local.rowIndex hs (.inl i))

/-- Ordinary, unordered second derivatives as polynomial functions of the jet. -/
def secondDerivativePolynomial (n q s : ℕ) (hs : 2 ≤ s) :
    Matrix (Fin q) (Sym2 (Fin n)) (MvPolynomial (JetVariable n q s) ℝ) :=
  fun a b => X (a, GenericRigidity.Local.rowIndex hs (.inr b))

/-- Clearing the Gram determinant gives a polynomial matrix over any commutative ring. -/
def normalNumerator {R : Type*} [CommRing R] (J : Matrix (Fin q) (Fin n) R) :
    Matrix (Fin q) (Fin q) R :=
  (Jᵀ * J).det • (1 : Matrix _ _ R) - J * (Jᵀ * J).adjugate * Jᵀ

/-- The single Gram determinant used for all component Hessians. -/
def gramDeterminantPolynomial (n q s : ℕ) (hs : 2 ≤ s) : MvPolynomial (JetVariable n q s) ℝ :=
  let J := jacobianPolynomial n q s hs
  (Jᵀ * J).det

/-- Every entry of this numerator matrix is an ordinary jet polynomial. -/
def componentHessianNumerator (n q s : ℕ) (hs : 2 ≤ s) :
    Matrix (Fin q) (Sym2 (Fin n)) (MvPolynomial (JetVariable n q s) ℝ) :=
  normalNumerator (jacobianPolynomial n q s hs) * secondDerivativePolynomial n q s hs

theorem map_normalNumerator {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S)
    (J : Matrix (Fin q) (Fin n) R) :
    (normalNumerator J).map φ = normalNumerator (J.map φ) := by
  have hG : (Jᵀ * J).map φ = (J.map φ)ᵀ * J.map φ := by
    ext i j
    exact φ.map_matrix_mul _ _ i j
  have hd := (φ.map_det (Jᵀ * J)).trans (congrArg Matrix.det hG)
  have ha (i j : Fin n) : φ ((Jᵀ * J).adjugate i j) = ((J.map φ)ᵀ * J.map φ).adjugate i j := congrFun (congrFun ((φ.map_adjugate _).trans (congrArg Matrix.adjugate hG)) i) j
  ext i j
  simp only [normalNumerator, Matrix.map_apply, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul,
    map_sub, map_mul, Matrix.mul_apply, map_sum, Matrix.transpose_apply]
  simp [hd, ha, Matrix.one_apply, apply_ite φ]

theorem normalNumerator_eq_smul (J : Matrix (Fin q) (Fin n) ℝ) (hD : (Jᵀ * J).det ≠ 0) :
    normalNumerator J = (Jᵀ * J).det • (1 - J * (Jᵀ * J)⁻¹ * Jᵀ) := by
  let G := Jᵀ * J
  have h : G.det • G⁻¹ = G.adjugate := by
    rw [Matrix.inv_def, Ring.inverse_eq_inv', smul_smul, mul_inv_cancel₀ hD, one_smul]
  change G.det • 1 - J * G.adjugate * Jᵀ = G.det • (1 - J * G⁻¹ * Jᵀ)
  rw [smul_sub, ← h, Matrix.mul_smul, Matrix.smul_mul]

theorem eval_gramDeterminantPolynomial (hs : 2 ≤ s) (z : JetVariable n q s → ℝ) :
    eval z (gramDeterminantPolynomial n q s hs) =
      let J := (jacobianPolynomial n q s hs).map (eval z)
      (Jᵀ * J).det := by
  let J := jacobianPolynomial n q s hs
  have hG : (Jᵀ * J).map (eval z) = (J.map (eval z))ᵀ * J.map (eval z) :=
    funext fun i => funext fun j => (eval z).map_matrix_mul _ _ i j
  exact ((eval z).map_det _).trans (congrArg Matrix.det hG)

theorem eval_componentHessianNumerator (hs : 2 ≤ s) (z : JetVariable n q s → ℝ)
    (hD : eval z (gramDeterminantPolynomial n q s hs) ≠ 0) :
    (componentHessianNumerator n q s hs).map (eval z) =
      let J := (jacobianPolynomial n q s hs).map (eval z)
      let H := (secondDerivativePolynomial n q s hs).map (eval z)
      eval z (gramDeterminantPolynomial n q s hs) • ((1 - J * (Jᵀ * J)⁻¹ * Jᵀ) * H) := by
  let J := jacobianPolynomial n q s hs
  let H := secondDerivativePolynomial n q s hs
  have he : (normalNumerator J * H).map (eval z) =
      (normalNumerator J).map (eval z) * H.map (eval z) :=
    funext fun i => funext fun j => (eval z).map_matrix_mul _ _ i j
  rw [eval_gramDeterminantPolynomial] at hD ⊢
  exact he.trans (by rw [map_normalNumerator, normalNumerator_eq_smul _ hD, Matrix.smul_mul])

private theorem jetAt_eq_word_on {F : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U) (hF : ContDiffOn ℝ ∞ F U)
    (a : Fin q) (α : JetIndex n s) (l : List (Fin n)) (hl : (l : Multiset (Fin n)).toFinsupp = α.val) :
    jetAt s F x a α = coordinatePartials (fun z => F z a) l x := by
  obtain ⟨g, hg, he⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hx ((contDiffOn_pi.mp hF) a)
  change smoothCoordinate (fun z => F z a) x α.val = _
  rw [← smoothCoordinate_congr he, ← (coordinatePartials_eventuallyEq he l).eq_of_nhds]
  apply congrFun (coordinatePartials_perm hg _) x
  apply Multiset.coe_eq_coe.mp
  rw [Multiset.coe_toList]
  exact (Multiset.toFinsupp_eq_iff.mp hl).symm

private theorem single_row {n : ℕ} (i : Fin n) :
    (([i] : List (Fin n)) : Multiset (Fin n)).toFinsupp =
      GenericRigidity.Local.rowExponent (.inl i) := by
  simp [GenericRigidity.Local.rowExponent]

private theorem double_row {n : ℕ} (i j : Fin n) :
    (([i,j] : List (Fin n)) : Multiset (Fin n)).toFinsupp =
      GenericRigidity.Local.rowExponent (.inr (Sym2.mk i j)) := by
  change (({i} : Multiset (Fin n)) + {j}).toFinsupp = _
  rw [Multiset.toFinsupp_add, Multiset.toFinsupp_singleton, Multiset.toFinsupp_singleton]
  rfl

theorem eval_jacobianPolynomial_jetAt {F : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U) (hF : ContDiffOn ℝ ∞ F U) (hs : 2 ≤ s) :
    (jacobianPolynomial n q s hs).map (eval (Function.uncurry (jetAt s F x))) =
      LinearMap.toMatrix' (fderiv ℝ F x).toLinearMap := by
  ext a i
  simp only [jacobianPolynomial, Matrix.map_apply, eval_X, Function.uncurry_apply_pair,
    LinearMap.toMatrix'_apply]
  change jetAt s F x a _ = fderiv ℝ F x (Pi.single i 1) a
  rw [jetAt_eq_word_on hU hx hF a _ [i] (single_row i)]
  exact congrArg (fun L : (Fin n → ℝ) →L[ℝ] ℝ => L (Pi.single i 1))
    (fderiv_apply (((hF x hx).contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp)) a)

theorem eval_secondDerivativePolynomial_jetAt {F : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U) (hF : ContDiffOn ℝ ∞ F U) (hs : 2 ≤ s)
    (a : Fin q) (i j : Fin n) :
    eval (Function.uncurry (jetAt s F x)) (secondDerivativePolynomial n q s hs a (Sym2.mk i j)) =
      coordDeriv j (coordDeriv i (fun z => F z a)) x := by
  rw [secondDerivativePolynomial, eval_X]
  exact jetAt_eq_word_on hU hx hF a _ [i,j] (double_row i j)

private theorem coordDeriv_components {f : (Fin n → ℝ) → EuclideanSpace ℝ (Fin q)}
    {x : Fin n → ℝ} (hf : DifferentiableAt ℝ f x) (a : Fin q) (i : Fin n) :
    coordDeriv i (fun z => f z a) x = (fderiv ℝ f x (Pi.single i 1)) a := by
  let L : EuclideanSpace ℝ (Fin q) →L[ℝ] ℝ := PiLp.proj 2 (fun _ : Fin q => ℝ) a
  exact DFunLike.congr_fun ((L.hasFDerivAt.comp x hf.hasFDerivAt).fderiv) (Pi.single i 1)

private theorem second_coordDeriv_components {f : (Fin n → ℝ) → EuclideanSpace ℝ (Fin q)}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hf : ContDiffOn ℝ ∞ f U) (a : Fin q) (i j : Fin n) :
    coordDeriv j (coordDeriv i (fun z => f z a)) x =
      (fderiv ℝ (fderiv ℝ f) x (Pi.single j 1) (Pi.single i 1)) a := by
  let L := (PiLp.proj 2 (fun _ : Fin q => ℝ) a).comp
    (ContinuousLinearMap.apply ℝ (EuclideanSpace ℝ (Fin q)) (Pi.single i 1 : Fin n → ℝ))
  have he : coordDeriv i (fun z => f z a) =ᶠ[𝓝 x] L ∘ fderiv ℝ f := by
    filter_upwards [hU.mem_nhds hx] with y hy
    exact coordDeriv_components (((hf y hy).contDiffAt (hU.mem_nhds hy)).differentiableAt (by simp)) a i
  have hdf := ((hf x hx).contDiffAt (hU.mem_nhds hx)).fderiv_right (m := 1) (by simp)
  change fderiv ℝ _ x _ = _
  rw [he.fderiv_eq, (L.hasFDerivAt.comp x (hdf.differentiableAt (by simp)).hasFDerivAt).fderiv]
  rfl

/-- The usual Jacobian of a map with Euclidean target, in the preferred coordinate bases. -/
def euclideanJacobian (f : (Fin n → ℝ) → EuclideanSpace ℝ (Fin q)) (x : Fin n → ℝ) :
    Matrix (Fin q) (Fin n) ℝ :=
  LinearMap.toMatrix' (((PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin q => ℝ)).toContinuousLinearMap.comp
    (fderiv ℝ f x)).toLinearMap)

theorem euclideanJacobian_mulVec (f : (Fin n → ℝ) → EuclideanSpace ℝ (Fin q)) (x v : Fin n → ℝ) :
    euclideanJacobian f x *ᵥ v = WithLp.ofLp (fderiv ℝ f x v) := by
  rw [euclideanJacobian, LinearMap.toMatrix'_mulVec]
  rfl

theorem gram_det_ne_zero_iff_injective (f : (Fin n → ℝ) → EuclideanSpace ℝ (Fin q)) (x : Fin n → ℝ) :
    ((euclideanJacobian f x)ᵀ * euclideanJacobian f x).det ≠ 0 ↔ Function.Injective (fderiv ℝ f x) := by
  let J := euclideanJacobian f x
  have hJ : Function.Injective J.mulVec ↔ Function.Injective (fderiv ℝ f x) := by
    constructor
    · intro h a b he
      exact h (by simpa [J, euclideanJacobian_mulVec] using congrArg WithLp.ofLp he)
    · intro h a b he
      apply h
      exact (WithLp.ofLp_injective 2) (by simpa [J, euclideanJacobian_mulVec] using he)
  change (Jᵀ * J).det ≠ 0 ↔ _
  rw [← isUnit_iff_ne_zero, ← Matrix.isUnit_iff_isUnit_det, ← Matrix.mulVec_injective_iff_isUnit, ← hJ]
  change Function.Injective (Jᵀ * J).mulVecLin ↔ Function.Injective J.mulVecLin
  rw [← LinearMap.ker_eq_bot, ← LinearMap.ker_eq_bot, Matrix.ker_mulVecLin_transpose_mul_self]

private theorem gram_mulVec_inducedConnectionTerm
    {f : (Fin n → ℝ) → EuclideanSpace ℝ (Fin q)} {x : Fin n → ℝ}
    (hinj : Function.Injective (fderiv ℝ f x)) (v w : Fin n → ℝ) :
    let J := euclideanJacobian f x
    (Jᵀ * J) *ᵥ inducedConnectionTerm f x v w =
      Jᵀ *ᵥ WithLp.ofLp (fderiv ℝ (fderiv ℝ f) x v w) := by
  dsimp only
  rw [← Matrix.mulVec_mulVec, euclideanJacobian_mulVec]
  let H := fderiv ℝ (fderiv ℝ f) x v w
  let θ := (innerSL ℝ H).comp (fderiv ℝ f x)
  have hθ := (isInvertible_mixedMetric_self hinj).self_apply_inverse θ
  ext i
  have h := DFunLike.congr_fun hθ (Pi.single i 1)
  change inner ℝ (fderiv ℝ f x (inducedConnectionTerm f x v w)) (fderiv ℝ f x (Pi.single i 1)) =
    inner ℝ H (fderiv ℝ f x (Pi.single i 1)) at h
  simpa [EuclideanSpace.inner_eq_star_dotProduct, euclideanJacobian, LinearMap.toMatrix'_apply,
    Matrix.mulVec, dotProduct] using h

private theorem projected_normal_column {f : (Fin n → ℝ) → EuclideanSpace ℝ (Fin q)}
    {x : Fin n → ℝ} (hinj : Function.Injective (fderiv ℝ f x)) (v w : Fin n → ℝ) :
    let J := euclideanJacobian f x
    let H := WithLp.ofLp (fderiv ℝ (fderiv ℝ f) x v w)
    (1 - J * (Jᵀ * J)⁻¹ * Jᵀ) *ᵥ H =
      H - WithLp.ofLp (fderiv ℝ f x (inducedConnectionTerm f x v w)) := by
  let J := euclideanJacobian f x
  let H := WithLp.ofLp (fderiv ℝ (fderiv ℝ f) x v w)
  let γ := inducedConnectionTerm f x v w
  have hg : (Jᵀ * J) *ᵥ γ = Jᵀ *ᵥ H := gram_mulVec_inducedConnectionTerm hinj v w
  have hi := (gram_det_ne_zero_iff_injective f x).mpr hinj
  have hc : (Jᵀ * J)⁻¹ *ᵥ (Jᵀ *ᵥ H) = γ := by
    rw [← hg, Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hi), Matrix.one_mulVec]
  change (1 - J * (Jᵀ * J)⁻¹ * Jᵀ) *ᵥ H = _
  rw [Matrix.sub_mulVec, Matrix.one_mulVec, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hc]
  rw [show J *ᵥ γ = _ from euclideanJacobian_mulVec f x γ]

private theorem coordinateCovariantHessian_component {f : (Fin n → ℝ) → EuclideanSpace ℝ (Fin q)}
    {x : Fin n → ℝ} (hf : ContDiffAt ℝ ∞ f x) (a : Fin q) (v w : Fin n → ℝ) :
    coordinateCovariantHessian f (fun y => f y a) x v w =
      (fderiv ℝ (fderiv ℝ f) x v w) a - (fderiv ℝ f x (inducedConnectionTerm f x v w)) a := by
  let L : EuclideanSpace ℝ (Fin q) →L[ℝ] ℝ := PiLp.proj 2 (fun _ : Fin q => ℝ) a
  have h₁ := (L.hasFDerivAt.comp x (hf.differentiableAt (by simp)).hasFDerivAt).fderiv
  have h₂ := congrArg (fun T : (Fin n → ℝ) [×2]→L[ℝ] ℝ => T ![v,w])
    (L.iteratedFDeriv_comp_left hf (i := 2) (by simp))
  change iteratedFDeriv ℝ 2 (L ∘ f) x ![v,w] = L (iteratedFDeriv ℝ 2 f x ![v,w]) at h₂
  change fderiv ℝ (fderiv ℝ (L ∘ f)) x v w - fderiv ℝ (L ∘ f) x _ = _
  rw [h₁]
  apply congrArg (fun t => t - _)
  change fderiv ℝ (fderiv ℝ (L ∘ f)) x v w = L (fderiv ℝ (fderiv ℝ f) x v w)
  simpa only [iteratedFDeriv_two_apply,
    Matrix.cons_val_zero, Matrix.cons_val_one] using h₂

private theorem euclidean_jet_jacobian (hs : 2 ≤ s) {f : (Fin n → ℝ) → EuclideanSpace ℝ (Fin q)}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U) (hf : ContDiffOn ℝ ∞ f U) :
    (jacobianPolynomial n q s hs).map (eval (Function.uncurry (jetAt s (fun y a => f y a) x))) =
      euclideanJacobian f x := by
  let Y := PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin q => ℝ)
  have he : ContDiffOn ℝ ∞ (Y ∘ f) U := Y.contDiff.comp_contDiffOn hf
  change (jacobianPolynomial n q s hs).map (eval (Function.uncurry (jetAt s (Y ∘ f) x))) = _
  rw [eval_jacobianPolynomial_jetAt hU hx he hs]
  change LinearMap.toMatrix' (fderiv ℝ (Y.toContinuousLinearMap ∘ f) x).toLinearMap = _
  rw [(Y.toContinuousLinearMap.hasFDerivAt.comp x
    (((hf x hx).contDiffAt (hU.mem_nhds hx)).differentiableAt (by simp)).hasFDerivAt).fderiv]
  rfl

/-- The polynomial immersion minor is precisely the Gram determinant of the actual Jacobian. -/
theorem eval_gramDeterminantPolynomial_ne_zero_iff (hs : 2 ≤ s)
    {f : (Fin n → ℝ) → EuclideanSpace ℝ (Fin q)} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U) (hf : ContDiffOn ℝ ∞ f U) :
    eval (Function.uncurry (jetAt s (fun y a => f y a) x)) (gramDeterminantPolynomial n q s hs) ≠ 0 ↔
      Function.Injective (fderiv ℝ f x) := by
  rw [eval_gramDeterminantPolynomial, euclidean_jet_jacobian hs hU hx hf]
  exact gram_det_ne_zero_iff_injective f x

/-- At an immersion point each covariant component Hessian has the same polynomial denominator.
The directions are ordered to agree with the ordinary word of coordinate derivatives. -/
theorem eval_componentHessianNumerator_eq_covariantHessian (hs : 2 ≤ s)
    {f : (Fin n → ℝ) → EuclideanSpace ℝ (Fin q)} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U) (hf : ContDiffOn ℝ ∞ f U)
    (hinj : Function.Injective (fderiv ℝ f x)) (a : Fin q) (i j : Fin n) :
    let z := Function.uncurry (jetAt s (fun y a => f y a) x)
    eval z (componentHessianNumerator n q s hs a (Sym2.mk i j)) =
      eval z (gramDeterminantPolynomial n q s hs) *
        coordinateCovariantHessian f (fun y => f y a) x (Pi.single j 1) (Pi.single i 1) := by
  let F := fun y a => f y a
  let z := Function.uncurry (jetAt s F x)
  let H := (secondDerivativePolynomial n q s hs).map (eval z)
  let J := euclideanJacobian f x
  let Y := PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin q => ℝ)
  have hF : ContDiffOn ℝ ∞ F U := Y.contDiff.comp_contDiffOn hf
  have hD := (eval_gramDeterminantPolynomial_ne_zero_iff hs hU hx hf).mpr hinj
  have he := eval_componentHessianNumerator hs z hD
  have hJ : (jacobianPolynomial n q s hs).map (eval z) = J := euclidean_jet_jacobian hs hU hx hf
  dsimp only at he
  rw [hJ] at he
  have hH : H.col (Sym2.mk i j) = WithLp.ofLp (fderiv ℝ (fderiv ℝ f) x (Pi.single j 1) (Pi.single i 1)) := by
    funext b
    exact (eval_secondDerivativePolynomial_jetAt hU hx hF hs b i j).trans (second_coordDeriv_components hU hx hf b i j)
  have hout := congrFun (congrFun he a) (Sym2.mk i j)
  change eval z _ = eval z _ * ((1 - J * (Jᵀ * J)⁻¹ * Jᵀ) *ᵥ H.col (Sym2.mk i j)) a at hout
  rw [hH, projected_normal_column hinj] at hout
  rw [coordinateCovariantHessian_component ((hf x hx).contDiffAt (hU.mem_nhds hx))]
  exact hout

/-- When the target admits an immersion the common polynomial denominator is nonzero.
A single coordinate inclusion witnesses this at every recorded order. -/
theorem gramDeterminantPolynomial_ne_zero (hnq : n ≤ q) (hs : 2 ≤ s) :
    gramDeterminantPolynomial n q s hs ≠ 0 := by
  let T : (Fin n → ℝ) →L[ℝ] (Fin q → ℝ) := ContinuousLinearMap.pi fun a : Fin q =>
    if h : a.val < n then ContinuousLinearMap.proj (⟨a.val, h⟩ : Fin n) else 0
  let Y := (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin q => ℝ)).symm
  let L := Y.toContinuousLinearMap.comp T
  have hT : Function.Injective T := by
    intro v w h
    funext i
    have he := congrFun h (i.castLE hnq)
    simpa [T, i.isLt] using he
  have hL : Function.Injective (fderiv ℝ L (0 : Fin n → ℝ)) := by
    rw [L.fderiv]
    exact Y.injective.comp hT
  have hD := (eval_gramDeterminantPolynomial_ne_zero_iff hs isOpen_univ (Set.mem_univ (0 : Fin n → ℝ))
    L.contDiff.contDiffOn).mpr hL
  intro hz
  simp only [hz, map_zero, ne_eq, not_true_eq_false] at hD

end GenericRigidity.Jets.NormalPolynomial
