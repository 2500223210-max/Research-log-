module

public import GenericRigidity.Local.CommonSymbolRecovery
public import GenericRigidity.Local.JetElimination
public import GenericRigidity.Local.RowElimination
public import GenericRigidity.Jets.LocalSmoothJet

/-! # The eliminated scalar equations of a smooth metric comparison -/

@[expose] public noncomputable section

open GenericRigidity.Jets Set Filter Module Matrix MvPolynomial
open scoped ContDiff Topology

namespace GenericRigidity.LocalRigidity

local notation "E[" n "]" => EuclideanSpace ℝ (Fin n)
variable {n q s K : ℕ}

/-- The actual ordinary target coordinate jet in raw primary coordinates. -/
def rawEuclideanJet (s : ℕ) (f : E[n] → E[q]) (x : E[n]) : OrdinaryJet n q s :=
  jetAt s (euclideanTuple q ∘ f ∘ (euclideanTuple n).symm) (euclideanTuple n x)

private theorem smoothCoordinate_eq_iterated_on {f : (Fin n → ℝ) → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) {x : Fin n → ℝ} (hx : x ∈ U) (α : MultiIndex n) :
    smoothCoordinate f x α = iteratedFDeriv ℝ α.toMultiset.toList.length f x (wordDirections α.toMultiset.toList) := by
  obtain ⟨g,hg,he⟩ := exists_contDiff_eventuallyEq_of_contDiffOn hU hx hf
  rw [← smoothCoordinate_congr he, smoothCoordinate, coordinatePartials_eq_iteratedFDeriv hg,
    (he.iteratedFDeriv ℝ _).eq_of_nhds]

/-- Recover each raw jet coordinate by an actual iterated derivative of the Euclidean
map, including the correct multiset word and its source and target norm conversions. -/
theorem rawEuclideanJet_apply {f : E[n] → E[q]} {U : Set E[n]} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) {x : E[n]} (hx : x ∈ U) (a : Fin q) (α : JetIndex n s) :
    rawEuclideanJet s f x a α = (euclideanTuple q (iteratedFDeriv ℝ α.val.toMultiset.toList.length f x
      (fun i => (euclideanTuple n).symm (wordDirections α.val.toMultiset.toList i)))) a := by
  let c := euclideanTuple n
  let p : E[q] →L[ℝ] ℝ := (ContinuousLinearMap.proj (R := ℝ) a).comp (euclideanTuple q).toContinuousLinearMap
  let l := α.val.toMultiset.toList
  let V := c.symm ⁻¹' U
  have hV : IsOpen V := hU.preimage c.symm.continuous
  have hv : c x ∈ V := by simpa [V]
  have hfc : ContDiffOn ℝ ∞ (f ∘ c.symm) V :=
    hf.comp c.symm.contDiff.contDiffOn fun _ hy => hy
  have hpc : ContDiffOn ℝ ∞ (p ∘ (f ∘ c.symm)) V := hfc.continuousLinearMap_comp p
  change smoothCoordinate (p ∘ (f ∘ c.symm)) (c x) α.val = _
  rw [smoothCoordinate_eq_iterated_on hV hpc hv, p.iteratedFDeriv_comp_left (i := l.length)
    (hfc.contDiffAt (hV.mem_nhds hv)) (by simp)]
  have hright := c.symm.iteratedFDerivWithin_comp_right f (s := univ) uniqueDiffOn_univ
    (x := c x) (mem_univ _) l.length
  have he := congrArg (fun M => M (wordDirections l)) hright
  change p (iteratedFDeriv ℝ l.length (f ∘ c.symm) (c x) (wordDirections l)) = _
  apply congrArg p
  simpa [iteratedFDerivWithin_univ] using he

private theorem component_single_eq (g : E[n] → E[q]) (a : Fin q) :
    ambientComponent g (EuclideanSpace.single a 1) = fun y => (euclideanTuple q (g y)) a := by
  funext y
  simp [ambientComponent, EuclideanSpace.inner_single_right, euclideanTuple]

private theorem coefficient_evaluation (L : E[q] →L[ℝ] ℝ) (z : E[q]) :
    (∑ i, (euclideanTuple q z) i * L (symbolCoordinateBasis q i)) = L z := by
  have hs : ∑ i, (euclideanTuple q z) i • symbolCoordinateBasis q i = z := by
    apply (euclideanTuple q).injective
    rw [map_sum]
    ext j
    simp [symbolCoordinateBasis_apply, Pi.single_apply]
  rw [← congrArg L hs, map_sum]
  simp

private theorem rowWord_length {n s : ℕ} (hs : 2 ≤ s) (r : GenericRigidity.Local.DerivativeRow n) :
    1 ≤ (GenericRigidity.Local.rowIndex hs r).val.toMultiset.toList.length ∧
      (GenericRigidity.Local.rowIndex hs r).val.toMultiset.toList.length ≤ 2 := by
  change 1 ≤ (GenericRigidity.Local.rowExponent r).toMultiset.toList.length ∧ _
  cases r with
  | inl i => simp [GenericRigidity.Local.rowIndex, GenericRigidity.Local.rowExponent]
  | inr d =>
    induction d using Sym2.inductionOn with
    | _ i j => simp [GenericRigidity.Local.rowIndex, GenericRigidity.Local.rowExponent]

/-- Ordinary affine matching through order two implies simultaneous matching of
every primary first/unordered-second derivative row of a component. -/
theorem derivativeColumn_mem_range_of_affine_two_jet
    {f g : E[n] → E[q]} {U : Set E[n]} (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U)
    (hg : ContDiffOn ℝ ∞ g U) {x : E[n]} (hx : x ∈ U) (a : Fin q) (hs : 2 ≤ s)
    (hmatch : ∃ L : E[q] →L[ℝ] ℝ, ∃ e : ℝ, ∀ j : ℕ, j ≤ 2 → ∀ w : Fin j → E[n],
      iteratedFDeriv ℝ j (ambientComponent g (EuclideanSpace.single a 1)) x w =
        iteratedFDeriv ℝ j (fun y => L (f y) + e) x w) :
    GenericRigidity.Local.derivativeColumn hs (rawEuclideanJet s g x a) ∈
      Set.range (GenericRigidity.Local.derivativeMatrix hs (rawEuclideanJet s f x)).mulVec := by
  obtain ⟨L,e,hL⟩ := hmatch
  refine ⟨fun j => L (symbolCoordinateBasis q j), ?_⟩
  funext r
  let α := GenericRigidity.Local.rowIndex hs r
  let l := α.val.toMultiset.toList
  let w := fun i => (euclideanTuple n).symm (wordDirections l i)
  have hj := rowWord_length hs r
  have hlen : 1 ≤ l.length ∧ l.length ≤ 2 := hj
  have hval := hL l.length hlen.2 w
  rw [Globalization.iteratedFDeriv_eq_of_eventuallyEq_affine L e (by omega : l.length ≠ 0)
    ((hf.contDiffAt (hU.mem_nhds hx)).of_le (by simp)) (Filter.EventuallyEq.rfl)] at hval
  let p : E[q] →L[ℝ] ℝ := (ContinuousLinearMap.proj (R := ℝ) a).comp (euclideanTuple q).toContinuousLinearMap
  rw [component_single_eq] at hval
  change iteratedFDeriv ℝ l.length (p ∘ g) x w = L (iteratedFDeriv ℝ l.length f x w) at hval
  rw [p.iteratedFDeriv_comp_left (hg.contDiffAt (hU.mem_nhds hx)) (by simp)] at hval
  change (∑ j, rawEuclideanJet s f x j α * L (symbolCoordinateBasis q j)) = rawEuclideanJet s g x a α
  simp_rw [rawEuclideanJet_apply hU hf hx, rawEuclideanJet_apply hU hg hx]
  exact (coefficient_evaluation L _).trans hval.symm


/-- For any ordering of pivot and remaining rows, the adjugate residual numerator
annihilates every vector represented by the actual derivative matrix. -/
theorem reordered_rowResidualNumerator_mulVec_eq_zero {t ρ : Type*} [Fintype t] [DecidableEq t]
    (e : Fin q ⊕ t → ρ) (M : Matrix ρ (Fin q) ℝ) (y : ρ → ℝ)
    (hy : y ∈ Set.range M.mulVec) :
    rowResidualNumerator (M.submatrix (e ∘ Sum.inl) id) (M.submatrix (e ∘ Sum.inr) id) *ᵥ (y ∘ e) = 0 := by
  obtain ⟨a,rfl⟩ := hy
  let B := M.submatrix (e ∘ Sum.inl) id
  let C := M.submatrix (e ∘ Sum.inr) id
  have hre : (M *ᵥ a) ∘ e = Matrix.fromRows B C *ᵥ a := by
    funext r
    cases r <;> rfl
  rw [hre, Matrix.mulVec_mulVec]
  change (Matrix.fromCols (-(C * B.adjugate)) (B.det • (1 : Matrix t t ℝ)) *
    Matrix.fromRows B C) *ᵥ a = 0
  rw [Matrix.fromCols_mul_fromRows, Matrix.neg_mul, Matrix.mul_assoc, Matrix.adjugate_mul,
    Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul, Matrix.one_mul, neg_add_cancel,
    Matrix.zero_mulVec]

variable {f g : E[n] → E[q]} {U : Set E[n]} {P : MvPolynomial (MetricVariable n K) ℝ}
variable (hP : aeval (metricJetFamily q K) P = 0)
  (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
  (hi : ∀ y ∈ U, Function.Injective (fderiv ℝ f y))
  (hm : ∀ a b, EqOn (coordinateGram f a b) (coordinateGram g a b) U)
  (htop : ∀ x ∈ U, ∃ d : Sym2 (Fin n), ∃ α : JetIndex n K, order α.val = K ∧
    eval (euclideanMetricJet K f x) (pderiv (d,α) P) ≠ 0)
  (hpencil : ∀ x ∈ U, HasSeparatingHessianPencils f x) (hs : 2 ≤ s)

include hP hU hf hg hi hm htop hpencil in
/-- Each component's derivative column is in the range of the true primary matrix
at every point of a smooth common-symbol patch. -/
theorem derivativeColumn_mem_range_of_common_symbol_on :
    ∀ x ∈ U, ∀ a : Fin q, GenericRigidity.Local.derivativeColumn hs (rawEuclideanJet s g x a) ∈
      Set.range (GenericRigidity.Local.derivativeMatrix hs (rawEuclideanJet s f x)).mulVec := by
  intro x hx a
  obtain ⟨d,α,hα,hne⟩ := htop x hx
  exact derivativeColumn_mem_range_of_affine_two_jet hU hf hg hx a hs
    (exists_affine_two_jet_of_common_symbol hP hU hf hg hi hm hx d α hα hne
      (hpencil x hx) (EuclideanSpace.single a 1))

include hP hU hf hg hi hm htop hpencil in
/-- The normalized primary scalar differential equations vanish throughout a nonsingular pivot patch. -/
theorem eliminatedJet_eq_zero_of_common_symbol_on
    (I : Fin q ↪ GenericRigidity.Local.DerivativeRow n)
    (hI : ∀ x ∈ U, ((GenericRigidity.Local.derivativeMatrix hs (rawEuclideanJet s f x)).submatrix I id).det ≠ 0) :
    ∀ x ∈ U, ∀ a : Fin q, GenericRigidity.Local.eliminatedJet hs I (rawEuclideanJet s f x)
      (rawEuclideanJet s g x a) = 0 := by
  intro x hx a
  exact (GenericRigidity.Local.rowResidual_eq_zero_iff _ _ _ (hI x hx)).mpr
    (derivativeColumn_mem_range_of_common_symbol_on hP hU hf hg hi hm htop hpencil hs x hx a)

include hP hU hf hg hi hm htop hpencil in
/-- The concrete determinant-cleared scalar equations vanish throughout the same patch;
their polynomial expression needs no invertibility of the selected rows. -/
theorem rowResidualNumerator_eq_zero_of_common_symbol_on {t : Type*} [Fintype t] [DecidableEq t]
    (e : Fin q ⊕ t → GenericRigidity.Local.DerivativeRow n) :
    ∀ x ∈ U, ∀ a : Fin q,
      let M := GenericRigidity.Local.derivativeMatrix hs (rawEuclideanJet s f x)
      rowResidualNumerator (M.submatrix (e ∘ Sum.inl) id) (M.submatrix (e ∘ Sum.inr) id) *ᵥ
        (GenericRigidity.Local.derivativeColumn hs (rawEuclideanJet s g x a) ∘ e) = 0 := by
  intro x hx a
  exact reordered_rowResidualNumerator_mulVec_eq_zero e _ _
    (derivativeColumn_mem_range_of_common_symbol_on hP hU hf hg hi hm htop hpencil hs x hx a)


include hP hU hf hg hi hm htop hpencil in
/-- In raw tuple coordinates the eliminated differential equations are identically
zero on the open preimage patch, as required for differentiating the residual. -/
theorem eqOn_raw_eliminatedJet_zero_of_common_symbol
    (I : Fin q ↪ GenericRigidity.Local.DerivativeRow n)
    (hI : ∀ x ∈ U, ((GenericRigidity.Local.derivativeMatrix hs (rawEuclideanJet s f x)).submatrix I id).det ≠ 0)
    (a : Fin q) :
    EqOn (fun y => GenericRigidity.Local.eliminatedJet hs I
      (jetAt s (euclideanTuple q ∘ f ∘ (euclideanTuple n).symm) y)
      (jetAt s (euclideanTuple q ∘ g ∘ (euclideanTuple n).symm) y a))
      0 ((euclideanTuple n).symm ⁻¹' U) := by
  intro y hy
  simpa only [rawEuclideanJet, ContinuousLinearEquiv.apply_symm_apply, Pi.zero_apply] using
    eliminatedJet_eq_zero_of_common_symbol_on hP hU hf hg hi hm htop hpencil hs I hI
      ((euclideanTuple n).symm y) hy a

end GenericRigidity.LocalRigidity
