module

public import GenericRigidity.Jets.NormalPolynomial

@[expose] public section
noncomputable section
namespace GenericRigidity.Local

open GenericRigidity.Jets Matrix Set
open scoped ContDiff

variable {n q : ℕ}

theorem scalarDerivativeColumn_first (u : (Fin n → ℝ) → ℝ) (x : Fin n → ℝ)
    (i : Fin n) :
    derivativeColumn (by decide : 2 ≤ 2) (fun β => smoothCoordinate u x β.val) (.inl i) =
      coordDeriv i u x := by
  simp [derivativeColumn, rowIndex, rowExponent, smoothCoordinate, coordinatePartials]

theorem scalarDerivativeColumn_second_on {u : (Fin n → ℝ) → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hu : ContDiffOn ℝ ∞ u U) (i j : Fin n) :
    derivativeColumn (by decide : 2 ≤ 2) (fun β => smoothCoordinate u x β.val)
      (.inr (Sym2.mk i j)) = coordDeriv j (coordDeriv i u) x := by
  let V : (Fin n → ℝ) → Fin 1 → ℝ := fun y _ => u y
  have hV : ContDiffOn ℝ ∞ V U := contDiffOn_pi.mpr fun _ => hu
  exact congrFun (secondRow_jetAt_on hU hx hV i j) (0 : Fin 1)

/-- Membership of the actual covariant residual supplies one coefficient vector
matching every row of the ordinary first and second derivative matrix. -/
theorem derivativeColumn_mem_range_of_residual_mem
    {F : (Fin n → ℝ) → Fin q → ℝ} {u : (Fin n → ℝ) → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hF : ContDiffOn ℝ ∞ F U) (hu : ContDiffOn ℝ ∞ u U)
    (hinj : Function.Injective (fderiv ℝ F x))
    (hmem : scalarResidual F u x ∈ componentHessianSpan F x) :
    derivativeColumn (by decide : 2 ≤ 2) (fun β => smoothCoordinate u x β.val) ∈
      range (derivativeMatrix (by decide : 2 ≤ 2) (jetAt 2 F x)).mulVec := by
  obtain ⟨a,h₁,h₂⟩ := exists_ordinary_matching_of_residual_mem hU hx hF hu hinj hmem
  refine ⟨a,funext fun r => ?_⟩
  cases r with
  | inl i =>
    rw [scalarDerivativeColumn_first]
    have hr := congrArg (fun J : Matrix (Fin q) (Fin n) ℝ => J.col i)
      (twoJetJacobian_jetAt F x)
    change (derivativeMatrix (by decide : 2 ≤ 2) (jetAt 2 F x)).row (.inl i) =
      (coordinateJacobian F x).col i at hr
    change (derivativeMatrix (by decide : 2 ≤ 2) (jetAt 2 F x)).row (.inl i) ⬝ᵥ a = _
    rw [hr]
    exact (h₁ i).symm
  | inr b =>
    induction b using Sym2.inductionOn with
    | _ i j =>
      change (derivativeMatrix (by decide : 2 ≤ 2) (jetAt 2 F x)).row (.inr (Sym2.mk i j)) ⬝ᵥ a = _
      rw [secondRow_jetAt_on hU hx hF, scalarDerivativeColumn_second_on hU hx hu]
      exact (h₂ i j).symm

/-- The actual scalar row system vanishes at any nonzero selected minor where
the scalar covariant Hessian lies in the component Hessian span. -/
theorem eliminatedOnMaps_eq_zero_of_residual_mem (I : Fin q ↪ DerivativeRow n)
    {F : (Fin n → ℝ) → Fin q → ℝ} {u : (Fin n → ℝ) → ℝ}
    {U : Set (Fin n → ℝ)} (hU : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hF : ContDiffOn ℝ ∞ F U) (hu : ContDiffOn ℝ ∞ u U)
    (hinj : Function.Injective (fderiv ℝ F x)) (hdet : selectedDet I F x ≠ 0)
    (hmem : scalarResidual F u x ∈ componentHessianSpan F x)
    (r : {r : DerivativeRow n // r ∉ range I}) :
    eliminatedOnMaps I F u r x = 0 := by
  have h := (rowResidual_eq_zero_iff _ I _ hdet).mpr
    (derivativeColumn_mem_range_of_residual_mem hU hx hF hu hinj hmem)
  exact congrFun h r

end GenericRigidity.Local
