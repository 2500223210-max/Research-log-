module

public import GenericRigidity.Algebra.GraphGeometry
public import GenericRigidity.Algebra.SmoothResidual
public import GenericRigidity.Jets.PullbackCoordinates

/-! The polynomial graph as a smooth map into its Euclidean ambient space. -/
@[expose] public noncomputable section
namespace GenericRigidity.Algebra.EuclideanModel

open ScalarModel GraphGeometry Jets.Ordinary MvPolynomial
open scoped Manifold ContDiff BigOperators

abbrev Target (k : ℕ) := EuclideanSpace ℝ (Component k)

def graphMap (k : ℕ) :
    C^∞⟮𝓘(ℝ, GraphDomain k), GraphDomain k; 𝓘(ℝ, Target k), Target k⟯ :=
  ⟨fun x => (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Component k => ℝ)).symm
      (fun a => graphEval (graphPolynomial a) x),
    ((PiLp.continuousLinearEquiv 2 ℝ (fun _ : Component k => ℝ)).symm.contDiff.comp
      (contDiff_pi.mpr fun a => smooth_graphEval (graphPolynomial a))).contMDiff⟩

variable {k : ℕ}

theorem graphMap_apply (x : GraphDomain k) (a : Component k) :
    graphMap k x a = graphEval (graphPolynomial a) x := rfl

theorem finrank_target (k : ℕ) : Module.finrank ℝ (Target k) = (k+2)*(k+3)/2-1 := by
  rw [finrank_euclideanSpace, card_component]

private theorem component_fderiv (f : GraphDomain k → Target k) (hf : ContDiff ℝ ∞ f)
    (x v : GraphDomain k) (a : Component k) :
    fderiv ℝ f x v a = fderiv ℝ (fun y => f y a) x v := by
  let P := PiLp.proj (𝕜 := ℝ) 2 (fun _ : Component k => ℝ) a
  have h : fderiv ℝ (fun y => f y a) x = P.comp (fderiv ℝ f x) :=
    (P.hasFDerivAt.comp x ((hf.differentiable (by simp) x).hasFDerivAt)).fderiv
  rw [h]
  rfl

theorem fderiv_horizontal (x v : GraphDomain k) (i : Fin (k+2)) :
    fderiv ℝ (graphMap k) x v (.inl ((graphCoordinates k).symm i)) = v i := by
  rw [component_fderiv _ (graphMap k).contMDiff.contDiff]
  have h : (fun y : GraphDomain k => graphMap k y (.inl ((graphCoordinates k).symm i))) =
      fun y => y i := by
    funext y
    simp [graphMap_apply, graphPolynomial, graphEval, renameEquiv_apply]
  rw [h]
  exact congrArg (fun L : GraphDomain k →L[ℝ] ℝ => L v)
    (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin (k+2) => ℝ) i).hasFDerivAt.fderiv

theorem fderiv_injective (x : GraphDomain k) : Function.Injective (fderiv ℝ (graphMap k) x) := by
  intro v w h
  funext i
  rw [← fderiv_horizontal x v i, ← fderiv_horizontal x w i, h]

theorem mvfderiv_injective (x : GraphDomain k) :
    Function.Injective (mvfderiv 𝓘(ℝ, GraphDomain k) (graphMap k) x) := by
  erw [mvfderiv_eq_fderiv]
  exact fderiv_injective x

def firstRow (i : Var k) (x : GraphDomain k) : Target k :=
  fderiv ℝ (graphMap k) x (Pi.single (graphCoordinates k i) 1)

def secondRow (i j : Var k) (x : GraphDomain k) : Target k :=
  fderiv ℝ (firstRow j) x (Pi.single (graphCoordinates k i) 1)

private theorem component_axis (f : GraphDomain k → Target k) (hf : ContDiff ℝ ∞ f)
    (x : GraphDomain k) (a : Component k) (i : Var k) :
    fderiv ℝ f x (Pi.single (graphCoordinates k i) 1) a =
      graphPartial i (fun y => f y a) x := by
  rw [component_fderiv _ hf]
  apply Eq.symm
  apply coordinatePartial_eq_fderiv
  exact ((PiLp.proj (𝕜 := ℝ) 2 (fun _ : Component k => ℝ) a).contDiff.comp hf).differentiable
    (by simp) x

theorem firstRow_apply (i : Var k) (x : GraphDomain k) (a : Component k) :
    firstRow i x a = graphEval (pderiv i (graphPolynomial a)) x := by
  rw [firstRow, component_axis _ (graphMap k).contMDiff.contDiff]
  exact congrFun (graphPartial_eval i _) x

theorem secondRow_apply (i j : Var k) (x : GraphDomain k) (a : Component k) :
    secondRow i j x a = graphEval (pderiv i (pderiv j (graphPolynomial a))) x := by
  have h : ContDiff ℝ ∞ (firstRow j) :=
    ((graphMap k).contMDiff.contDiff.fderiv_right (by simp)).clm_apply contDiff_const
  rw [secondRow, component_axis _ h]
  simp only [firstRow_apply, graphPartial_eval]

def row (x : GraphDomain k) : Var k ⊕ HessianRow k → Target k
  | .inl i => firstRow i x
  | .inr r => secondRow (rowPair r).1 (rowPair r).2 x

theorem span_row (x : GraphDomain k) (hx : ∀ i, x i ≠ 0) :
    Submodule.span ℝ (Set.range (row x)) = ⊤ := by
  classical
  apply Submodule.orthogonal_eq_bot_iff.mp
  apply (Submodule.eq_bot_iff _).mpr
  intro v hv
  have h (r : Var k ⊕ HessianRow k) : inner ℝ (row x r) v = 0 :=
    hv _ (Submodule.subset_span (Set.mem_range_self r))
  have hz : graphColumnMap (x ∘ graphCoordinates k) (fun a => v a) = 0 := by
    apply Prod.ext
    · funext i
      simpa [graphColumnMap, Fintype.linearCombination_apply, Prod.fst_sum, Prod.snd_sum, Finset.sum_apply, packedDerivativeAt, row,
        PiLp.inner_apply, Real.inner_apply, firstRow_apply, graphEval, renameEquiv_apply,
        eval_rename, mul_comm] using h (.inl i)
    · funext r
      simpa [graphColumnMap, Fintype.linearCombination_apply, Prod.fst_sum, Prod.snd_sum, Finset.sum_apply, packedDerivativeAt, row,
        PiLp.inner_apply, Real.inner_apply, secondRow_apply, graphEval, renameEquiv_apply,
        eval_rename, mul_comm] using h (.inr r)
  have he := graphColumnMap_injective (x ∘ graphCoordinates k)
    (fun i => hx (graphCoordinates k i)) (hz.trans (map_zero _).symm)
  exact (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Component k => ℝ)).injective he

end GenericRigidity.Algebra.EuclideanModel
