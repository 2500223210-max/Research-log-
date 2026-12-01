module

public import GenericRigidity.Algebra.ModelElimination

/-! The eliminated kernel on the explicit graph is spanned by the actual jets
of 1 and of the components of the graph, with unique coefficients. -/

@[expose] public noncomputable section

namespace GenericRigidity.Algebra.ModelElimination

open GraphGeometry ScalarModel MvPolynomial
open GenericRigidity.Jets.Ordinary
open scoped BigOperators ContDiff

variable {k : ℕ}

def affineGraphPolynomial (j : Option (Component k)) : Poly k :=
  j.elim 1 graphPolynomial

/-- `none` denotes the constant function 1; `some j` denotes the actual j-th
component of the explicit polynomial graph. -/
def affineGraphJet (j : Option (Component k)) : OrdinaryJet (k+2) 1 (k+4) :=
  graphScalarJet (k+4) (fun _ => 1) (graphEval (affineGraphPolynomial j))

theorem affineGraphPolynomial_mem (j : Option (Component k)) :
    affineGraphPolynomial j ∈ solutionSpace k := by
  rw [mem_solutionSpace]
  cases j with
  | none => simp [affineGraphPolynomial, L, mixed]
  | some j => exact graphPolynomial_solves j

/-- Taking the unique absolute Taylor representative recovers the graph polynomial
itself: squarefree support gives the necessary degree bound. -/
theorem representative_affineGraphJet (j : Option (Component k)) :
    graphJetRepresentative k (k+4) (fun _ => 1) (affineGraphJet j) = affineGraphPolynomial j := by
  let c : GraphDomain k := fun _ => 1
  let e := graphJetEquiv k (k+4) c
  let P := affineGraphPolynomial j
  have hd := degree_solution_le (⟨P, affineGraphPolynomial_mem j⟩ : solutionSpace k)
  let J := e.symm ⟨P,hd⟩
  have he : graphJetRepresentative k (k+4) c J = P := congrArg Subtype.val (e.apply_symm_apply ⟨P,hd⟩)
  change graphJetRepresentative k (k+4) c (graphScalarJet _ c (graphEval P)) = P
  conv_lhs => rw [← he, graphScalarJet_representative]
  exact he

theorem affineGraphJet_mem (j : Option (Component k)) : affineGraphJet j ∈ eliminatedJetKernel k := by
  rw [eliminatedJetKernel_eq_ker, mem_finiteGraphKernel_iff, representative_affineGraphJet]
  exact affineGraphPolynomial_mem j

private def readDerivative (r : Var k ⊕ (Var k × Var k)) : Poly k →ₗ[ℝ] ℝ :=
  let ev := (aeval (fun _ : Var k => (1 : ℝ))).toLinearMap
  match r with
  | .inl i => ev.comp (pderiv i).toLinearMap
  | .inr (i,j) => ev.comp ((pderiv i).toLinearMap.comp (pderiv j).toLinearMap)

private theorem readDerivative_apply (r : Var k ⊕ (Var k × Var k)) (p : Poly k) :
    readDerivative r p = derivativeColumn p r := by
  cases r <;> rfl

private theorem derivativeColumn_one (r : Var k ⊕ (Var k × Var k)) : derivativeColumn (1 : Poly k) r = 0 := by
  rcases r with i | ⟨i,j⟩ <;> simp [derivativeColumn, hessianAtOne]

theorem affineGraphJets_linearIndependent (k : ℕ) : LinearIndependent ℝ (affineGraphJet (k := k)) := by
  classical
  apply Fintype.linearIndependent_iff.mpr
  intro a ha
  have hp := congrArg (graphJetRepresentative k (k+4) (fun _ => 1)) ha
  simp only [map_sum, map_smul, representative_affineGraphJet, map_zero] at hp
  rw [Fintype.sum_option] at hp
  have hder : ∑ j : Component k, a (some j) • derivativeColumn (graphPolynomial j) = 0 := by
    funext r
    have hr := congrArg (readDerivative r) hp
    simp only [map_add, map_smul, map_sum, map_zero, affineGraphPolynomial, Option.elim_none,
      Option.elim_some, readDerivative_apply, derivativeColumn_one, smul_zero, zero_add] at hr
    simpa only [Finset.sum_apply, Pi.smul_apply, Pi.zero_apply] using hr
  have hcoeff := Fintype.linearIndependent_iff.mp (graphDerivativeColumns_linearIndependent k) _ hder
  rintro (_ | j)
  · have hc := congrArg (eval (fun _ => (1 : ℝ))) hp
    simpa [affineGraphPolynomial, hcoeff] using hc
  · exact hcoeff j

/-- Exact span of the eliminated model kernel in the space of ordinary D-jets. -/
theorem eliminatedJetKernel_eq_span (k : ℕ) :
    eliminatedJetKernel k = Submodule.span ℝ (Set.range (affineGraphJet (k := k))) := by
  symm
  apply Submodule.eq_of_le_of_finrank_eq
  · exact Submodule.span_le.mpr (by rintro _ ⟨j,rfl⟩; exact affineGraphJet_mem j)
  · rw [finrank_span_eq_card (affineGraphJets_linearIndependent k), Fintype.card_option,
      card_component, finrank_eliminatedJetKernel]
    have h : 0 < (k+2)*(k+3)/2 := Nat.div_pos (by nlinarith) (by decide)
    omega

/-- A local smooth solution of the prolonged eliminated equations agrees through
order D at ones with an affine combination of the graph components. -/
theorem exists_affineGraphJet_of_vanishes_on {U : Set (GraphDomain k)}
    (hU : IsOpen U) (hc : (fun _ => 1) ∈ U) (u : GraphDomain k → ℝ) (hu : ContDiffOn ℝ ∞ u U)
    (hz : VanishesThrough (k+2) (fun _ => 1) (eliminatedSmooth u)) :
    ∃ (b : ℝ) (a : Component k → ℝ), graphScalarJet (k+4) (fun _ => 1) u =
      b • affineGraphJet none + ∑ j, a j • affineGraphJet (some j) := by
  have hj := (eliminatedSmooth_vanishes_iff_on hU hc u hu).mp hz
  rw [← eliminatedJetKernel_eq_ker, eliminatedJetKernel_eq_span,
    Submodule.mem_span_range_iff_exists_fun] at hj
  obtain ⟨a,ha⟩ := hj
  rw [Fintype.sum_option] at ha
  exact ⟨a none, fun j => a (some j), ha.symm⟩

end GenericRigidity.Algebra.ModelElimination
