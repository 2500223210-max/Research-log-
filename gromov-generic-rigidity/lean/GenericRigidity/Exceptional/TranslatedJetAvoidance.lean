module

public import GenericRigidity.Exceptional.RelationParameterAvoidance
public import GenericRigidity.Exceptional.JetAmbientDimension
public import GenericRigidity.Topology.TaylorTranslation

/-! # Avoidance by translated Taylor jet parameters -/

@[expose] public section

open Set GenericRigidity.Jets

namespace GenericRigidity.Exceptional

private theorem differentiableOn_jetRecoveryInput {n q s : ℕ} {u : Set (Fin n → ℝ)}
    {B : Set (Fin q × JetIndex n (s+1) → ℝ)}
    (b : (Fin n → ℝ) → OrdinaryJet n q (s+1)) (hb : DifferentiableOn ℝ b u) :
    DifferentiableOn ℝ
      (fun p : (Fin n → ℝ) × (Fin q × JetIndex n (s+1) → ℝ) =>
        (-p.1, Function.curry p.2 - b p.1)) (u ×ˢ B) := by
    have hbase : DifferentiableOn ℝ (fun p : (Fin n → ℝ) × (Fin q × JetIndex n (s+1) → ℝ) =>
        b p.1) (u ×ˢ B) :=
      hb.comp differentiable_fst.differentiableOn (fun _ h => h.1)
    have hcur : Differentiable ℝ
        (fun p : (Fin n → ℝ) × (Fin q × JetIndex n (s+1) → ℝ) => Function.curry p.2) := by
      apply differentiable_pi.mpr
      intro a
      apply differentiable_pi.mpr
      intro α
      change Differentiable ℝ (fun p : (Fin n → ℝ) × (Fin q × JetIndex n (s+1) → ℝ) =>
        p.2 (a, α))
      fun_prop
    have hx : DifferentiableOn ℝ (fun p : (Fin n → ℝ) × (Fin q × JetIndex n (s+1) → ℝ) =>
        -p.1) (u ×ˢ B) := by fun_prop
    exact hx.prodMk (hcur.differentiableOn.sub hbase)

/-- A dense set of Taylor coefficients moves the prescribed differentiable base jet
field outside the given algebraic exceptional fiber at every point of the source set. -/
theorem dense_avoiding_translatedJet {n q s : ℕ} (hq : 0 < q) {u : Set (Fin n → ℝ)}
    (b : (Fin n → ℝ) → OrdinaryJet n q (s+1)) (hb : DifferentiableOn ℝ b u)
    {B : Set (Fin q × JetIndex n (s+1) → ℝ)}
    (hB : HasCoordinateRelations (q * (n+(s+1)).choose n - (n+1)) B) :
    Dense {a : OrdinaryJet n q (s+1) | ∀ x ∈ u,
      Function.uncurry (b x + Whitney.translateJet x a) ∉ B} := by
  let recover := fun p : (Fin n → ℝ) × (Fin q × JetIndex n (s+1) → ℝ) =>
    Whitney.translateJet (-p.1) (Function.curry p.2 - b p.1)
  apply dense_parameters_avoiding_of_coordinate_relations hB
    (fun x a => Function.uncurry (b x + Whitney.translateJet x a)) recover
  · let tr : (Fin n → ℝ) × OrdinaryJet n q (s+1) → OrdinaryJet n q (s+1) :=
      fun p => Whitney.translateJet p.1 p.2
    let v := fun p : (Fin n → ℝ) × (Fin q × JetIndex n (s+1) → ℝ) =>
      (-p.1, Function.curry p.2 - b p.1)
    change DifferentiableOn ℝ (tr ∘ v) (u ×ˢ B)
    have ht : Differentiable ℝ tr := (Whitney.contDiff_translateJet n q (s+1)).differentiable (by simp)
    have hv : DifferentiableOn ℝ v (u ×ˢ B) := differentiableOn_jetRecoveryInput b hb
    exact ht.comp_differentiableOn hv
  · intro x _ a _
    change Whitney.translateJet (-x) ((b x + Whitney.translateJet x a) - b x) = a
    simp
  · simpa only [Fintype.card_fin, finrank_ordinaryJet] using nextJet_incidence_lt_ambient n s hq

end GenericRigidity.Exceptional
