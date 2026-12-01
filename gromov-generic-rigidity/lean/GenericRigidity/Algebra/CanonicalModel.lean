module

public import GenericRigidity.Algebra.EuclideanModel
public import GenericRigidity.Algebra.PrimaryModelSpan

/-! Reindex the explicit Euclidean graph in the standard finite-dimensional target. -/
@[expose] public noncomputable section
namespace GenericRigidity.Algebra.CanonicalModel

open GraphGeometry ScalarModel Jets.Ordinary
open scoped Manifold ContDiff

abbrev dimension (k : ℕ) := (k+2)*(k+3)/2-1
abbrev Target (k : ℕ) := EuclideanSpace ℝ (Fin (dimension k))

def componentEquiv (k : ℕ) : Component k ≃ Fin (dimension k) :=
  Fintype.equivFinOfCardEq (card_component k)

def targetEquiv (k : ℕ) : EuclideanModel.Target k ≃ₗᵢ[ℝ] Target k :=
  LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ (componentEquiv k)

def canonicalGraph (k : ℕ) :
    C^∞⟮𝓘(ℝ, GraphDomain k), GraphDomain k; 𝓘(ℝ, Target k), Target k⟯ :=
  ⟨fun x => targetEquiv k (EuclideanModel.graphMap k x),
    ((targetEquiv k).toContinuousLinearEquiv.contDiff.comp
      (EuclideanModel.graphMap k).contMDiff.contDiff).contMDiff⟩

variable {k : ℕ}

theorem coordinate_apply (x : GraphDomain k) (a : Fin (dimension k)) :
    canonicalGraph k x a = graphEval (graphPolynomial ((componentEquiv k).symm a)) x := by
  change (LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ (componentEquiv k)
    (EuclideanModel.graphMap k x)) a = _
  rw [LinearIsometryEquiv.piLpCongrLeft_apply]
  rfl

theorem coordinate_jet (a : Fin (dimension k)) :
    PrimaryModelKernel.scalarJet (k+4) (fun _ => 1) (fun x => canonicalGraph k x a) =
      PrimaryModelSpan.generator (some ((componentEquiv k).symm a)) := by
  simp only [coordinate_apply]
  rfl

private theorem fderiv_transport (f : GraphDomain k → EuclideanModel.Target k)
    (hf : ContDiff ℝ ∞ f) (x : GraphDomain k) :
    fderiv ℝ (fun y => targetEquiv k (f y)) x =
      (targetEquiv k).toContinuousLinearEquiv.toContinuousLinearMap.comp (fderiv ℝ f x) :=
  ((targetEquiv k).toContinuousLinearEquiv.toContinuousLinearMap.hasFDerivAt.comp x
    (hf.differentiable (by simp) x).hasFDerivAt).fderiv

theorem fderiv_apply (x v : GraphDomain k) :
    fderiv ℝ (canonicalGraph k) x v = targetEquiv k (fderiv ℝ (EuclideanModel.graphMap k) x v) :=
  congrArg (fun L : GraphDomain k →L[ℝ] Target k => L v)
    (fderiv_transport _ (EuclideanModel.graphMap k).contMDiff.contDiff x)

theorem mvfderiv_injective (x : GraphDomain k) :
    Function.Injective (mvfderiv 𝓘(ℝ, GraphDomain k) (canonicalGraph k) x) := by
  erw [mvfderiv_eq_fderiv]
  intro v w he
  change fderiv ℝ (canonicalGraph k) x v = fderiv ℝ (canonicalGraph k) x w at he
  replace he := (fderiv_apply x v).symm.trans (he.trans (fderiv_apply x w))
  exact EuclideanModel.fderiv_injective x ((targetEquiv k).injective he)

def firstRow (i : Var k) (x : GraphDomain k) : Target k :=
  fderiv ℝ (canonicalGraph k) x (Pi.single (graphCoordinates k i) 1)

def secondRow (i j : Var k) (x : GraphDomain k) : Target k :=
  fderiv ℝ (firstRow j) x (Pi.single (graphCoordinates k i) 1)

theorem firstRow_transport (i : Var k) (x : GraphDomain k) :
    firstRow i x = targetEquiv k (EuclideanModel.firstRow i x) := fderiv_apply _ _

theorem secondRow_transport (i j : Var k) (x : GraphDomain k) :
    secondRow i j x = targetEquiv k (EuclideanModel.secondRow i j x) := by
  have hf : ContDiff ℝ ∞ (EuclideanModel.firstRow j) :=
    ((EuclideanModel.graphMap k).contMDiff.contDiff.fderiv_right (by simp)).clm_apply contDiff_const
  unfold secondRow
  rw [show firstRow j = _ from funext (firstRow_transport j), fderiv_transport _ hf]
  rfl

def row (x : GraphDomain k) : Var k ⊕ HessianRow k → Target k
  | .inl i => firstRow i x
  | .inr r => secondRow (rowPair r).1 (rowPair r).2 x

theorem row_transport (x : GraphDomain k) (r : Var k ⊕ HessianRow k) :
    row x r = targetEquiv k (EuclideanModel.row x r) := by
  cases r with
  | inl i => exact firstRow_transport i x
  | inr r => exact secondRow_transport _ _ x

theorem span_row (x : GraphDomain k) (hx : ∀ i, x i ≠ 0) :
    Submodule.span ℝ (Set.range (row x)) = ⊤ := by
  let L := (targetEquiv k).toLinearEquiv.toLinearMap
  have he : Set.range (row x) = L '' Set.range (EuclideanModel.row x) := by
    rw [← Set.range_comp]
    exact congrArg Set.range (funext (row_transport x))
  rw [he, ← Submodule.map_span, EuclideanModel.span_row x hx, Submodule.map_top]
  exact LinearMap.range_eq_top.mpr (targetEquiv k).surjective

theorem span_row_one (k : ℕ) :
    Submodule.span ℝ (Set.range (row (k := k) (fun _ => 1))) = ⊤ :=
  span_row _ (by simp)

end GenericRigidity.Algebra.CanonicalModel
