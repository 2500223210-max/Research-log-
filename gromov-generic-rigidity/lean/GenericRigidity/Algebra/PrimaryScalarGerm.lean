module

public import GenericRigidity.Algebra.PrimaryRowEquiv
public import GenericRigidity.Algebra.PrimaryModelKernel
public import GenericRigidity.Exceptional.TotalDerivative

/-! On the model torus the original selected-row residual applied to a true
scalar jet is the eliminated smooth system throughout the chart neighborhood. -/

@[expose] public noncomputable section
namespace GenericRigidity.Algebra.PrimaryScalarGerm

open Jets Jets.Ordinary ScalarModel GraphGeometry ModelElimination ModelSpecialization PrimaryRowEquiv
open scoped ContDiff Topology

variable {k s : ℕ}

theorem scalarDerivativeColumn_primaryRow (hs : 2 ≤ s) {U : Set (GraphDomain k)} (hU : IsOpen U)
    {x : GraphDomain k} (hx : x ∈ U) (u : GraphDomain k → ℝ) (hu : ContDiffOn ℝ ∞ u U)
    (r : Var k ⊕ HessianRow k) :
    Local.derivativeColumn hs (PrimaryModelKernel.scalarJet s x u 0) (primaryRow r) =
      Sum.elim (smoothData u x).1 (smoothData u x).2 r := by
  obtain ⟨v,hv,hg⟩ := exists_global_smooth_of_contDiffOn hU hx hu
  have hj : PrimaryModelKernel.scalarJet s x v = PrimaryModelKernel.scalarJet s x u := by
    apply (Exceptional.jetAt_eventuallyEq (f := fun y (_ : Fin 1) => v y)
      (g := fun y (_ : Fin 1) => u y) _ s).eq_of_nhds
    exact hg.mono fun y hy => funext fun _ => hy
  have step (w : List (Fin (k+2))) (r : Var k ⊕ HessianRow k)
      (hw : (w : Multiset (Fin (k+2))).toFinsupp = Local.rowExponent (primaryRow r)) :
      Local.derivativeColumn hs (PrimaryModelKernel.scalarJet s x u 0) (primaryRow r) =
        partialWord w u x := by
    rw [← hj, ← (partialWord_congr_germ w hg).eq_of_nhds, ← coordinatePartials_eq_partialWord w hv]
    have hvec : ContDiff ℝ ∞ (fun y (_ : Fin 1) => v y) := contDiff_pi.mpr fun _ => hv
    have h := Jets.coordinatePartials_eq_jetAt hvec 0 w x
      (hw ▸ (Local.order_rowExponent_le_two _).trans hs)
    refine Eq.trans ?_ h.symm
    apply congrArg (PrimaryModelKernel.scalarJet s x v 0)
    exact Subtype.ext hw.symm
  cases r with
  | inl i => exact step [graphCoordinates k i] (.inl i) (by simp [primaryRow, Local.rowExponent])
  | inr r =>
    let i := graphCoordinates k (rowPair r).1
    let j := graphCoordinates k (rowPair r).2
    apply step [j,i] (.inr r)
    change (({j} : Multiset _) + {i}).toFinsupp = Finsupp.single i 1 + Finsupp.single j 1
    rw [map_add, Multiset.toFinsupp_singleton, Multiset.toFinsupp_singleton]
    exact add_comm _ _

/-- The original primary residual, with its output relabeled by the remaining graph equations. -/
def originalResidual (hs : 2 ≤ s) (u : GraphDomain k → ℝ) (x : GraphDomain k) (r : Rest k) : ℝ :=
  Local.eliminatedJet hs (selector k) (mapJet s x) (PrimaryModelKernel.scalarJet s x u 0)
    (restEquiv k r)

theorem originalResidual_eqOn (hs : 2 ≤ s) {U : Set (GraphDomain k)} (hU : IsOpen U)
    (u : GraphDomain k → ℝ) (hu : ContDiffOn ℝ ∞ u U) :
    (U ∩ torus k).EqOn (originalResidual hs u) (eliminatedSmooth u) := by
  intro x hx
  have hdata : scalarData (Local.derivativeColumn hs (PrimaryModelKernel.scalarJet s x u 0)) =
      smoothData u x := by
    apply Prod.ext
    · exact funext fun i => scalarDerivativeColumn_primaryRow hs hU hx.1 u hu (.inl i)
    · exact funext fun r => scalarDerivativeColumn_primaryRow hs hU hx.1 u hu (.inr r)
  funext r
  rw [originalResidual, eliminatedJet_original hs hx.2, hdata]
  rfl

theorem originalResidual_germ (hs : 2 ≤ s) {U : Set (GraphDomain k)} (hU : IsOpen U)
    (hc : (fun _ => 1) ∈ U) (u : GraphDomain k → ℝ) (hu : ContDiffOn ℝ ∞ u U) :
    originalResidual hs u =ᶠ[𝓝 (fun _ => 1)] eliminatedSmooth u :=
  (originalResidual_eqOn hs hU u hu).eventuallyEq_of_mem
    ((hU.inter (isOpen_torus k)).mem_nhds ⟨hc,one_mem_torus k⟩)

theorem vanishesThrough_originalResidual_iff (hs : 2 ≤ s) (d : ℕ) {U : Set (GraphDomain k)}
    (hU : IsOpen U) (hc : (fun _ => 1) ∈ U) (u : GraphDomain k → ℝ) (hu : ContDiffOn ℝ ∞ u U) :
    VanishesThrough d (fun _ => 1) (originalResidual hs u) ↔
      VanishesThrough d (fun _ => 1) (eliminatedSmooth u) :=
  vanishesThrough_congr_germ (originalResidual_germ hs hU hc u hu)

end GenericRigidity.Algebra.PrimaryScalarGerm
