module

public import GenericRigidity.Local.KernelChartCoordinates
public import GenericRigidity.Local.OrdinaryRigidity
public import GenericRigidity.Jets.LocalSmoothJet
public import GenericRigidity.Jets.TotalDerivative

/-! # Actual local motions on the finite scalar-kernel chart -/

@[expose] public noncomputable section

namespace GenericRigidity.LocalRigidity.GraphRows

open Set Filter MvPolynomial
open scoped Topology ContDiff Manifold

/-- The partition, polynomial, and validity statement proved on the graph chart. -/
structure ScalarKernelChart (k : ℕ) where
  partition : Fin (modelTarget k) ⊕ Equation k ≃ PackedDerivativeRow (k+2)
  polynomial : MvPolynomial (PrimaryParameter (k+2) (modelTarget k) (k+4)) ℝ
  nonzero : polynomial ≠ 0
  at_model : eval (Function.uncurry (primaryModelJet k)) polynomial ≠ 0
  regular (J : Jets.OrdinaryJet (k+2) (modelTarget k) (k+4))
      (hJ : eval (Function.uncurry J) polynomial ≠ 0) :
    eval (Function.uncurry J) (primaryPolynomial (pivotJetPolynomial (k+4)
        (unpackDerivativeRow ∘ partition))) ≠ 0 ∧
      ∀ x : Fin (k+2) → ℝ,
        (evalMatrix (primaryProlongation (k+2) (unpackDerivativeRow ∘ partition))
          (Function.uncurry J)).mulVecLin.ker =
          Submodule.span ℝ (insert (Jets.jetAt (k+4) (fun _ ↦ fun _ : Fin 1 ↦ (1 : ℝ)) x 0) (range J))

/-- Fix witnesses of the proved concrete chart existence theorem. -/
def scalarKernelChart (k : ℕ) : ScalarKernelChart k := Classical.choice (by
  obtain ⟨e, P, hp, hm, h⟩ := exists_primary_graph_scalar_kernel_chart k
  exact ⟨⟨e, P, hp, hm, h⟩⟩)

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F] {k n q D : ℕ}

/-- The actual primary jet in the explicitly given source and target coordinates. -/
def coordinateJetAt (D : ℕ) (c : E ≃L[ℝ] (Fin n → ℝ)) (b : F ≃L[ℝ] (Fin q → ℝ))
    (f : E → F) (x : E) : Jets.OrdinaryJet n q D := Jets.jetAt D (b ∘ f ∘ c.symm) (c x)

/-- The concrete scalar operator on the fixed chart. -/
def scalarChartOperator (k : ℕ) (J : Jets.OrdinaryJet (k+2) (modelTarget k) (k+4)) :=
  (evalMatrix (primaryProlongation (k+2) (unpackDerivativeRow ∘ (scalarKernelChart k).partition))
    (Function.uncurry J)).mulVecLin

private theorem continuousAt_eval_jetAt_on (P : MvPolynomial (PrimaryParameter n q D) ℝ)
    {f : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)} (hU : IsOpen U)
    (hf : ContDiffOn ℝ ∞ f U) {x : Fin n → ℝ} (hx : x ∈ U) :
    ContinuousAt (fun y ↦ eval (Function.uncurry (Jets.jetAt D f y)) P) x := by
  obtain ⟨g, hg, hfg⟩ := exists_global_smooth_germ_of_contDiffOn hU hf hx
  have hj : ∀ᶠ y in 𝓝 x, ∀ a α, Jets.jetAt D f y a α = Jets.jetAt D g y a α :=
    eventually_all.mpr fun a ↦ eventually_all.mpr fun α ↦ Jets.coordinatePartials_eventuallyEq
      (hfg.mono (fun _ h ↦ congrFun h a)) α.val.toMultiset.toList
  apply (Jets.contDiff_eval_jetAt P hg).continuous.continuousAt.congr_of_eventuallyEq
  filter_upwards [hj] with y hy
  rw [show Jets.jetAt D f y = Jets.jetAt D g y from _root_.funext fun a ↦ _root_.funext (hy a)]

omit [FiniteDimensional ℝ F] in
private theorem coordinate_iteratedFDeriv (c : E ≃L[ℝ] (Fin n → ℝ)) (b : F ≃L[ℝ] (Fin q → ℝ))
    (f : E → F) (x : E) (hf : ContDiffAt ℝ ∞ f x) (m : ℕ) (v : Fin m → Fin n → ℝ) :
    iteratedFDeriv ℝ m (b ∘ f ∘ c.symm) (c x) v =
      b (iteratedFDeriv ℝ m f x (fun i ↦ c.symm (v i))) := by
  have hs := c.symm.iteratedFDerivWithin_comp_right f (s := univ) uniqueDiffOn_univ
    (x := c x) (mem_univ _) m
  have hg : ContDiffAt ℝ ∞ (f ∘ c.symm) (c x) :=
    (by simpa using hf : ContDiffAt ℝ ∞ f (c.symm (c x))).comp _ c.symm.contDiff.contDiffAt
  change iteratedFDeriv ℝ m (b.toContinuousLinearMap ∘ (f ∘ c.symm)) (c x) v = _
  rw [b.toContinuousLinearMap.iteratedFDeriv_comp_left hg (by simp)]
  have hh := congrArg (fun M => M v) hs
  simpa [iteratedFDerivWithin_univ] using congrArg b hh

omit [FiniteDimensional ℝ F] in
/-- Coordinate conjugation of every actual first or second derivative column. -/
theorem coordinate_derivativeColumn (c : E ≃L[ℝ] (Fin n → ℝ)) (b : F ≃L[ℝ] (Fin q → ℝ))
    (f : E → F) (x : E) (hf : ContDiffAt ℝ ∞ f x) (r : DerivativeRow n) :
    Globalization.derivativeColumn (fun i ↦ Pi.single i (1 : ℝ)) (b ∘ f ∘ c.symm) (c x) r =
    b (Globalization.derivativeColumn (fun i ↦ c.symm (Pi.single i (1 : ℝ))) f x r) := by
  rcases r with i|⟨i,j⟩
  · simpa [Globalization.derivativeColumn, iteratedFDeriv_one_apply]
      using coordinate_iteratedFDeriv c b f x hf 1 ![Pi.single i (1 : ℝ)]
  · have heq : (fun h : Fin 2 ↦ c.symm (![Pi.single i (1 : ℝ), Pi.single j (1 : ℝ)] h)) =
        ![c.symm (Pi.single i (1 : ℝ)), c.symm (Pi.single j (1 : ℝ))] := by
      funext h
      fin_cases h <;> rfl
    simpa [Globalization.derivativeColumn, heq]
      using coordinate_iteratedFDeriv c b f x hf 2 ![Pi.single i (1 : ℝ), Pi.single j (1 : ℝ)]

omit [FiniteDimensional ℝ F] in
/-- A regular coordinate jet on the marked graph chart implies true derivative
spanning after transport back to the original source and target norms. -/
theorem derivativeColumn_span_of_scalarChart (c : E ≃L[ℝ] (Fin (k+2) → ℝ))
    (b : F ≃L[ℝ] (Fin (modelTarget k) → ℝ)) {f : E → F} {U : Set E}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) {x : E} (hx : x ∈ U)
    (hP : eval (Function.uncurry (coordinateJetAt (k+4) c b f x)) (scalarKernelChart k).polynomial ≠ 0) :
    Submodule.span ℝ (range (Globalization.derivativeColumn (fun i ↦ c.symm (Pi.single i (1 : ℝ))) f x)) = ⊤ := by
  let V := c.symm ⁻¹' U
  have hV : IsOpen V := hU.preimage c.symm.continuous
  have hcx : c x ∈ V := by simpa [V] using hx
  have hfc : ContDiffOn ℝ ∞ (b ∘ f ∘ c.symm) V :=
    (hf.comp_continuousLinearMap c.symm.toContinuousLinearMap).continuousLinearMap_comp b.toContinuousLinearMap
  have hp := ((scalarKernelChart k).regular _ hP).1
  have hs := derivativeColumn_span_of_primaryPivot _ (by omega : 2 ≤ k+4) hV hfc hcx hp
  apply (Submodule.map_eq_top_iff (e := b.toLinearEquiv)).mp
  rw [Submodule.map_span, ← Set.range_comp]
  convert hs using 3
  exact _root_.funext (fun r ↦ (coordinate_derivativeColumn c b f x (hf.contDiffAt (hU.mem_nhds hx)) r).symm)


/-- At a regular center, componentwise membership in the concrete scalar operator
on an open patch and equal tangent metrics give an orthogonal motion near the center. -/
theorem exists_local_motion_of_scalarChart_kernel (c : E ≃L[ℝ] (Fin (k+2) → ℝ))
    (b : F ≃L[ℝ] (Fin (modelTarget k) → ℝ)) {f g : E → F} {U : Set E}
    (hU : IsOpen U) (hf : ContDiffOn ℝ ∞ f U) (hg : ContDiffOn ℝ ∞ g U) {x : E} (hx : x ∈ U)
    (hP : eval (Function.uncurry (coordinateJetAt (k+4) c b f x)) (scalarKernelChart k).polynomial ≠ 0)
    (hker : ∀ y ∈ U, ∀ j, coordinateJetAt (k+4) c b g y j ∈
      (scalarChartOperator k (coordinateJetAt (k+4) c b f y)).ker)
    (hmetric : ∀ y ∈ U, ∀ i j : Fin (k+2),
      inner ℝ (fderiv ℝ g y (c.symm (Pi.single i 1))) (fderiv ℝ g y (c.symm (Pi.single j 1))) =
      inner ℝ (fderiv ℝ f y (c.symm (Pi.single i 1))) (fderiv ℝ f y (c.symm (Pi.single j 1)))) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ v : F, g =ᶠ[𝓝 x] fun y ↦ Q (f y) + v := by
  let good := fun y ↦ eval (Function.uncurry (coordinateJetAt (k+4) c b f y)) (scalarKernelChart k).polynomial
  have hc : ContinuousAt good x := by
    have hf' : ContDiffOn ℝ ∞ (b ∘ f ∘ c.symm) (c.symm ⁻¹' U) :=
      (hf.comp_continuousLinearMap c.symm.toContinuousLinearMap).continuousLinearMap_comp b.toContinuousLinearMap
    exact (continuousAt_eval_jetAt_on _ (hU.preimage c.symm.continuous) hf' (by simpa using hx)).comp c.continuousAt
  obtain ⟨W, hWsub, hW, hxW⟩ := mem_nhds_iff.mp (inter_mem (hU.mem_nhds hx) (hc.eventually_ne hP))
  have hWU : W ⊆ U := fun y hy ↦ (hWsub hy).1
  apply exists_local_motion_of_ordinary_jet_span (fun i ↦ c.symm (Pi.single i (1 : ℝ))) c b
    (by omega : 3 ≤ k+4) hW hxW (hf.mono hWU) (hg.mono hWU)
    (derivativeColumn_span_of_scalarChart c b hU hf hx hP)
  · intro y hy j
    have h := hker y (hWU hy) j
    change _ ∈ (evalMatrix (primaryProlongation _ _) _).mulVecLin.ker at h
    rw [((scalarKernelChart k).regular _ (hWsub hy).2).2 (c y)] at h
    exact h
  · exact fun y hy ↦ hmetric y (hWU hy)

variable {M : Type*} [TopologicalSpace M] [ChartedSpace E M]

/-- The chart theorem uses the actual manifold pullback metrics and gives a motion
germ at the original point. The chart determinant is needed only at that point. -/
theorem exists_motion_germ_of_scalarChart_kernel (c : E ≃L[ℝ] (Fin (k+2) → ℝ))
    (b : F ≃L[ℝ] (Fin (modelTarget k) → ℝ))
    (f g : C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯) (hmetric : pullbackMetric g = pullbackMetric f)
    (e : OpenPartialHomeomorph M E) {x : M} (hx : x ∈ e.source)
    (he : ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, E) ∞ e.symm e.target)
    {U : Set E} (hU : IsOpen U) (hxU : e x ∈ U) (hUt : U ⊆ e.target)
    (hP : eval (Function.uncurry (coordinateJetAt (k+4) c b (f ∘ e.symm) (e x))) (scalarKernelChart k).polynomial ≠ 0)
    (hker : ∀ y ∈ U, ∀ j, coordinateJetAt (k+4) c b (g ∘ e.symm) y j ∈
      (scalarChartOperator k (coordinateJetAt (k+4) c b (f ∘ e.symm) y)).ker) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ v : F, (g : M → F) =ᶠ[𝓝 x] fun y ↦ Q (f y) + v := by
  have hf : ContDiffOn ℝ ∞ (f ∘ e.symm) U := (f.contMDiff.comp_contMDiffOn he).contDiffOn.mono hUt
  have hg : ContDiffOn ℝ ∞ (g ∘ e.symm) U := (g.contMDiff.comp_contMDiffOn he).contDiffOn.mono hUt
  obtain ⟨Q, v, hQ⟩ := exists_local_motion_of_scalarChart_kernel c b hU hf hg hxU hP hker
    (fun y hy i j ↦ inner_fderiv_comp_eq_of_pullbackMetric_eq g f hmetric
      ((he.contMDiffAt (e.open_target.mem_nhds (hUt hy))).mdifferentiableAt (by simp))
      (c.symm (Pi.single i 1)) (c.symm (Pi.single j 1)))
  exact ⟨Q, v, (e.eventually_nhds' (fun y ↦ g y = Q (f y) + v) hx).mp hQ⟩

end GenericRigidity.LocalRigidity.GraphRows
