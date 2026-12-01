module

public import GenericRigidity.Exceptional.ClosedPolynomialCover
public import GenericRigidity.Exceptional.PolynomialBadSet
public import GenericRigidity.Topology.TaylorTranslation

public section

namespace GenericRigidity.Exceptional

open Set Jets MvPolynomial Whitney Module
open scoped ContDiff

variable {n q s : ℕ}

/-- Countable differentiable covers of ordinary jet fibers give density of
cutoff Taylor parameters by explicit recovery at the center. -/
theorem CountableDifferentiableCover.dense_taylorParameters_avoid
    {d : ℕ} {B : Set (OrdinaryJet n q s)}
    (c : CountableDifferentiableCover (OrdinaryJet n q s) d B)
    (hcodim : n + d < finrank ℝ (OrdinaryJet n q s))
    {K : Set (Fin n → ℝ)} {base : (Fin n → ℝ) → OrdinaryJet n q s}
    (hbase : DifferentiableOn ℝ base K) :
    Dense {u | ∀ x ∈ K, base x + translateJet x u ∉ B} := by
  letI := c.countable
  let jet (x : Fin n → ℝ) (u : OrdinaryJet n q s) := base x + translateJet x u
  let recover (p : (Fin n → ℝ) × OrdinaryJet n q s) :=
    translateJet (-p.1) (p.2 - base p.1)
  refine dense_avoiding_of_parameter_recovery jet recover K B ?_ ?_
    c.chart c.domain c.differentiableOn_chart c.mapsTo c.covers ?_ hcodim
  · intro x hx u
    simp only [jet, recover, add_sub_cancel_left, translateJet_neg_translateJet]
  · change DifferentiableOn ℝ
      ((fun z : (Fin n → ℝ) × OrdinaryJet n q s => translateJet z.1 z.2) ∘
        (fun z : (Fin n → ℝ) × OrdinaryJet n q s => (-z.1, z.2 - base z.1))) (K ×ˢ B)
    apply ((contDiff_translateJet n q s).differentiable (by simp)).comp_differentiableOn
    exact differentiable_fst.neg.differentiableOn.prodMk
      (differentiable_snd.differentiableOn.sub
        (hbase.comp differentiable_fst.differentiableOn fun _ hz => hz.1))
  · intro i
    simpa only [Module.finrank_pi_fintype, Fintype.card_fin] using Nat.add_le_add_left (c.dim_le i) n

/-- Flattened jet indices and the componentwise notation represent the same
finite vector space. -/
noncomputable def curryJet :
    ((Fin q × JetIndex n s) → ℝ) →L[ℝ] OrdinaryJet n q s :=
  ContinuousLinearMap.pi fun a => ContinuousLinearMap.pi fun α =>
    ContinuousLinearMap.proj (a, α)

theorem curryJet_apply (u : (Fin q × JetIndex n s) → ℝ) (a : Fin q) (α : JetIndex n s) :
    curryJet u a α = u (a, α) := rfl

/-- The rectangular indexing in `jetAt` transports a countable chart cover
of the flattened jet fiber to the corresponding exceptional set. -/
theorem CountableDifferentiableCover.of_uncurryJet
    {d : ℕ} {B : Set ((Fin q × JetIndex n s) → ℝ)}
    (c : CountableDifferentiableCover ((Fin q × JetIndex n s) → ℝ) d B) :
    CountableDifferentiableCover (OrdinaryJet n q s) d
      {z | Function.uncurry z ∈ B} := by
  apply (c.image curryJet).restrict
  intro z hz
  refine ⟨Function.uncurry z, hz, ?_⟩
  funext a α
  rfl

end GenericRigidity.Exceptional
