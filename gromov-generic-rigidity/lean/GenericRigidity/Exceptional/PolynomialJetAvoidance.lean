module

public import GenericRigidity.Exceptional.ClosedPolynomialCover
public import GenericRigidity.Exceptional.PolynomialBadSet
public import GenericRigidity.Topology.TaylorTranslation

public section

namespace GenericRigidity.Exceptional

open Set Jets MvPolynomial Whitney Module
open scoped ContDiff

variable {n q s : ℕ}
universe v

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
  · let shift (z : (Fin n → ℝ) × OrdinaryJet n q s) := translateJet z.1 z.2
    let input (z : (Fin n → ℝ) × OrdinaryJet n q s) :=
      (-z.1, z.2 - base z.1)
    have hshift : Differentiable ℝ shift :=
      (contDiff_translateJet n q s).differentiable (by simp)
    have hbase' : DifferentiableOn ℝ
        (fun z : (Fin n → ℝ) × OrdinaryJet n q s => base z.1) (K ×ˢ B) :=
      hbase.comp differentiable_fst.differentiableOn fun _ hz => hz.1
    have hinput : DifferentiableOn ℝ input (K ×ˢ B) :=
      differentiable_fst.neg.differentiableOn.prodMk (differentiable_snd.differentiableOn.sub hbase')
    exact hshift.comp_differentiableOn hinput
  · intro i
    rw [Module.finrank_pi ℝ, Module.finrank_pi ℝ, Fintype.card_fin, Fintype.card_fin]
    exact Nat.add_le_add_left (c.dim_le i) n

/-- Flattened jet indices and the componentwise notation represent the same
finite vector space. -/
@[expose] noncomputable def curryJet :
    ((Fin q × JetIndex n s) → ℝ) →L[ℝ] OrdinaryJet n q s :=
  ContinuousLinearMap.pi fun a => ContinuousLinearMap.pi fun α =>
    ContinuousLinearMap.proj (a, α)

theorem curryJet_apply (u : (Fin q × JetIndex n s) → ℝ) (a : Fin q) (α : JetIndex n s) :
    curryJet u a α = u (a, α) := by
  simp only [curryJet, ContinuousLinearMap.pi_apply, ContinuousLinearMap.proj_apply]

/-- The rectangular indexing in `jetAt` transports a countable chart cover
of the flattened jet fiber to the corresponding exceptional set. -/
noncomputable def CountableDifferentiableCover.of_uncurryJet
    {d : ℕ} {B : Set ((Fin q × JetIndex n s) → ℝ)}
    (c : CountableDifferentiableCover.{0,v} ((Fin q × JetIndex n s) → ℝ) d B) :
    CountableDifferentiableCover.{0,v} (OrdinaryJet n q s) d
      {z | Function.uncurry z ∈ B} := by
  apply (c.image curryJet).restrict
  intro z hz
  refine ⟨Function.uncurry z, hz, ?_⟩
  funext a α
  exact curryJet_apply (Function.uncurry z) a α

end GenericRigidity.Exceptional
