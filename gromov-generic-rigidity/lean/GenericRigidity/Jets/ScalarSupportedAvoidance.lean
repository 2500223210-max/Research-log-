module

public import GenericRigidity.Jets.ScalarParameterAvoidance
public import GenericRigidity.Jets.CoordinatorTaylorAdapter
public import GenericRigidity.Global.ScalarJetRigidity

/-! Strong-Whitney approximation on one compact chart block by a supported
scalar Taylor perturbation with nonzero first or second ordinary derivative. -/

@[expose] public noncomputable section
namespace GenericRigidity.Jets.ScalarSupportedAvoidance

open Set Filter Ordinary Whitney ScalarCriticalJet ScalarParameterAvoidance
open scoped Manifold ContDiff Topology

local notation "V" n:max => EuclideanSpace ℝ (Fin n)
local notation "X" n:max => PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin n => ℝ)
variable {n : ℕ} {M ι : Type*} [TopologicalSpace M] [ChartedSpace (V n) M]
local notation "S" => C^∞⟮𝓘(ℝ,V n),M;𝓘(ℝ,V 1),V 1⟯
local notation "A" => Jets.OrdinaryJet n 1 2

theorem dense_block_parameters (hn : 2 ≤ n) (C : CompactChartCover ι (V n) M) (i : ι)
    (f : S) (P : TaylorPerturbation C i (X n).toContinuousLinearMap
      (X 1).symm.toContinuousLinearMap 2 f) :
    Dense {a : A | ∀ x ∈ C.block i, chartScalarJet (P.family a) (C.chart i) x ∉ critical n 2} := by
  let e := C.chart i
  let W := (X n).symm ⁻¹' e.target
  let F := blockChartMap (X n) (X 1).symm e f
  have hW : IsOpen W := e.open_target.preimage (X n).symm.continuous
  have hF : ContDiffOn ℝ ∞ F W := (X 1).contDiff.comp_contDiffOn
    ((contDiffOn_inChart f e (C.compatible i)).comp (X n).symm.contDiff.contDiffOn (fun _ h => h))
  have hv : (fun y (_ : Fin 1) => F y 0) = F := by
    funext y a
    rw [Subsingleton.elim a 0]
  apply (dense_nonzero_derivative hn hW (fun y => F y 0) (contDiffOn_pi.mp hF 0)).mono
  intro a ha x hx hc
  have hy : (X n) (e x) ∈ W := by
    change (X n).symm ((X n) (e x)) ∈ e.target
    simpa using e.map_source (C.block_subset_source i hx)
  obtain ⟨j,hj⟩ := ha ((X n) (e x)) hy
  rw [hv, jetAt_add_parameterPolynomial_on 2 hW hy hF,
    parameterJetEquiv_eq_translateJet] at hj
  have he := jetAt_blockChartMap_perturbation P a hx
  have hzero := congrFun (LinearMap.mem_ker.mp hc) j
  change jetAt 2 (blockChartMap (X n) (X 1).symm e (P.family a)) ((X n) (e x)) 0 j.val = 0 at hzero
  rw [he] at hzero
  exact hj hzero

theorem exists_supported_small (hn : 2 ≤ n) (C : CompactChartCover ι (V n) M) (i : ι)
    (f : S) (P : TaylorPerturbation C i (X n).toContinuousLinearMap
      (X 1).symm.toContinuousLinearMap 2 f) (δ : ℝ) (hδ : 0 < δ)
    {N : Set S} (hN : N ∈ @nhds S (strongTopology (V n) M (V 1)) f) :
    ∃ a : A, ‖a‖ < δ ∧ P.family a ∈ N ∧
      (∀ x ∈ C.block i, chartScalarJet (P.family a) (C.chart i) x ∉ critical n 2) ∧
      EqOn (P.family a : M → V 1) f (C.outer i)ᶜ := by
  let := strongTopology (V n) M (V 1)
  have ht := P.continuous_family.tendsto (0 : A)
  rw [P.zero_eq] at ht
  have hnear := inter_mem (Metric.ball_mem_nhds (0 : A) hδ) (ht hN)
  obtain ⟨a,⟨ha,hab⟩,hfam⟩ := (mem_closure_iff_nhds.mp (dense_block_parameters hn C i f P 0)) _ hnear
  exact ⟨a,by simpa using ha,hab,hfam,fun x hx => P.eq_outside a x hx⟩

theorem mem_closure_supported [T2Space M] [SecondCountableTopology M] [IsManifold 𝓘(ℝ,V n) ∞ M]
    (hn : 2 ≤ n) (C : CompactChartCover ι (V n) M) (i : ι) (f : S) :
    f ∈ closure[strongTopology (V n) M (V 1)] {g : S |
      (∀ x ∈ C.block i, chartScalarJet g (C.chart i) x ∉ critical n 2) ∧
      EqOn (g : M → V 1) f (C.outer i)ᶜ} := by
  let := strongTopology (V n) M (V 1)
  apply mem_closure_iff_nhds.mpr
  intro N hN
  obtain ⟨P⟩ := C.nonempty_euclideanTaylorPerturbation i 2 f
  obtain ⟨a,_,ha,hgood,hout⟩ := exists_supported_small hn C i f P 1 zero_lt_one hN
  exact ⟨P.family a,ha,hgood,hout⟩

end GenericRigidity.Jets.ScalarSupportedAvoidance
