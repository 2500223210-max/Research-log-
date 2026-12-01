module

public import GenericRigidity.Algebra.CanonicalModel

/-! The explicit model in the standard Euclidean source and target of the statement. -/
@[expose] public noncomputable section
namespace GenericRigidity.Algebra.EuclideanSourceModel

open GraphGeometry ScalarModel Jets.Ordinary
open scoped Manifold ContDiff

abbrev Source (k : ℕ) := EuclideanSpace ℝ (Fin (k+2))

def sourceCoordinates (k : ℕ) : Source k ≃L[ℝ] GraphDomain k :=
  PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin (k+2) => ℝ)

def graph (k : ℕ) : C^∞⟮𝓘(ℝ, Source k), Source k;
    𝓘(ℝ, CanonicalModel.Target k), CanonicalModel.Target k⟯ :=
  ⟨fun x => CanonicalModel.canonicalGraph k (sourceCoordinates k x),
    ((CanonicalModel.canonicalGraph k).contMDiff.contDiff.comp (sourceCoordinates k).contDiff).contMDiff⟩

variable {k : ℕ}

theorem coordinate_apply (x : Source k) (a : Fin (CanonicalModel.dimension k)) :
    graph k x a = graphEval (graphPolynomial ((CanonicalModel.componentEquiv k).symm a))
      (sourceCoordinates k x) := CanonicalModel.coordinate_apply _ _

theorem coordinate_jet (a : Fin (CanonicalModel.dimension k)) :
    PrimaryModelKernel.scalarJet (k+4) (fun _ => 1)
      (fun z => graph k ((sourceCoordinates k).symm z) a) =
        PrimaryModelSpan.generator (some ((CanonicalModel.componentEquiv k).symm a)) := by
  exact CanonicalModel.coordinate_jet a

private theorem fderiv_coordinates (f : GraphDomain k → CanonicalModel.Target k)
    (hf : ContDiff ℝ ∞ f) (x v : Source k) :
    fderiv ℝ (fun y => f (sourceCoordinates k y)) x v =
      fderiv ℝ f (sourceCoordinates k x) (sourceCoordinates k v) := by
  let C := (sourceCoordinates k).toContinuousLinearMap
  exact congrArg (fun L : Source k →L[ℝ] CanonicalModel.Target k => L v)
    (((hf.differentiable (by simp) (C x)).hasFDerivAt.comp x C.hasFDerivAt).fderiv)

theorem fderiv_apply (x v : Source k) :
    fderiv ℝ (graph k) x v =
      fderiv ℝ (CanonicalModel.canonicalGraph k) (sourceCoordinates k x) (sourceCoordinates k v) :=
  fderiv_coordinates _ (CanonicalModel.canonicalGraph k).contMDiff.contDiff _ _

theorem mvfderiv_injective (x : Source k) :
    Function.Injective (mvfderiv 𝓘(ℝ, Source k) (graph k) x) := by
  erw [mvfderiv_eq_fderiv]
  intro v w he
  change fderiv ℝ (graph k) x v = fderiv ℝ (graph k) x w at he
  have h := (fderiv_apply x v).symm.trans (he.trans (fderiv_apply x w))
  apply (sourceCoordinates k).injective
  have hi := CanonicalModel.mvfderiv_injective (sourceCoordinates k x)
  erw [mvfderiv_eq_fderiv] at hi
  exact hi h

def firstRow (i : Var k) (x : Source k) : CanonicalModel.Target k :=
  fderiv ℝ (graph k) x (EuclideanSpace.single (graphCoordinates k i) 1)

def secondRow (i j : Var k) (x : Source k) : CanonicalModel.Target k :=
  fderiv ℝ (firstRow j) x (EuclideanSpace.single (graphCoordinates k i) 1)

theorem firstRow_transport (i : Var k) (x : Source k) :
    firstRow i x = CanonicalModel.firstRow i (sourceCoordinates k x) :=
  fderiv_apply _ _

theorem secondRow_transport (i j : Var k) (x : Source k) :
    secondRow i j x = CanonicalModel.secondRow i j (sourceCoordinates k x) := by
  have hf : ContDiff ℝ ∞ (CanonicalModel.firstRow j) :=
    ((CanonicalModel.canonicalGraph k).contMDiff.contDiff.fderiv_right
      (by simp)).clm_apply contDiff_const
  unfold secondRow
  rw [show firstRow j = _ from funext (firstRow_transport j)]
  exact fderiv_coordinates _ hf _ _

def row (x : Source k) : Var k ⊕ HessianRow k → CanonicalModel.Target k
  | .inl i => firstRow i x
  | .inr r => secondRow (rowPair r).1 (rowPair r).2 x

theorem row_transport (x : Source k) :
    row x = CanonicalModel.row (sourceCoordinates k x) := by
  funext r
  cases r with
  | inl i => exact firstRow_transport i x
  | inr r => exact secondRow_transport _ _ x

theorem span_row (x : Source k) (hx : ∀ i, x i ≠ 0) :
    Submodule.span ℝ (Set.range (row x)) = ⊤ := by
  rw [row_transport]
  exact CanonicalModel.span_row _ hx

def ones (k : ℕ) : Source k := (sourceCoordinates k).symm (fun _ => 1)

theorem span_row_one (k : ℕ) : Submodule.span ℝ (Set.range (row (ones k))) = ⊤ :=
  span_row _ (fun _ => one_ne_zero)

end GenericRigidity.Algebra.EuclideanSourceModel
