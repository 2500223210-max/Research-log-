module

public import GenericRigidity.Local.SymmetricSymbol
public import GenericRigidity.Local.SymbolKernel
public import GenericRigidity.Local.NormalHessianSpace

/-! # Recovering comparison two-jets from the common metric symbol -/

@[expose] public noncomputable section

open GenericRigidity.Jets Set Module MvPolynomial
open scoped Topology ContDiff

namespace GenericRigidity.LocalRigidity

local notation "E[" n "]" => EuclideanSpace ℝ (Fin n)
variable {n q K : ℕ}

/-- The coordinate basis in the Euclidean norm used for the actual variations. -/
def symbolCoordinateBasis (n : ℕ) : Basis (Fin n) ℝ E[n] :=
  (Pi.basisFun ℝ (Fin n)).map (euclideanTuple n).symm.toLinearEquiv

theorem symbolCoordinateBasis_apply (i : Fin n) :
    symbolCoordinateBasis n i = (euclideanTuple n).symm (Pi.single i 1) := by
  simp [symbolCoordinateBasis, Pi.basisFun_apply]

/-- Evaluate a two-variable function on one representative of each symmetric basis pair. -/
def hessianCoordinateTable (n : ℕ) : (E[n] → E[n] → ℝ) →ₗ[ℝ] (Sym2 (Fin n) → ℝ) where
  toFun S d := S (symbolCoordinateBasis n d.out.1) (symbolCoordinateBasis n d.out.2)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

private theorem table_mk_of_symmetric {S : E[n] → E[n] → ℝ}
    (hs : ∀ a b, S a b = S b a) (i j : Fin n) :
    hessianCoordinateTable n S s(i,j) = S (symbolCoordinateBasis n i) (symbolCoordinateBasis n j) := by
  rcases Sym2.eq_iff.mp (Sym2.mk_fst_out_snd_out s(i,j)) with ⟨h₁,h₂⟩ | ⟨h₁,h₂⟩
  · simp [hessianCoordinateTable, h₁, h₂]
  · simpa [hessianCoordinateTable, h₁, h₂] using hs (symbolCoordinateBasis n j) (symbolCoordinateBasis n i)

/-- Symmetric bilinear forms on the chart are determined by their independent entries. -/
theorem symmetric_bilinear_eq_of_hessianCoordinateTable
    (L M : E[n] →ₗ[ℝ] E[n] →ₗ[ℝ] ℝ)
    (hL : ∀ a b, L a b = L b a) (hM : ∀ a b, M a b = M b a)
    (h : hessianCoordinateTable n (fun a b => L a b) = hessianCoordinateTable n (fun a b => M a b)) :
    L = M := by
  apply (symbolCoordinateBasis n).ext
  intro i
  apply (symbolCoordinateBasis n).ext
  intro j
  exact (table_mk_of_symmetric hL i j).symm.trans ((congrFun h s(i,j)).trans (table_mk_of_symmetric hM i j))

/-- The covariant Hessian is bilinear in the two ordinary tangent directions. -/
def scalarCovariantHessianBilinear (f : E[n] → E[q]) (u : E[n] → ℝ) (x : E[n]) :
    E[n] →ₗ[ℝ] E[n] →ₗ[ℝ] ℝ :=
  LinearMap.mk₂ ℝ (scalarCovariantHessian f u x)
    (by intros; simp [scalarCovariantHessian, coordinateTangentCorrection]; abel)
    (by intros; simp [scalarCovariantHessian, coordinateTangentCorrection, mul_sub])
    (by intros; simp [scalarCovariantHessian, coordinateTangentCorrection]; abel)
    (by intros; simp [scalarCovariantHessian, coordinateTangentCorrection, mul_sub])

theorem scalarCovariantHessian_symmetric {f : E[n] → E[q]} {u : E[n] → ℝ} {x : E[n]}
    (hf : ContDiffAt ℝ 2 f x) (hu : ContDiffAt ℝ 2 u x) (a b : E[n]) :
    scalarCovariantHessian f u x a b = scalarCovariantHessian f u x b a := by
  unfold scalarCovariantHessian coordinateTangentCorrection
  rw [hu.isSymmSndFDerivAt (by simp) a b, hf.isSymmSndFDerivAt (by simp) a b]

/-- The actual normal-Hessian space in the independent coordinate entries. -/
def coordinateNormalHessianSpace (f : E[n] → E[q]) (x : E[n]) : Submodule ℝ (Sym2 (Fin n) → ℝ) :=
  LinearMap.range ((hessianCoordinateTable n).comp (normalHessianPairing f x))

/-- The linear map in the second covector of the unnormalized symmetric product. -/
def coordinateHessianPencilMap (ξ : Fin n → ℝ) : (Fin n → ℝ) →ₗ[ℝ] (Sym2 (Fin n) → ℝ) where
  toFun := symCovectors ξ
  map_add' η ζ := by
    funext d
    induction d using Sym2.inductionOn with
    | _ i j => simp [symCovectors]; ring
  map_smul' t η := by
    funext d
    induction d using Sym2.inductionOn with
    | _ i j => simp [symCovectors]; ring

/-- Concrete polynomial rank and separation conditions on the pencils of the actual Hessian space. -/
def HasSeparatingHessianPencils (f : E[n] → E[q]) (x : E[n]) : Prop :=
  let H := coordinateNormalHessianSpace f x
  let pencil := fun ξ => H ⊔ LinearMap.range (coordinateHessianPencilMap ξ)
  ∃ p : MvPolynomial (Fin n) ℝ, p ≠ 0 ∧
    (∀ ξ, eval ξ p ≠ 0 → finrank ℝ (pencil ξ) + 1 = finrank ℝ (Sym2 (Fin n) → ℝ)) ∧
    ∃ Δ : (Sym2 (Fin n) → ℝ) → MvPolynomial (Fin n) ℝ,
      (∀ b, Δ b = 0 → b ∈ H) ∧ ∀ ξ b, b ∈ pencil ξ → eval ξ (Δ b) = 0

private def liftSymbolCovector (ξ : Fin n → ℝ) : E[n] →L[ℝ] ℝ :=
  ((symbolCoordinateBasis n).constr ℝ ξ).toContinuousLinearMap

private theorem liftSymbolCovector_apply (ξ : Fin n → ℝ) (i : Fin n) :
    liftSymbolCovector ξ ((euclideanTuple n).symm (Pi.single i 1)) = ξ i := by
  rw [← symbolCoordinateBasis_apply]
  exact (symbolCoordinateBasis n).constr_basis ℝ ξ i

private theorem symbol_eq_on_table (P : MvPolynomial (MetricVariable n K) ℝ)
    (m : MetricVariable n K → ℝ) (ξ : Fin n → ℝ) (S : E[n] → E[n] → ℝ) :
    polynomialMetricSymbol P m (liftSymbolCovector ξ) S =
      symmetricMetricSymbol P m ξ (hessianCoordinateTable n S) := by
  rw [polynomialMetricSymbol_eq_symmetricMetricSymbol]
  simp [liftSymbolCovector_apply, hessianCoordinateTable, symbolCoordinateBasis_apply]

private theorem table_symmetric_product (ξ η : Fin n → ℝ) :
    hessianCoordinateTable n (fun a b => liftSymbolCovector ξ a * liftSymbolCovector η b +
      liftSymbolCovector ξ b * liftSymbolCovector η a) = coordinateHessianPencilMap ξ η := by
  funext d
  change _ = symCovectors ξ η d
  conv_rhs => rw [← d.mk_fst_out_snd_out]
  simp [symCovectors, hessianCoordinateTable, symbolCoordinateBasis_apply, liftSymbolCovector_apply, mul_comm]

variable {f g : E[n] → E[q]} {U : Set E[n]} {x : E[n]}
  {P : MvPolynomial (MetricVariable n K) ℝ}

/-- The comparison component's Hessian belongs to the actual finite normal-Hessian table range. -/
theorem mem_coordinateNormalHessianSpace_of_common_symbol
    (hP : aeval (metricJetFamily q K) P = 0)
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
    (hi : ∀ y ∈ U, Function.Injective (fderiv ℝ f y))
    (hm : ∀ a b, EqOn (coordinateGram f a b) (coordinateGram g a b) U) (hx : x ∈ U)
    (d : Sym2 (Fin n)) (α : JetIndex n K) (hα : order α.val = K)
    (hne : eval (euclideanMetricJet K f x) (pderiv (d,α) P) ≠ 0)
    (hpencil : HasSeparatingHessianPencils f x) (v : E[q]) :
    hessianCoordinateTable n (scalarCovariantHessian f (ambientComponent g v) x) ∈
      coordinateNormalHessianSpace f x := by
  obtain ⟨p,hp,hd,Δ,hΔ,hvan⟩ := hpencil
  obtain ⟨s,hs,hT⟩ := exists_nonzero_principalOpen_symmetricMetricSymbol P _ d α hα hne
  apply mem_hessianSpace_of_polynomial_pencil_symbol _ coordinateHessianPencilMap
    (symmetricMetricSymbol P (euclideanMetricJet K f x)) p s hp hs hd hT _ _ Δ hΔ hvan
  · intro ξ
    rw [← symbol_eq_on_table]
    exact polynomial_hessian_symbol_eq_zero hP hU hf hg hi hm hx _ v
  · rintro ξ b ⟨w,rfl⟩
    change symmetricMetricSymbol _ _ _ (hessianCoordinateTable n (normalHessianPairing f x w)) = 0
    have hfx : ContDiffAt ℝ 2 f x := (hf.contDiffAt (hU.mem_nhds hx)).of_le (by simp)
    rw [normalHessianPairing_eq_covariantHessian hfx, ← symbol_eq_on_table]
    exact polynomial_hessian_symbol_eq_zero hP hU hf hf hi (fun _ _ _ _ => rfl) hx _ w
  · intro ξ η
    rw [← table_symmetric_product, ← symbol_eq_on_table]
    exact polynomial_tangent_symbol_eq_zero hP hU hf hi hx _ _


/-- Membership of an actual scalar Hessian table lifts to membership of the full
bilinear Hessian in the normal pairing range. -/
theorem mem_range_normalHessianPairing_of_table {u : E[n] → ℝ}
    (hf : ContDiffAt ℝ 2 f x) (hu : ContDiffAt ℝ 2 u x)
    (h : hessianCoordinateTable n (scalarCovariantHessian f u x) ∈ coordinateNormalHessianSpace f x) :
    scalarCovariantHessian f u x ∈ LinearMap.range (normalHessianPairing f x) := by
  obtain ⟨w,hw⟩ := h
  change hessianCoordinateTable n (normalHessianPairing f x w) = _ at hw
  rw [normalHessianPairing_eq_covariantHessian hf] at hw
  refine ⟨w, ?_⟩
  rw [normalHessianPairing_eq_covariantHessian hf]
  let L : E[q] →L[ℝ] ℝ := innerSLFlip ℝ w
  have hw' : ContDiffAt ℝ 2 (ambientComponent f w) x :=
    L.contDiff.contDiffAt.comp x hf
  have he := symmetric_bilinear_eq_of_hessianCoordinateTable
    (scalarCovariantHessianBilinear f (ambientComponent f w) x) (scalarCovariantHessianBilinear f u x)
    (scalarCovariantHessian_symmetric hf hw') (scalarCovariantHessian_symmetric hf hu) hw
  exact funext fun a => funext fun b => congrArg (fun T : E[n] →ₗ[ℝ] E[n] →ₗ[ℝ] ℝ => T a b) he

variable (hP : aeval (metricJetFamily q K) P = 0)
  (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
  (hi : ∀ y ∈ U, Function.Injective (fderiv ℝ f y))
  (hm : ∀ a b, EqOn (coordinateGram f a b) (coordinateGram g a b) U) (hx : x ∈ U)
  (d : Sym2 (Fin n)) (α : JetIndex n K) (hα : order α.val = K)
  (hne : eval (euclideanMetricJet K f x) (pderiv (d,α) P) ≠ 0)
  (hpencil : HasSeparatingHessianPencils f x) (v : E[q])

include hP hU hf hg hi hm hx d α hα hne hpencil in
/-- The common symbol yields the full component Hessian in the normal pairing range. -/
theorem mem_range_normalHessianPairing_of_common_symbol :
    scalarCovariantHessian f (ambientComponent g v) x ∈ LinearMap.range (normalHessianPairing f x) :=
  mem_range_normalHessianPairing_of_table ((hf.contDiffAt (hU.mem_nhds hx)).of_le (by simp))
    (((contDiffOn_ambientComponent hg v).contDiffAt (hU.mem_nhds hx)).of_le (by simp))
    (mem_coordinateNormalHessianSpace_of_common_symbol hP hU hf hg hi hm hx d α hα hne hpencil v)

include hP hU hf hg hi hm hx d α hα hne hpencil in
/-- One ambient linear functional matches both ordinary derivatives of a comparison component. -/
theorem exists_first_second_match_of_common_symbol :
    ∃ L : E[q] →L[ℝ] ℝ,
      (∀ a, fderiv ℝ (ambientComponent g v) x a = L (fderiv ℝ f x a)) ∧
      ∀ a b, fderiv ℝ (fderiv ℝ (ambientComponent g v)) x a b =
        L (fderiv ℝ (fderiv ℝ f) x a b) :=
  exists_first_second_match_of_normal_hessian (hi x hx) ((mem_range_normalHessianPairing_iff (hi x hx) _).mp
    (mem_range_normalHessianPairing_of_common_symbol hP hU hf hg hi hm hx d α hα hne hpencil v))

include hP hU hf hg hi hm hx d α hα hne hpencil in
/-- Each scalar comparison component has the through-order-two jet of an affine function of f. -/
theorem exists_affine_two_jet_of_common_symbol :
    ∃ L : E[q] →L[ℝ] ℝ, ∃ c : ℝ, ∀ j : ℕ, j ≤ 2 → ∀ w : Fin j → E[n],
      iteratedFDeriv ℝ j (ambientComponent g v) x w =
        iteratedFDeriv ℝ j (fun y => L (f y) + c) x w :=
  exists_affine_two_jet_of_normal_hessian ((hf.contDiffAt (hU.mem_nhds hx)).of_le (by simp))
    (hi x hx) ((mem_range_normalHessianPairing_iff (hi x hx) _).mp
      (mem_range_normalHessianPairing_of_common_symbol hP hU hf hg hi hm hx d α hα hne hpencil v))

end GenericRigidity.LocalRigidity
