module

public import GenericRigidity.Jets.SmoothJet
public import GenericRigidity.Local.ScalarToVector
public import GenericRigidity.Reuse
public import Mathlib.Data.List.OfFn

/-! # From ordinary multiindices to all ordered derivative evaluations -/

@[expose] public section

open Filter Set
open scoped Topology ContDiff

namespace GenericRigidity.LocalRigidity

variable {n q r D : ℕ}

/-- The ordinary coordinate that represents a given word of bounded length. -/
noncomputable def indexOfBasisWord (k : Fin (D + 1)) (w : Fin k.val → Fin n) :
    Jets.JetIndex n D :=
  ⟨((List.ofFn w : List (Fin n)) : Multiset (Fin n)).toFinsupp, by
    change ((List.ofFn w : Multiset (Fin n)).toFinsupp.sum (fun _ => id)) ≤ D
    rw [Multiset.toFinsupp_sum_eq]
    simpa using (Nat.le_of_lt_succ k.isLt)⟩

/-- Duplicate each ordinary coordinate along all basis words with its multiplicities. -/
noncomputable def ordinaryToWord (n D : ℕ) :
    (Jets.JetIndex n D → ℝ) →ₗ[ℝ] (∀ k : Fin (D + 1), (Fin k.val → Fin n) → ℝ) where
  toFun J k w := J (indexOfBasisWord k w)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

private theorem list_wordDirections (l : List (Fin n)) :
    List.ofFn (Jets.wordDirections l) = l.reverse.map (fun i => Pi.single i (1 : ℝ)) := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    rw [Jets.wordDirections, List.ofFn_succ']
    simp [Fin.snoc_castSucc, Fin.snoc_last, ih, List.concat_eq_append]

private theorem iteratedFDeriv_congr_word {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] (u : E → F) (x : E) {k l : ℕ}
    (v : Fin k → E) (w : Fin l → E) (h : List.ofFn v = List.ofFn w) :
    iteratedFDeriv ℝ k u x v = iteratedFDeriv ℝ l u x w := by
  have heq : k = l := by simpa using congrArg List.length h
  subst l
  rw [List.ofFn_injective h]

/-- For a globally smooth map the primary ordinary coordinates yield the full word jet. -/
theorem ordinaryToWord_jetAt {F : (Fin n → ℝ) → Fin q → ℝ} (hF : ContDiff ℝ ∞ F)
    (a : Fin q) (x : Fin n → ℝ) :
    ordinaryToWord n D (Jets.jetAt D F x a) =
      basisWordJet D (Pi.basisFun ℝ (Fin n)) (fun y => F y a) x := by
  funext k w
  let l := (List.ofFn w).reverse
  have hm : (l : Multiset (Fin n)) = (List.ofFn w : List (Fin n)) := by simp [l]
  have hbound : Jets.order (l : Multiset (Fin n)).toFinsupp ≤ D :=
    by rw [hm]; exact (indexOfBasisWord k w).property
  have hjet := Jets.coordinatePartials_eq_jetAt hF a l x hbound
  have hle : (⟨(l : Multiset (Fin n)).toFinsupp, hbound⟩ : Jets.JetIndex n D) =
      indexOfBasisWord k w := Subtype.ext (congrArg Multiset.toFinsupp hm)
  change Jets.jetAt D F x a (indexOfBasisWord k w) = _
  rw [← hle, ← hjet, Jets.coordinatePartials_eq_iteratedFDeriv ((contDiff_pi.mp hF) a)]
  apply iteratedFDeriv_congr_word
  rw [list_wordDirections]
  simp [l, Function.comp_def]

private theorem coordinatePartials_germ {f g : (Fin n → ℝ) → ℝ} {x : Fin n → ℝ}
    (h : f =ᶠ[𝓝 x] g) (l : List (Fin n)) :
    Jets.coordinatePartials f l =ᶠ[𝓝 x] Jets.coordinatePartials g l := by
  induction l generalizing f g with
  | nil => exact h
  | cons i l ih =>
    apply ih
    filter_upwards [h.fderiv (𝕜 := ℝ)] with y hy
    exact DFunLike.congr_fun hy _

/-- A smooth map on an open subset of a finite-dimensional normed space agrees near
each point with a globally smooth map into the same real normed target. -/
theorem exists_global_smooth_germ_of_contDiffOn {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] {f : E → F} {U : Set E}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) {x : E} (hx : x ∈ U) :
    ∃ g, ContDiff ℝ ∞ g ∧ f =ᶠ[𝓝 x] g := by
  obtain ⟨r, hr, hrU⟩ := Metric.nhds_basis_closedBall.mem_iff.mp (hU.mem_nhds hx)
  have hball : {x} ⊆ interior (Metric.closedBall x r) :=
    singleton_subset_iff.mpr (mem_interior_iff_mem_nhds.mpr (Metric.closedBall_mem_nhds x hr))
  obtain ⟨ρ, hρ, h1, h0, _⟩ := GenericRigidity.exists_smooth_cutoff isClosed_singleton hball
  refine ⟨fun y => ρ y • f y, contDiff_iff_contDiffAt.mpr (fun y ↦ ?_), ?_⟩
  · by_cases hy : y ∈ U
    · exact hρ.contDiffAt.smul (hf.contDiffAt (hU.mem_nhds hy))
    · have hout : y ∈ (Metric.closedBall x r)ᶜ := fun h => hy (hrU h)
      apply (contDiffAt_const (c := (0 : F))).congr_of_eventuallyEq
      filter_upwards [Metric.isClosed_closedBall.isOpen_compl.mem_nhds hout] with z hz
      simp [h0 z hz]
  · have h1' : ∀ᶠ y in 𝓝 x, ρ y = 1 := by simpa using h1
    filter_upwards [h1'] with y hy
    simp [hy]

/-- Smoothness on an open chart suffices. No behavior away from that chart is required. -/
theorem ordinaryToWord_jetAt_on {F : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) (hF : ContDiffOn ℝ ∞ F U) {x : Fin n → ℝ} (hx : x ∈ U) (a : Fin q) :
    ordinaryToWord n D (Jets.jetAt D F x a) =
      basisWordJet D (Pi.basisFun ℝ (Fin n)) (fun y => F y a) x := by
  obtain ⟨G, hG, hFG⟩ := exists_global_smooth_germ_of_contDiffOn hU hF hx
  have hcomp : (fun y => F y a) =ᶠ[𝓝 x] fun y => G y a :=
    hFG.mono fun _ hy => congrFun hy a
  have hj : Jets.jetAt D F x a = Jets.jetAt D G x a := by
    funext α
    exact (coordinatePartials_germ hcomp _).eq_of_nhds
  rw [hj, ordinaryToWord_jetAt hG]
  funext k w
  exact congrArg (fun M => M (fun i => Pi.basisFun ℝ (Fin n) (w i)))
    (hcomp.iteratedFDeriv ℝ k.val).eq_of_nhds.symm

/-- Linear reindexing transports the actual ordinary scalar-jet span to the basis-word
jet span of the same generators on a smooth coordinate patch. -/
theorem basisWordJet_mem_span_of_ordinary_jet_span {F : (Fin n → ℝ) → Fin q → ℝ}
    {G : (Fin n → ℝ) → Fin r → ℝ} {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    (hF : ContDiffOn ℝ ∞ F U) (hG : ContDiffOn ℝ ∞ G U) {x : Fin n → ℝ} (hx : x ∈ U) (j : Fin r)
    (hspan : Jets.jetAt D G x j ∈ Submodule.span ℝ
      (insert (Jets.jetAt D (fun _ => fun _ : Fin 1 => (1 : ℝ)) x 0) (range (Jets.jetAt D F x)))) :
    basisWordJet D (Pi.basisFun ℝ (Fin n)) (fun y => G y j) x ∈ Submodule.span ℝ
      (insert (basisWordJet D (Pi.basisFun ℝ (Fin n)) (fun _ => 1) x)
        (range (fun i => basisWordJet D (Pi.basisFun ℝ (Fin n)) (fun y => F y i) x))) := by
  have hm := Submodule.mem_map_of_mem (f := ordinaryToWord n D) hspan
  rw [Submodule.map_span, Set.image_insert_eq, ← Set.range_comp] at hm
  simpa only [Function.comp_def, ordinaryToWord_jetAt_on hU hF hx,
    ordinaryToWord_jetAt_on hU hG hx, ordinaryToWord_jetAt contDiff_const] using hm

/-- Actual scalar ordinary-jet span membership, on component maps in finite coordinates,
produces one linear map matching the vector Fréchet jets on all tuples of directions. -/
theorem exists_jet_match_of_ordinary_jet_span {F G : Type*}
    [NormedAddCommGroup F] [NormedSpace ℝ F] [NormedAddCommGroup G] [NormedSpace ℝ G]
    (fCoord : F ≃L[ℝ] (Fin q → ℝ)) (gCoord : G ≃L[ℝ] (Fin r → ℝ))
    {f : (Fin n → ℝ) → F} {g : (Fin n → ℝ) → G} {U : Set (Fin n → ℝ)}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U)
    {x : Fin n → ℝ} (hx : x ∈ U)
    (hspan : ∀ j, Jets.jetAt D (gCoord ∘ g) x j ∈ Submodule.span ℝ
      (insert (Jets.jetAt D (fun _ => fun _ : Fin 1 => (1 : ℝ)) x 0)
        (range (Jets.jetAt D (fCoord ∘ f) x)))) :
    ∃ L : F →L[ℝ] G, ∀ k : ℕ, 1 ≤ k → k ≤ D → ∀ v : Fin k → (Fin n → ℝ),
      iteratedFDeriv ℝ k g x v = L (iteratedFDeriv ℝ k f x v) := by
  apply exists_jet_match_of_scalar_jet_span (Pi.basisFun ℝ (Fin n)) fCoord gCoord
    ((hf.contDiffAt (hU.mem_nhds hx)).of_le (by simp))
    ((hg.contDiffAt (hU.mem_nhds hx)).of_le (by simp))
  intro j
  exact basisWordJet_mem_span_of_ordinary_jet_span hU
    (hf.continuousLinearMap_comp fCoord.toContinuousLinearMap)
    (hg.continuousLinearMap_comp gCoord.toContinuousLinearMap) hx j (hspan j)

private theorem iteratedFDeriv_comp_sourceEquiv {E X F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup X] [NormedSpace ℝ X]
    [NormedAddCommGroup F] [NormedSpace ℝ F] (c : E ≃L[ℝ] X) (f : E → F)
    (x : E) (k : ℕ) (v : Fin k → E) :
    iteratedFDeriv ℝ k (f ∘ c.symm) (c x) (fun i => c (v i)) = iteratedFDeriv ℝ k f x v := by
  have h := c.symm.iteratedFDerivWithin_comp_right f (s := univ) uniqueDiffOn_univ
    (x := c x) (mem_univ _) k
  simpa [iteratedFDerivWithin_univ] using congrArg (fun M => M (fun i => c (v i))) h

/-- The same implication on a chart with any linearly equivalent real coordinate model,
including the Euclidean model used in the manifold statement. -/
theorem exists_jet_match_of_ordinary_jet_span_in_coordinates {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    [NormedAddCommGroup G] [NormedSpace ℝ G]
    (c : E ≃L[ℝ] (Fin n → ℝ)) (fCoord : F ≃L[ℝ] (Fin q → ℝ)) (gCoord : G ≃L[ℝ] (Fin r → ℝ))
    {f : E → F} {g : E → G} {U : Set E} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U) {x : E} (hx : x ∈ U)
    (hspan : ∀ j, Jets.jetAt D (gCoord ∘ g ∘ c.symm) (c x) j ∈ Submodule.span ℝ
      (insert (Jets.jetAt D (fun _ => fun _ : Fin 1 => (1 : ℝ)) (c x) 0)
        (range (Jets.jetAt D (fCoord ∘ f ∘ c.symm) (c x))))) :
    ∃ L : F →L[ℝ] G, ∀ k : ℕ, 1 ≤ k → k ≤ D → ∀ v : Fin k → E,
      iteratedFDeriv ℝ k g x v = L (iteratedFDeriv ℝ k f x v) := by
  obtain ⟨L, hL⟩ := exists_jet_match_of_ordinary_jet_span fCoord gCoord
    (hU.preimage c.symm.continuous) (hf.comp_continuousLinearMap c.symm.toContinuousLinearMap)
    (hg.comp_continuousLinearMap c.symm.toContinuousLinearMap)
    (x := c x) (by simpa using hx) hspan
  refine ⟨L, fun k hk hD v ↦ ?_⟩
  have he := hL k hk hD (fun i => c (v i))
  exact (iteratedFDeriv_comp_sourceEquiv c g x k v).symm.trans
    (he.trans (congrArg L (iteratedFDeriv_comp_sourceEquiv c f x k v)))

end GenericRigidity.LocalRigidity
