module

public import GenericRigidity.Global.ScalarJetRigidity
public import GenericRigidity.Jets.LocalGerms
public import GenericRigidity.Jets.SmoothJet
public import GenericRigidity.Exceptional.TotalDerivative
public import GenericRigidity.Topology.LocallyFiniteApproximation

/-! The actual scalar two-jet is a continuous observation of the standard
finite tuple of continuous multilinear derivatives. -/

@[expose] public noncomputable section
namespace GenericRigidity.ScalarJetOpenness

open Set Filter Jets Whitney
open scoped Manifold ContDiff Topology

local notation "V" n:max => EuclideanSpace ℝ (Fin n)

def tupleJet (n : ℕ) (D : DerivativeTuple (V n) (V 1) 2) : OrdinaryJet n 1 2 :=
  fun a j => D ⟨j.val.toMultiset.toList.length, by
    simpa only [Multiset.length_toList, Finsupp.card_toMultiset, order, Function.id_def] using
      Nat.lt_succ_of_le j.property⟩
    (fun t => WithLp.toLp 2 (wordDirections j.val.toMultiset.toList t)) a

theorem continuous_tupleJet (n : ℕ) : Continuous (tupleJet n) := by
  apply continuous_pi
  intro a
  apply continuous_pi
  intro j
  dsimp only [tupleJet]
  fun_prop

theorem tupleJet_eq_jetAt {n : ℕ} (h : V n → V 1) (hh : ContDiff ℝ ∞ h) (y : V n) :
    tupleJet n (fun k => iteratedFDeriv ℝ k.val h y) =
      jetAt 2 (fun z a => h (WithLp.toLp 2 z) a) (WithLp.ofLp y) := by
  funext a j
  let A := (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin n => ℝ)).symm
  let B := PiLp.proj (𝕜 := ℝ) 2 (fun _ : Fin 1 => ℝ) a
  let l := j.val.toMultiset.toList
  have hc : ContDiff ℝ ∞ (h ∘ A) := hh.comp A.contDiff
  have hb : ContDiff ℝ ∞ (B ∘ (h ∘ A)) := B.contDiff.comp hc
  change (iteratedFDeriv ℝ l.length h y (fun t => A (wordDirections l t))) a =
    coordinatePartials (B ∘ (h ∘ A)) l (WithLp.ofLp y)
  rw [coordinatePartials_eq_iteratedFDeriv hb,
    B.iteratedFDeriv_comp_left hc.contDiffAt (by simp)]
  have hA := A.toContinuousLinearMap.iteratedFDeriv_comp_right hh
    (WithLp.ofLp y) (i := l.length) (by simp)
  simp only [ContinuousLinearEquiv.coe_coe] at hA
  rw [hA]
  rfl

theorem tupleJet_derivativesInChart {n : ℕ} {M : Type*} [TopologicalSpace M]
    [ChartedSpace (V n) M]
    (f : C^∞⟮𝓘(ℝ,V n), M; 𝓘(ℝ,V 1), V 1⟯)
    (e : OpenPartialHomeomorph M (V n))
    (he : e ∈ IsManifold.maximalAtlas 𝓘(ℝ,V n) ∞ M) {x : M} (hx : x ∈ e.source) :
    tupleJet n (derivativesInChart e 2 f x).2 = chartScalarJet f e x := by
  obtain ⟨h,hh,hg⟩ := Jets.Ordinary.exists_global_smooth_of_contDiffOn
    e.open_target (e.map_source hx) (contDiffOn_inChart f e he)
  have ht : (fun k : Fin 3 => iteratedFDeriv ℝ k.val h (e x)) =
      (derivativesInChart e 2 f x).2 := by
    funext k
    exact (hg.iteratedFDeriv ℝ k.val).eq_of_nhds
  rw [← ht, tupleJet_eq_jetAt h hh]
  apply (Exceptional.jetAt_eventuallyEq (s := 2) ?_).eq_of_nhds
  have hA : Tendsto (fun z : Fin n → ℝ => WithLp.toLp 2 z)
      (𝓝 (WithLp.ofLp (e x))) (𝓝 (e x)) :=
    (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin n => ℝ)).symm.continuous.continuousAt.tendsto
  filter_upwards [hg.comp_tendsto hA] with z hz
  exact congrArg (fun w : V 1 => (WithLp.ofLp w : Fin 1 → ℝ)) hz

end GenericRigidity.ScalarJetOpenness
