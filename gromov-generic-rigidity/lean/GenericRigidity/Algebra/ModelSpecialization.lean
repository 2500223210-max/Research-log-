module

public import GenericRigidity.Algebra.CanonicalModel
public import GenericRigidity.Local.JetElimination
public import GenericRigidity.Jets.SmoothJet
public import GenericRigidity.Algebra.ModelElimination

/-! Actual primary derivative-matrix entries of the canonical graph in packed model order. -/
@[expose] public noncomputable section
namespace GenericRigidity.Algebra.ModelSpecialization

open GraphGeometry ScalarModel Jets.Ordinary
open scoped ContDiff

variable {k s : ℕ}

def primaryRow : Var k ⊕ HessianRow k → Local.DerivativeRow (k+2)
  | .inl i => .inl (graphCoordinates k i)
  | .inr r => .inr (Sym2.mk (graphCoordinates k (rowPair r).1) (graphCoordinates k (rowPair r).2))

def mapJet (s : ℕ) (x : GraphDomain k) : Jets.OrdinaryJet (k+2) (CanonicalModel.dimension k) s :=
  Jets.jetAt s (fun z a => CanonicalModel.canonicalGraph k z a) x

private theorem observe (f : GraphDomain k → CanonicalModel.Target k) (hf : ContDiff ℝ ∞ f)
    (x v : GraphDomain k) (a : Fin (CanonicalModel.dimension k)) :
    fderiv ℝ (fun y => f y a) x v = fderiv ℝ f x v a := by
  let P := PiLp.proj (𝕜 := ℝ) 2 (fun _ : Fin (CanonicalModel.dimension k) => ℝ) a
  exact congrArg (fun L : GraphDomain k →L[ℝ] ℝ => L v)
    ((P.hasFDerivAt.comp x (hf.differentiable (by simp) x).hasFDerivAt).fderiv)

theorem matrix_entry (hs : 2 ≤ s) (x : GraphDomain k) (r : Var k ⊕ HessianRow k)
    (a : Fin (CanonicalModel.dimension k)) :
    Local.derivativeMatrix hs (mapJet s x) (primaryRow r) a = (CanonicalModel.row x r) a := by
  let F := CanonicalModel.canonicalGraph k
  have hf : ContDiff ℝ ∞ F := F.contMDiff.contDiff
  have hc : ContDiff ℝ ∞ (fun (z : GraphDomain k) a => F z a) :=
    contDiff_pi.mpr fun a => (PiLp.proj (𝕜 := ℝ) 2 (fun _ : Fin (CanonicalModel.dimension k) => ℝ) a).contDiff.comp hf
  have step (w : List (Fin (k+2))) (r : Var k ⊕ HessianRow k)
      (hw : (w : Multiset (Fin (k+2))).toFinsupp = Local.rowExponent (primaryRow r)) :
      Local.derivativeMatrix hs (mapJet s x) (primaryRow r) a =
        Jets.coordinatePartials (fun z => F z a) w x := by
    rw [Jets.coordinatePartials_eq_jetAt hc a w x (hw ▸ (Local.order_rowExponent_le_two _).trans hs)]
    apply congrArg (Jets.jetAt s (fun z a => F z a) x a)
    exact Subtype.ext hw.symm
  cases r with
  | inl i =>
    rw [step [graphCoordinates k i] (.inl i) (by simp [primaryRow, Local.rowExponent])]
    exact observe _ hf _ _ _
  | inr r =>
    let i := graphCoordinates k (rowPair r).1
    let j := graphCoordinates k (rowPair r).2
    have hrow : (([j,i] : List _) : Multiset _).toFinsupp = Local.rowExponent (primaryRow (.inr r)) := by
      change (({j} : Multiset _) + {i}).toFinsupp = Finsupp.single i 1 + Finsupp.single j 1
      rw [map_add, Multiset.toFinsupp_singleton, Multiset.toFinsupp_singleton]
      exact add_comm _ _
    rw [step [j,i] (.inr r) hrow]
    change fderiv ℝ (fun y => fderiv ℝ (fun z => F z a) y (Pi.single j 1)) x (Pi.single i 1) = _
    simp_rw [observe _ hf]
    have hj : ContDiff ℝ ∞ (CanonicalModel.firstRow (rowPair r).2) :=
      (hf.fderiv_right (by simp)).clm_apply contDiff_const
    exact observe _ hj _ _ _


open ModelElimination
open scoped Matrix

abbrev Rest (k : ℕ) := Var k ⊕ Unit

def orderedRow : Component k ⊕ Rest k → Var k ⊕ HessianRow k
  | .inl (.inl i) => .inl i
  | .inl (.inr j) => .inr (.inr (.inl j))
  | .inr (.inl i) => .inr (.inl i)
  | .inr (.inr _) => .inr (.inr (.inr ()))

def packedInput (t : Data k) : Component k ⊕ Rest k → ℝ :=
  Sum.elim ((splitRows k t).1) ((splitRows k t).2)

/-- The actual primary matrix with pivot rows first and the original graph labels on columns. -/
def orderedMatrix (hs : 2 ≤ s) (x : GraphDomain k) : Matrix (Component k ⊕ Rest k) (Component k) ℝ :=
  (Local.derivativeMatrix hs (mapJet s x)).submatrix (primaryRow ∘ orderedRow)
    (CanonicalModel.componentEquiv k)

private theorem equiv_apply (v : EuclideanModel.Target k) (a : Component k) :
    CanonicalModel.targetEquiv k v (CanonicalModel.componentEquiv k a) = v a := by
  change (LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ (CanonicalModel.componentEquiv k) v) _ = _
  rw [LinearIsometryEquiv.piLpCongrLeft_apply]
  change v ((CanonicalModel.componentEquiv k).symm (CanonicalModel.componentEquiv k a)) = _
  rw [Equiv.symm_apply_apply]

theorem orderedMatrix_entry (hs : 2 ≤ s) (x : GraphDomain k) (r : Component k ⊕ Rest k)
    (a : Component k) : orderedMatrix hs x r a =
      packedInput (packedDerivativeAt (x ∘ graphCoordinates k) (graphPolynomial a)) r := by
  change Local.derivativeMatrix hs (mapJet s x) (primaryRow (orderedRow r)) (CanonicalModel.componentEquiv k a) = _
  rw [matrix_entry, CanonicalModel.row_transport, equiv_apply]
  rcases r with (i|j) | (i|u) <;>
    simp [orderedRow, EuclideanModel.row, EuclideanModel.firstRow_apply, EuclideanModel.secondRow_apply,
      graphEval, MvPolynomial.renameEquiv_apply, MvPolynomial.eval_rename, packedInput, splitRows, packedDerivativeAt]

theorem orderedMatrix_mulVec (hs : 2 ≤ s) (x : GraphDomain k) (w : W k) :
    (orderedMatrix hs x) *ᵥ w = packedInput (graphColumnMap (x ∘ graphCoordinates k) w) := by
  funext r
  simp only [Matrix.mulVec, dotProduct, orderedMatrix_entry]
  rcases r with (i|j) | (i|u) <;>
    simp [packedInput, splitRows, graphColumnMap, Fintype.linearCombination_apply,
      Prod.fst_sum, Prod.snd_sum, Finset.sum_apply, mul_comm]

def complementRow (i : Rest k) : {r : Component k ⊕ Rest k // r ∉ Set.range (Function.Embedding.inl : Component k ↪ _)} :=
  ⟨.inr i, by simp⟩

theorem rowResidual_eq_eliminated (hs : 2 ≤ s) {x : GraphDomain k} (hx : x ∈ torus k)
    (t : Data k) (r : Rest k) :
    Local.rowResidual (orderedMatrix hs x) Function.Embedding.inl (packedInput t) (complementRow r) =
      eliminated (x ∘ graphCoordinates k) t r := by
  let z := x ∘ graphCoordinates k
  let J := orderedMatrix hs x
  let I : Component k ↪ Component k ⊕ Rest k := Function.Embedding.inl
  let P := J.submatrix I id
  have hp (w : W k) : P *ᵥ w = selected z w :=
    congrArg (fun p : Component k ⊕ Rest k → ℝ => p ∘ Sum.inl) (orderedMatrix_mulVec hs x w)
  have hinj : Function.Injective P.mulVec := fun a b h =>
    selected_injective z hx ((hp a).symm.trans (h.trans (hp b)))
  have hd : P.det ≠ 0 := (Matrix.isUnit_iff_isUnit_det _ |>.mp
    (Matrix.mulVec_injective_iff_isUnit.mp hinj)).ne_zero
  let w := Local.selectedCoeffs J I (packedInput t)
  have hw : selectedEquiv z hx w = ((splitRows k) t).1 :=
    (hp w).symm.trans (Local.selectedRows_fit J I (packedInput t) hd)
  have he : w = (selectedEquiv z hx).symm ((splitRows k t).1) :=
    (selectedEquiv z hx).eq_symm_apply.mpr hw
  have hrem : (J *ᵥ w) (.inr r) = remaining z w r :=
    congrFun (orderedMatrix_mulVec hs x w) (.inr r)
  change packedInput t (.inr r) - (J *ᵥ w) (.inr r) = eliminated z t r
  rw [hrem, he, eliminated_apply z hx]
  rfl

end GenericRigidity.Algebra.ModelSpecialization
