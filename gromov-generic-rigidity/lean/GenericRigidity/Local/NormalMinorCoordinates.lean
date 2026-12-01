module

public import GenericRigidity.Local.CommonSymbolRows
public import GenericRigidity.Local.NormalHessianRank
public import GenericRigidity.Jets.NormalHessian

/-! # Independent normal-Hessian coordinates on a target minor chart -/

@[expose] public noncomputable section

open GenericRigidity.Jets Set Module Matrix MvPolynomial
open scoped Topology ContDiff

namespace GenericRigidity.LocalRigidity

local notation "E[" n "]" => EuclideanSpace ℝ (Fin n)
variable {n q r s : ℕ}

/-- Raw jet variables giving a selected ordering of the target Jacobian rows. -/
def normalMinorFirst (hs : 2 ≤ s) (e : Fin n ⊕ Fin r ≃ Fin q) :
    Matrix (Fin n ⊕ Fin r) (Fin n) (MvPolynomial (JetVariable n q s) ℝ) :=
  fun a i => X (e a, GenericRigidity.Local.rowIndex hs (.inl i))

/-- Raw jet variables giving the target components of each ordinary symmetric Hessian entry. -/
def normalMinorSecond (hs : 2 ≤ s) (e : Fin n ⊕ Fin r ≃ Fin q) :
    Matrix (Fin n ⊕ Fin r) (Sym2 (Fin n)) (MvPolynomial (JetVariable n q s) ℝ) :=
  fun a d => X (e a, GenericRigidity.Local.rowIndex hs (.inr d))

/-- The r conormal rows, with the determinant of the selected tangent minor cleared,
paired with ordinary Hessians. Every entry is polynomial in the ordinary jet coordinates. -/
def normalMinorHessianRows (hs : 2 ≤ s) (e : Fin n ⊕ Fin r ≃ Fin q) :
    Matrix (Fin r) (Sym2 (Fin n)) (MvPolynomial (JetVariable n q s) ℝ) :=
  let J := normalMinorFirst hs e
  rowResidualNumerator (J.submatrix Sum.inl id) (J.submatrix Sum.inr id) * normalMinorSecond hs e

private theorem rawJet_basisWord {f : E[n] → E[q]} {U : Set E[n]} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) {x : E[n]} (hx : x ∈ U) (a : Fin q)
    (k : Fin (s+1)) (w : Fin k.val → Fin n) :
    rawEuclideanJet s f x a (indexOfBasisWord k w) =
      (iteratedFDeriv ℝ k.val f x (fun i => symbolCoordinateBasis n (w i))) a := by
  let c := euclideanTuple n
  let p : E[q] →L[ℝ] ℝ := (ContinuousLinearMap.proj (R := ℝ) a).comp (euclideanTuple q).toContinuousLinearMap
  let V := c.symm ⁻¹' U
  have hV : IsOpen V := hU.preimage c.symm.continuous
  have hv : c x ∈ V := by simpa [V]
  have hfc : ContDiffOn ℝ ∞ (f ∘ c.symm) V := hf.comp c.symm.contDiff.contDiffOn fun _ hy => hy
  have hr := congrFun (congrFun (ordinaryToWord_jetAt_on (D := s) hV
    (hfc.continuousLinearMap_comp (euclideanTuple q).toContinuousLinearMap) hv a) k) w
  let u := fun i => Pi.basisFun ℝ (Fin n) (w i)
  change rawEuclideanJet s f x a (indexOfBasisWord k w) =
    iteratedFDeriv ℝ k.val (p ∘ (f ∘ c.symm)) (c x) u at hr
  rw [hr, p.iteratedFDeriv_comp_left (hfc.contDiffAt (hV.mem_nhds hv)) (by simp)]
  have hsour := c.symm.iteratedFDerivWithin_comp_right f (s := univ) uniqueDiffOn_univ
    (x := c x) (mem_univ _) k.val
  have hh := congrArg (fun T => T u) hsour
  change p (iteratedFDeriv ℝ k.val (f ∘ c.symm) (c x) u) = p _
  apply congrArg p
  simpa [iteratedFDerivWithin_univ, u, c, Pi.basisFun_apply, symbolCoordinateBasis_apply] using hh

private theorem first_index (hs : 2 ≤ s) (i : Fin n) :
    GenericRigidity.Local.rowIndex hs (.inl i) = indexOfBasisWord (D := s) ⟨1, by omega⟩ ![i] := by
  apply Subtype.ext
  simp [GenericRigidity.Local.rowIndex, GenericRigidity.Local.rowExponent, indexOfBasisWord, List.ofFn_succ]

private theorem second_index (hs : 2 ≤ s) (i j : Fin n) :
    GenericRigidity.Local.rowIndex hs (.inr s(i,j)) = indexOfBasisWord (D := s) ⟨2, by omega⟩ ![i,j] := by
  apply Subtype.ext
  simp [GenericRigidity.Local.rowIndex, GenericRigidity.Local.rowExponent, indexOfBasisWord, List.ofFn_succ]
  change _ = (({i} : Multiset (Fin n)) + {j}).toFinsupp
  rw [map_add, Multiset.toFinsupp_singleton, Multiset.toFinsupp_singleton]

/-- Evaluating a first-derivative variable gives the true Euclidean differential entry. -/
theorem eval_normalMinorFirst {f : E[n] → E[q]} {U : Set E[n]} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) {x : E[n]} (hx : x ∈ U)
    (hs : 2 ≤ s) (e : Fin n ⊕ Fin r ≃ Fin q) (a : Fin n ⊕ Fin r) (i : Fin n) :
    evalMatrix (normalMinorFirst hs e) (Function.uncurry (rawEuclideanJet s f x)) a i =
      (fderiv ℝ f x (symbolCoordinateBasis n i)) (e a) := by
  change eval _ (X _) = _
  rw [eval_X]
  change rawEuclideanJet s f x (e a) (GenericRigidity.Local.rowIndex hs (.inl i)) = _
  rw [first_index, rawJet_basisWord hU hf hx]
  simp [iteratedFDeriv_one_apply]

/-- Evaluating an independent second-derivative variable gives the genuine Hessian
entry in either chosen order of its two coordinate directions. -/
theorem eval_normalMinorSecond {f : E[n] → E[q]} {U : Set E[n]} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) {x : E[n]} (hx : x ∈ U)
    (hs : 2 ≤ s) (e : Fin n ⊕ Fin r ≃ Fin q) (a : Fin n ⊕ Fin r) (i j : Fin n) :
    evalMatrix (normalMinorSecond hs e) (Function.uncurry (rawEuclideanJet s f x)) a s(i,j) =
      (fderiv ℝ (fderiv ℝ f) x (symbolCoordinateBasis n i) (symbolCoordinateBasis n j)) (e a) := by
  change eval _ (X _) = _
  rw [eval_X]
  change rawEuclideanJet s f x (e a) (GenericRigidity.Local.rowIndex hs (.inr s(i,j))) = _
  rw [second_index, rawJet_basisWord hU hf hx]
  simp [iteratedFDeriv_two_apply]

/-- The cleared conormal rows annihilate the full tangent matrix identically. -/
theorem rowResidualNumerator_mul_fromRows (B : Matrix (Fin n) (Fin n) ℝ) (C : Matrix (Fin r) (Fin n) ℝ) :
    rowResidualNumerator B C * Matrix.fromRows B C = 0 := by
  unfold rowResidualNumerator
  rw [Matrix.fromCols_mul_fromRows, Matrix.neg_mul, Matrix.mul_assoc, Matrix.adjugate_mul,
    Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul, Matrix.one_mul, neg_add_cancel]

/-- On an invertible tangent minor the r polynomial conormals span all conormal row vectors. -/
theorem range_rowResidualNumerator_eq_conormal (B : Matrix (Fin n) (Fin n) ℝ)
    (C : Matrix (Fin r) (Fin n) ℝ) (hB : B.det ≠ 0) :
    LinearMap.range (rowResidualNumerator B C).vecMulLinear =
      LinearMap.ker (Matrix.fromRows B C).vecMulLinear := by
  let R := rowResidualNumerator B C
  let J := Matrix.fromRows B C
  have hRJ : R * J = 0 := rowResidualNumerator_mul_fromRows B C
  have hle : LinearMap.range R.vecMulLinear ≤ LinearMap.ker J.vecMulLinear := by
    rintro _ ⟨v,rfl⟩
    change (v ᵥ* R) ᵥ* J = 0
    rw [Matrix.vecMul_vecMul, hRJ, Matrix.vecMul_zero]
  apply Submodule.eq_of_le_of_finrank_eq hle
  have hinj : Function.Injective R.vecMulLinear := by
    intro a b hab
    funext i
    have h := congrFun hab (Sum.inr i)
    change (a ᵥ* Matrix.fromCols (-(C * B.adjugate)) (B.det • (1 : Matrix (Fin r) (Fin r) ℝ))) (.inr i) =
      (b ᵥ* Matrix.fromCols (-(C * B.adjugate)) (B.det • (1 : Matrix (Fin r) (Fin r) ℝ))) (.inr i) at h
    simpa [Matrix.vecMul_fromCols, Matrix.vecMul_smul, hB] using h
  have hJinj : Function.Injective J.mulVec := by
    intro a b hab
    have h : B *ᵥ a = B *ᵥ b := funext fun i => congrFun hab (.inl i)
    have hh := congrArg (B⁻¹.mulVec) h
    simpa only [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hB), Matrix.one_mulVec] using hh
  have hsurj : Function.Surjective J.vecMulLinear :=
    (Matrix.mulVec_injective_iff.mp hJinj).vecMul_surjective
  have hdim := J.vecMulLinear.finrank_range_add_finrank_ker
  rw [LinearMap.range_eq_top.mpr hsurj] at hdim
  simp only [finrank_top, Module.finrank_pi, Fintype.card_sum, Fintype.card_fin] at hdim
  rw [LinearMap.finrank_range_of_inj hinj, Module.finrank_pi, Fintype.card_fin]
  omega


/-- True first-derivative matrix in a selected order of the ambient coordinates. -/
def basisJacobianRows (e : Fin n ⊕ Fin r ≃ Fin q) (f : E[n] → E[q]) (x : E[n]) :
    Matrix (Fin n ⊕ Fin r) (Fin n) ℝ :=
  fun a i => (fderiv ℝ f x (symbolCoordinateBasis n i)) (e a)

/-- True ordinary second derivatives in the independent coordinate slots. -/
def basisHessianRows (e : Fin n ⊕ Fin r ≃ Fin q) (f : E[n] → E[q]) (x : E[n]) :
    Matrix (Fin n ⊕ Fin r) (Sym2 (Fin n)) ℝ :=
  fun a d => (fderiv ℝ (fderiv ℝ f) x (symbolCoordinateBasis n d.out.1) (symbolCoordinateBasis n d.out.2)) (e a)

/-- Evaluation of the polynomial normal rows is the choice of conormal minor paired with the actual Hessian. -/
theorem eval_normalMinorHessianRows {f : E[n] → E[q]} {U : Set E[n]} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) {x : E[n]} (hx : x ∈ U)
    (hs : 2 ≤ s) (e : Fin n ⊕ Fin r ≃ Fin q) :
    evalMatrix (normalMinorHessianRows hs e) (Function.uncurry (rawEuclideanJet s f x)) =
      rowResidualNumerator ((basisJacobianRows e f x).submatrix Sum.inl id)
        ((basisJacobianRows e f x).submatrix Sum.inr id) * basisHessianRows e f x := by
  let φ := eval (Function.uncurry (rawEuclideanJet s f x))
  let J := normalMinorFirst hs e
  let B := J.submatrix Sum.inl id
  let C := J.submatrix Sum.inr id
  let A := normalMinorSecond hs e
  have hJ : J.map φ = basisJacobianRows e f x := by
    ext a i
    exact eval_normalMinorFirst hU hf hx hs e a i
  have hA : A.map φ = basisHessianRows e f x := by
    ext a d
    have h := eval_normalMinorSecond hU hf hx hs e a d.out.1 d.out.2
    rwa [d.mk_fst_out_snd_out] at h
  change (rowResidualNumerator B C * A).map φ = _
  rw [Matrix.map_mul, hA]
  congr 1
  have hB : B.map φ = (basisJacobianRows e f x).submatrix Sum.inl id := by rw [← hJ]; rfl
  have hC : C.map φ = (basisJacobianRows e f x).submatrix Sum.inr id := by rw [← hJ]; rfl
  have hadj : B.adjugate.map φ = (B.map φ).adjugate := φ.map_adjugate B
  have hmul : (C * B.adjugate).map φ = C.map φ * (B.map φ).adjugate := by rw [Matrix.map_mul, hadj]
  have hd : φ B.det = (B.map φ).det := φ.map_det B
  rw [← hB, ← hC]
  ext i a
  cases a with
  | inl j =>
    change φ (-(C * B.adjugate) i j) = -(C.map φ * (B.map φ).adjugate) i j
    rw [map_neg]
    exact congrArg Neg.neg (congrFun (congrFun hmul i) j)
  | inr j =>
    change φ (B.det * (1 : Matrix (Fin r) (Fin r) _) i j) = _
    by_cases he : i = j <;> simp [rowResidualNumerator, Matrix.one_apply, he, hd]

private theorem ambient_vecMul (e : Fin n ⊕ Fin r ≃ Fin q) {ι : Type*} (v : E[q]) (Q : ι → E[q]) (j : ι) :
    ((fun a => v (e a)) ᵥ* (fun a i => Q i (e a) : Matrix (Fin n ⊕ Fin r) ι ℝ)) j = inner ℝ v (Q j) := by
  change (∑ a, v (e a) * Q j (e a)) = _
  rw [e.sum_comp (fun a => v a * Q j a)]
  simp [PiLp.inner_apply, mul_comm]

private theorem vecMul_basisJacobianRows_eq_zero_iff {e : Fin n ⊕ Fin r ≃ Fin q}
    {f : E[n] → E[q]} {x : E[n]} (v : E[q]) :
    (fun a => v (e a)) ᵥ* basisJacobianRows e f x = 0 ↔ ∀ w, inner ℝ v (fderiv ℝ f x w) = 0 := by
  let L : E[n] →L[ℝ] ℝ := ((innerSL ℝ) v).comp (fderiv ℝ f x)
  have hj (i : Fin n) : ((fun a => v (e a)) ᵥ* basisJacobianRows e f x) i = L (symbolCoordinateBasis n i) :=
    ambient_vecMul e v (fun j => fderiv ℝ f x (symbolCoordinateBasis n j)) i
  constructor
  · intro h
    have he : L.toLinearMap = 0 := (symbolCoordinateBasis n).ext fun i => (hj i).symm.trans (congrFun h i)
    exact fun w => LinearMap.congr_fun he w
  · intro h
    exact funext fun i => (hj i).trans (h _)

private theorem vecMul_basisHessianRows_of_normal {e : Fin n ⊕ Fin r ≃ Fin q}
    {f : E[n] → E[q]} {x : E[n]} (v : E[q]) (hν : ∀ w, inner ℝ v (fderiv ℝ f x w) = 0) :
    (fun a => v (e a)) ᵥ* basisHessianRows e f x = hessianCoordinateTable n (normalHessianPairing f x v) := by
  funext d
  rw [show ((fun a => v (e a)) ᵥ* basisHessianRows e f x) d =
    inner ℝ v (fderiv ℝ (fderiv ℝ f) x (symbolCoordinateBasis n d.out.1) (symbolCoordinateBasis n d.out.2)) from
    ambient_vecMul e v (fun t : Sym2 (Fin n) => fderiv ℝ (fderiv ℝ f) x (symbolCoordinateBasis n t.out.1) (symbolCoordinateBasis n t.out.2)) d]
  change _ = inner ℝ v (_ - _)
  rw [inner_sub_right, hν, sub_zero]

/-- The ordinary Hessian matrix sends conormal row vectors onto precisely the
intrinsic normal-Hessian space on independent entries. -/
theorem coordinateNormalHessianSpace_eq_conormal_image (e : Fin n ⊕ Fin r ≃ Fin q)
    {f : E[n] → E[q]} {x : E[n]} (hi : Function.Injective (fderiv ℝ f x)) :
    coordinateNormalHessianSpace f x =
      (LinearMap.ker (basisJacobianRows e f x).vecMulLinear).map (basisHessianRows e f x).vecMulLinear := by
  ext b
  constructor
  · rintro ⟨v,rfl⟩
    let N := canonicalNormalPart f x v
    have hν := canonicalNormalPart_normal hi v
    refine ⟨fun a => N (e a), (vecMul_basisJacobianRows_eq_zero_iff N).mpr hν, ?_⟩
    change (fun a => N (e a)) ᵥ* basisHessianRows e f x = hessianCoordinateTable n (normalHessianPairing f x v)
    rw [vecMul_basisHessianRows_of_normal N hν, normalHessianPairing_canonicalNormalPart hi v]
  · rintro ⟨z,hz,rfl⟩
    let v := (euclideanTuple q).symm (z ∘ e.symm)
    have he : (fun a => v (e a)) = z := by funext a; simp [v, euclideanTuple]
    have hν := (vecMul_basisJacobianRows_eq_zero_iff (e := e) (f := f) (x := x) v).mp (he ▸ hz)
    refine ⟨v, ?_⟩
    change hessianCoordinateTable n (normalHessianPairing f x v) = z ᵥ* basisHessianRows e f x
    rw [← vecMul_basisHessianRows_of_normal v hν, he]


private theorem basisJacobianRows_mulVec (e : Fin n ⊕ Fin r ≃ Fin q) (f : E[n] → E[q]) (x v : E[n]) :
    basisJacobianRows e f x *ᵥ euclideanTuple n v = fun a => fderiv ℝ f x v (e a) := by
  have hs : (∑ i, (euclideanTuple n v) i • symbolCoordinateBasis n i) = v := by
    apply (euclideanTuple n).injective
    rw [map_sum]
    ext j
    simp [symbolCoordinateBasis_apply, Pi.single_apply]
  have h := congrArg (fderiv ℝ f x) hs
  rw [map_sum] at h
  funext a
  have hc := congrArg (fun z : E[q] => (euclideanTuple q z) (e a)) h
  simpa [Matrix.mulVec, dotProduct, basisJacobianRows, euclideanTuple, mul_comm] using hc

/-- Nonvanishing of the selected true tangent minor makes the derivative injective. -/
theorem fderiv_injective_of_tangent_minor (e : Fin n ⊕ Fin r ≃ Fin q) {f : E[n] → E[q]} {x : E[n]}
    (hB : ((basisJacobianRows e f x).submatrix Sum.inl id).det ≠ 0) : Function.Injective (fderiv ℝ f x) := by
  intro v w h
  let B := (basisJacobianRows e f x).submatrix Sum.inl id
  have hM : basisJacobianRows e f x *ᵥ euclideanTuple n v = basisJacobianRows e f x *ᵥ euclideanTuple n w := by
    rw [basisJacobianRows_mulVec, basisJacobianRows_mulVec, h]
  have h0 : B *ᵥ euclideanTuple n v = B *ᵥ euclideanTuple n w := funext fun i => congrFun hM (Sum.inl i)
  apply (euclideanTuple n).injective
  have hh := congrArg (B⁻¹.mulVec) h0
  have hd : B.det ≠ 0 := hB
  simpa only [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hd),
    Matrix.one_mulVec] using hh

private theorem span_rows_mul {m l t : Type*} [Fintype m] [Fintype l] (R : Matrix m l ℝ) (A : Matrix l t ℝ) :
    Submodule.span ℝ (Set.range (R*A).row) = (LinearMap.range R.vecMulLinear).map A.vecMulLinear := by
  rw [← range_vecMulLinear]
  ext b
  constructor
  · rintro ⟨z,rfl⟩
    exact ⟨z ᵥ* R, ⟨z,rfl⟩, Matrix.vecMul_vecMul _ _ _⟩
  · rintro ⟨_,⟨z,rfl⟩,rfl⟩
    exact ⟨z, (Matrix.vecMul_vecMul _ _ _).symm⟩

/-- At a nonvanishing first-derivative pivot, the r evaluated polynomial rows
span exactly the intrinsic normal-Hessian space. -/
theorem span_eval_normalMinorHessianRows {f : E[n] → E[q]} {U : Set E[n]} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) {x : E[n]} (hx : x ∈ U)
    (hs : 2 ≤ s) (e : Fin n ⊕ Fin r ≃ Fin q)
    (hB : ((basisJacobianRows e f x).submatrix Sum.inl id).det ≠ 0) :
    Submodule.span ℝ (Set.range (evalMatrix (normalMinorHessianRows hs e)
      (Function.uncurry (rawEuclideanJet s f x))).row) = coordinateNormalHessianSpace f x := by
  rw [eval_normalMinorHessianRows hU hf hx, span_rows_mul, range_rowResidualNumerator_eq_conormal _ _ hB,
    coordinateNormalHessianSpace_eq_conormal_image e (fderiv_injective_of_tangent_minor e hB)]
  have he : Matrix.fromRows ((basisJacobianRows e f x).submatrix Sum.inl id) ((basisJacobianRows e f x).submatrix Sum.inr id) = basisJacobianRows e f x := by
    ext a i
    cases a <;> rfl
  rw [he]

/-- The raw Gram normal projector and any full conormal coordinate system have the
same row space, the annihilator of the raw Jacobian. -/
theorem range_normalProjector_eq_conormal (J : Matrix (Fin q) (Fin n) ℝ) (hJ : (Jᵀ * J).det ≠ 0) :
    LinearMap.range (normalProjector J).vecMulLinear = LinearMap.ker J.vecMulLinear := by
  ext z
  constructor
  · rintro ⟨a,rfl⟩
    change (a ᵥ* normalProjector J) ᵥ* J = 0
    rw [Matrix.vecMul_vecMul, normalProjector_mul_jacobian J hJ, Matrix.vecMul_zero]
  · intro hz
    change z ᵥ* J = 0 at hz
    refine ⟨z,?_⟩
    change z ᵥ* (1 - J * (Jᵀ * J)⁻¹ * Jᵀ) = z
    rw [Matrix.vecMul_sub, Matrix.vecMul_one, ← Matrix.vecMul_vecMul, ← Matrix.vecMul_vecMul, hz,
      Matrix.zero_vecMul, Matrix.zero_vecMul, sub_zero]

/-- Target-by-unordered-pair ordinary Hessian matrix of the primary raw-coordinate function. -/
def primarySecondRows (F : (Fin n → ℝ) → Fin q → ℝ) (y : Fin n → ℝ) : Matrix (Fin q) (Sym2 (Fin n)) ℝ :=
  fun a d => secondDerivativeVector F y d.out.1 d.out.2 a

/-- The primary Gram-projector component span is the image of the same ordinary
Hessian matrix on the conormal row kernel. -/
theorem componentHessianSpan_eq_conormal_image {F : (Fin n → ℝ) → Fin q → ℝ} {V : Set (Fin n → ℝ)}
    (hV : IsOpen V) (hF : ContDiffOn ℝ ∞ F V) {y : Fin n → ℝ} (hy : y ∈ V)
    (hJ : ((coordinateJacobian F y)ᵀ * coordinateJacobian F y).det ≠ 0) :
    componentHessianSpan F y =
      (LinearMap.ker (coordinateJacobian F y).vecMulLinear).map (primarySecondRows F y).vecMulLinear := by
  let J := coordinateJacobian F y
  have he : (fun a => scalarResidual F (fun z => F z a) y) = (normalProjector J * primarySecondRows F y).row := by
    funext a d
    have hh := componentResidual_eq_normalProjector hV hy hF a d.out.1 d.out.2
    rwa [d.mk_fst_out_snd_out] at hh
  change Submodule.span ℝ (Set.range (fun a => scalarResidual F (fun z => F z a) y)) = _
  rw [he, span_rows_mul, range_normalProjector_eq_conormal _ hJ]


private theorem primary_basisWord_eq_partials {F : (Fin n → ℝ) → Fin q → ℝ} {V : Set (Fin n → ℝ)}
    (hV : IsOpen V) (hF : ContDiffOn ℝ ∞ F V) {y : Fin n → ℝ} (hy : y ∈ V)
    (a : Fin q) (k : Fin (s+1)) (w : Fin k.val → Fin n) :
    jetAt s F y a (indexOfBasisWord k w) = coordinatePartials (fun z => F z a) (List.ofFn w) y := by
  obtain ⟨G,hG,he⟩ := exists_global_smooth_germ_of_contDiffOn hV hF hy
  have hcomp : (fun z => F z a) =ᶠ[𝓝 y] (fun z => G z a) := he.mono fun _ hz => congrFun hz a
  change smoothCoordinate (fun z => F z a) y _ = _
  rw [smoothCoordinate_congr hcomp, (coordinatePartials_eventuallyEq hcomp _).eq_of_nhds]
  exact (coordinatePartials_eq_jetAt hG a _ _ (indexOfBasisWord k w).property).symm

private theorem basisRows_eq_primary {f : E[n] → E[q]} {U : Set E[n]} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) {x : E[n]} (hx : x ∈ U) (e : Fin n ⊕ Fin r ≃ Fin q) :
    let F := euclideanTuple q ∘ f ∘ (euclideanTuple n).symm
    let y := euclideanTuple n x
    basisJacobianRows e f x = (coordinateJacobian F y).submatrix e id ∧
      basisHessianRows e f x = (primarySecondRows F y).submatrix e id := by
  let c := euclideanTuple n
  let V := c.symm ⁻¹' U
  let F := euclideanTuple q ∘ f ∘ c.symm
  have hV : IsOpen V := hU.preimage c.symm.continuous
  have hv : c x ∈ V := by simpa [V]
  have hF : ContDiffOn ℝ ∞ F V :=
    (hf.comp c.symm.contDiff.contDiffOn (fun _ hy => hy)).continuousLinearMap_comp (euclideanTuple q).toContinuousLinearMap
  let hs : 2 ≤ 2 := le_rfl
  constructor
  · ext a i
    change (fderiv ℝ f x (symbolCoordinateBasis n i)) (e a) = coordDeriv i (fun y => F y (e a)) (c x)
    rw [← eval_normalMinorFirst hU hf hx hs e a i]
    change eval _ (X _) = _
    rw [eval_X]
    change jetAt 2 F (c x) (e a) (GenericRigidity.Local.rowIndex hs (.inl i)) = _
    rw [first_index, primary_basisWord_eq_partials hV hF hv]
    simp [List.ofFn_succ, coordinatePartials, coordDeriv]
  · ext a d
    let i := d.out.1
    let j := d.out.2
    change (fderiv ℝ (fderiv ℝ f) x (symbolCoordinateBasis n i) (symbolCoordinateBasis n j)) (e a) =
      secondDerivativeVector F (c x) i j (e a)
    rw [← eval_normalMinorSecond hU hf hx hs e a i j]
    change eval _ (X _) = _
    rw [eval_X]
    change jetAt 2 F (c x) (e a) (GenericRigidity.Local.rowIndex hs (.inr s(i,j))) = _
    rw [second_index, primary_basisWord_eq_partials hV hF hv]
    simp [List.ofFn_succ, coordinatePartials, secondDerivativeVector, coordDeriv]

private theorem conormal_image_reindex {m t u w : Type*} [Fintype m] [Fintype w]
    (J : Matrix m t ℝ) (A : Matrix m u ℝ) (e : w ≃ m) :
    (LinearMap.ker (J.submatrix e id).vecMulLinear).map (A.submatrix e id).vecMulLinear =
      (LinearMap.ker J.vecMulLinear).map A.vecMulLinear := by
  ext b
  constructor
  · rintro ⟨z,hz,rfl⟩
    refine ⟨z ∘ e.symm,?_,?_⟩
    · change z ᵥ* J.submatrix e id = 0 at hz
      rw [Matrix.submatrix_vecMul_equiv] at hz
      exact hz
    · exact (Matrix.submatrix_vecMul_equiv A z e id).symm
  · rintro ⟨z,hz,rfl⟩
    refine ⟨z ∘ e,?_,?_⟩
    · change (z ∘ e) ᵥ* J.submatrix e id = 0
      simpa only [Matrix.submatrix_vecMul_equiv, Function.comp_assoc, Equiv.self_comp_symm, Function.comp_id]
        using (show z ᵥ* J = 0 from hz)
    · change (z ∘ e) ᵥ* A.submatrix e id = z ᵥ* A
      rw [Matrix.submatrix_vecMul_equiv]
      simp [Function.comp_assoc]

private theorem gram_det_of_target_minor (J : Matrix (Fin q) (Fin n) ℝ)
    (e : Fin n ⊕ Fin r ≃ Fin q) (hB : ((J.submatrix e id).submatrix Sum.inl id).det ≠ 0) :
    (Jᵀ * J).det ≠ 0 := by
  let B := (J.submatrix e id).submatrix Sum.inl id
  have hd : B.det ≠ 0 := hB
  have hker : LinearMap.ker (Jᵀ * J).mulVecLin = ⊥ := by
    rw [Matrix.ker_mulVecLin_transpose_mul_self, LinearMap.ker_eq_bot]
    intro a b hab
    have h : B *ᵥ a = B *ᵥ b := funext fun i => congrFun hab (e (.inl i))
    have hh := congrArg (B⁻¹.mulVec) h
    simpa only [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hd), Matrix.one_mulVec] using hh
  exact isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det _).mp
    (Matrix.mulVec_injective_iff_isUnit.mp (LinearMap.ker_eq_bot.mp hker)))

/-- The intrinsic Euclidean Hessian space and the primary Gram-projector space
agree on the actual raw-coordinate germ of the same map at a selected tangent minor. -/
theorem coordinateNormalHessianSpace_eq_componentHessianSpan {f : E[n] → E[q]} {U : Set E[n]}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) {x : E[n]} (hx : x ∈ U)
    (e : Fin n ⊕ Fin r ≃ Fin q) (hB : ((basisJacobianRows e f x).submatrix Sum.inl id).det ≠ 0) :
    coordinateNormalHessianSpace f x =
      componentHessianSpan (euclideanTuple q ∘ f ∘ (euclideanTuple n).symm) (euclideanTuple n x) := by
  let c := euclideanTuple n
  let V := c.symm ⁻¹' U
  let F := euclideanTuple q ∘ f ∘ c.symm
  have hV : IsOpen V := hU.preimage c.symm.continuous
  have hv : c x ∈ V := by simpa [V]
  have hF : ContDiffOn ℝ ∞ F V :=
    (hf.comp c.symm.contDiff.contDiffOn (fun _ hy => hy)).continuousLinearMap_comp (euclideanTuple q).toContinuousLinearMap
  obtain ⟨hJ,hA⟩ := basisRows_eq_primary hU hf hx e
  have hdet := gram_det_of_target_minor (coordinateJacobian F (c x)) e (hJ ▸ hB)
  rw [coordinateNormalHessianSpace_eq_conormal_image e (fderiv_injective_of_tangent_minor e hB),
    componentHessianSpan_eq_conormal_image hV hF hv hdet, hJ, hA]
  apply conormal_image_reindex

/-- Selected-minor polynomial rows span the primary Gram-normal component residuals. -/
theorem span_eval_normalMinorHessianRows_eq_componentHessianSpan {f : E[n] → E[q]} {U : Set E[n]}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) {x : E[n]} (hx : x ∈ U)
    (hs : 2 ≤ s) (e : Fin n ⊕ Fin r ≃ Fin q) (hB : ((basisJacobianRows e f x).submatrix Sum.inl id).det ≠ 0) :
    Submodule.span ℝ (Set.range (evalMatrix (normalMinorHessianRows hs e)
      (Function.uncurry (rawEuclideanJet s f x))).row) =
      componentHessianSpan (euclideanTuple q ∘ f ∘ (euclideanTuple n).symm) (euclideanTuple n x) := by
  rw [span_eval_normalMinorHessianRows hU hf hx hs e hB]
  exact coordinateNormalHessianSpace_eq_componentHessianSpan hU hf hx e hB


/-- The selected tangent chart is itself a principal open in the ordinary target jet variables. -/
def normalMinorTangentDet (hs : 2 ≤ s) (e : Fin n ⊕ Fin r ≃ Fin q) :
    MvPolynomial (JetVariable n q s) ℝ :=
  ((normalMinorFirst hs e).submatrix Sum.inl id).det

theorem eval_normalMinorTangentDet {f : E[n] → E[q]} {U : Set E[n]} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) {x : E[n]} (hx : x ∈ U) (hs : 2 ≤ s) (e : Fin n ⊕ Fin r ≃ Fin q) :
    eval (Function.uncurry (rawEuclideanJet s f x)) (normalMinorTangentDet hs e) =
      ((basisJacobianRows e f x).submatrix Sum.inl id).det := by
  let φ := eval (Function.uncurry (rawEuclideanJet s f x))
  change φ ((normalMinorFirst hs e).submatrix Sum.inl id).det = _
  rw [φ.map_det]
  congr 1
  ext i j
  exact eval_normalMinorFirst hU hf hx hs e (.inl i) j

/-- Ordinary jet evaluation alone gives this conormal chart and its common intrinsic/Gram span. -/
theorem normalMinorHessianRows_spans_of_jet {f : E[n] → E[q]} {U : Set E[n]} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) {x : E[n]} (hx : x ∈ U) (hs : 2 ≤ s) (e : Fin n ⊕ Fin r ≃ Fin q)
    (hB : eval (Function.uncurry (rawEuclideanJet s f x)) (normalMinorTangentDet hs e) ≠ 0) :
    let H := Submodule.span ℝ (Set.range (evalMatrix (normalMinorHessianRows hs e)
      (Function.uncurry (rawEuclideanJet s f x))).row)
    Function.Injective (fderiv ℝ f x) ∧ H = coordinateNormalHessianSpace f x ∧ H =
      componentHessianSpan (euclideanTuple q ∘ f ∘ (euclideanTuple n).symm) (euclideanTuple n x) := by
  rw [eval_normalMinorTangentDet hU hf hx] at hB
  exact ⟨fderiv_injective_of_tangent_minor e hB, span_eval_normalMinorHessianRows hU hf hx hs e hB,
    span_eval_normalMinorHessianRows_eq_componentHessianSpan hU hf hx hs e hB⟩

/-- For a genuine graph with the horizontal coordinates equal to the chart variables,
the selected determinant is one and its polynomial tensor rows are the vertical Hessians. -/
theorem eval_normalMinorRows_of_horizontal_graph {f : E[n] → E[q]} {U : Set E[n]} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) {x : E[n]} (hx : x ∈ U) (hs : 2 ≤ s) (e : Fin n ⊕ Fin r ≃ Fin q)
    (hhor : ∀ y ∈ U, ∀ i, f y (e (.inl i)) = y i) :
    eval (Function.uncurry (rawEuclideanJet s f x)) (normalMinorTangentDet hs e) = 1 ∧
      evalMatrix (normalMinorHessianRows hs e) (Function.uncurry (rawEuclideanJet s f x)) =
        (basisHessianRows e f x).submatrix Sum.inr id := by
  let c := euclideanTuple n
  let F := euclideanTuple q ∘ f ∘ c.symm
  let V := c.symm ⁻¹' U
  have hV : IsOpen V := hU.preimage c.symm.continuous
  have hv : c x ∈ V := by simpa [V]
  have hproj (i : Fin n) : (fun y => F y (e (.inl i))) =ᶠ[𝓝 (c x)]
      (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin n => ℝ) i : (Fin n → ℝ) → ℝ) := by
    filter_upwards [hV.mem_nhds hv] with y hy
    exact hhor (c.symm y) hy i
  obtain ⟨hJ,hA⟩ := basisRows_eq_primary hU hf hx e
  have hB : (basisJacobianRows e f x).submatrix Sum.inl id = 1 := by
    rw [hJ]
    ext i j
    change fderiv ℝ (fun y => F y (e (.inl i))) (c x) (Pi.single j 1) = _
    rw [(hproj i).fderiv_eq, ContinuousLinearMap.fderiv]
    by_cases h : i = j <;> simp [Matrix.one_apply, h]
  have hA0 : (basisHessianRows e f x).submatrix Sum.inl id = 0 := by
    rw [hA]
    ext i d
    have h := (coordinatePartials_eventuallyEq (hproj i) [d.out.1,d.out.2]).eq_of_nhds
    change coordinatePartials (fun y => F y (e (.inl i))) [d.out.1,d.out.2] (c x) = _
    rw [h]
    simp [coordinatePartials, ContinuousLinearMap.fderiv]
  let A := basisHessianRows e f x
  have heA : Matrix.fromRows (A.submatrix Sum.inl id) (A.submatrix Sum.inr id) = A := by
    ext i j
    cases i <;> rfl
  refine ⟨by rw [eval_normalMinorTangentDet hU hf hx, hB, Matrix.det_one], ?_⟩
  rw [eval_normalMinorHessianRows hU hf hx, hB]
  change rowResidualNumerator 1 _ * A = _
  conv_lhs => rhs; rw [← heA]
  rw [rowResidualNumerator, Matrix.fromCols_mul_fromRows, show A.submatrix Sum.inl id = 0 from hA0]
  simp [A]

end GenericRigidity.LocalRigidity
