module

public import GenericRigidity.Gluing.DenseDerivative
public import GenericRigidity.Gluing.Frames

/-! # Gluing locally reconstructed motions across a dense set

The local reconstruction hypothesis in the final theorem is a statement about a
smooth matrix field on each neighborhood. It does not assert constancy, global
orthogonality, or genericity. The dense local motions determine these fields;
their derivatives and the translation field then extend across the exceptional
set. The source need not be compact or nonempty.
-/

@[expose] public section

open Set Filter
open scoped Topology Manifold

namespace GenericRigidity.Gluing

section Topological

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
  {s U : Set X} {f g : X → Y}

/-- A dense equality restricts to any open domain of continuity. -/
theorem eqOn_open_of_dense (hs : Dense s) (hU : IsOpen U)
    (hf : ContinuousOn f U) (hg : ContinuousOn g U) (heq : EqOn f g (U ∩ s)) :
    EqOn f g U :=
  heq.of_subset_closure hf hg inter_subset_left
    (fun x hx => hU.inter_closure ⟨hx, hs x⟩)

end Topological

variable {E F M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [TopologicalSpace M] [ChartedSpace E M]

/-- Local smooth fields agreeing only on a dense set glue uniquely on their open cover.
There is no local finiteness or compactness requirement for this sheaf property. -/
theorem exists_contMDiff_of_dense_compatible {ι : Type*} {n : WithTop ℕ∞}
    {s : Set M} (hs : Dense s) {U : ι → Set M} (hU : ∀ i, IsOpen (U i))
    (hcover : ∀ x, ∃ i, x ∈ U i) {A : ι → M → F}
    (hA : ∀ i, ContMDiffOn 𝓘(ℝ, E) 𝓘(ℝ, F) n (A i) (U i))
    (hcompat : ∀ i j x, x ∈ U i → x ∈ U j → x ∈ s → A i x = A j x) :
    ∃ a : M → F, ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) n a ∧
      ∀ i, EqOn a (A i) (U i) := by
  classical
  have hoverlap (i j : ι) : EqOn (A i) (A j) (U i ∩ U j) :=
    eqOn_open_of_dense hs ((hU i).inter (hU j))
      ((hA i).continuousOn.mono inter_subset_left)
      ((hA j).continuousOn.mono inter_subset_right)
      (fun x hx => hcompat i j x hx.1.1 hx.1.2 hx.2)
  choose k hk using hcover
  let a : M → F := fun x => A (k x) x
  have hmatch (i : ι) : EqOn a (A i) (U i) := by
    intro x hx
    exact hoverlap (k x) i ⟨hk x, hx⟩
  refine ⟨a, ?_, hmatch⟩
  apply contMDiff_of_locally_contMDiffOn
  intro x
  exact ⟨U (k x), hU (k x), hk x, (hA (k x)).congr (hmatch (k x))⟩

variable [IsManifold 𝓘(ℝ, E) 1 M] [FiniteDimensional ℝ F]

/-- Dense local Euclidean motions extend globally if their linear parts can be
reconstructed by C¹ matrix fields near every point. In applications those fields
are obtained from spanning first and second derivatives, not supplied as motions.

The reconstruction captures every germ of a local motion, including at points
outside the chosen dense set. It is allowed to vary on its neighborhood. -/
theorem exists_global_motion_of_local_reconstruction [PreconnectedSpace M]
    {f g : M → F} (hf : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 f)
    (hg : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 g) {s : Set M} (hs : Dense s)
    (hlocal : ∀ x ∈ s, ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F,
      g =ᶠ[𝓝 x] fun y => Q (f y) + b)
    (hreconstruct : ∀ x : M, ∃ A : M → F →L[ℝ] F,
      ∀ᶠ y in 𝓝 x,
        ContMDiffAt 𝓘(ℝ, E) 𝓘(ℝ, F →L[ℝ] F) 1 A y ∧
        ∀ (Q : F ≃ₗᵢ[ℝ] F) (b : F),
          (g =ᶠ[𝓝 y] fun z => Q (f z) + b) → A y = Q.toContinuousLinearEquiv) :
    ∃ Q : F ≃ₗᵢ[ℝ] F, ∃ b : F, ∀ x, g x = Q (f x) + b := by
  classical
  choose A hA using hreconstruct
  have hneighborhood (x : M) : ∃ U : Set M, IsOpen U ∧ x ∈ U ∧
      ∀ y ∈ U, ContMDiffAt 𝓘(ℝ, E) 𝓘(ℝ, F →L[ℝ] F) 1 (A x) y ∧
        ∀ (Q : F ≃ₗᵢ[ℝ] F) (b : F),
          (g =ᶠ[𝓝 y] fun z => Q (f z) + b) → A x y = Q.toContinuousLinearEquiv := by
    obtain ⟨U, hsub, hopen, hx⟩ := mem_nhds_iff.mp (hA x)
    exact ⟨U, hopen, hx, hsub⟩
  choose U hU hxU hfit using hneighborhood
  obtain ⟨a, ha, hmatch⟩ := exists_contMDiff_of_dense_compatible hs hU
    (fun x => ⟨x, hxU x⟩)
    (fun i y hy => (hfit i y hy).1.contMDiffWithinAt)
    (by
      intro i j y hi hj hy
      obtain ⟨Q, b, hQ⟩ := hlocal y hy
      exact ((hfit i y hi).2 Q b hQ).trans ((hfit j y hj).2 Q b hQ).symm)
  have hcapture (y : M) (Q : F ≃ₗᵢ[ℝ] F) (b : F)
      (hQ : g =ᶠ[𝓝 y] fun z => Q (f z) + b) : a y = Q.toContinuousLinearEquiv :=
    (hmatch y (hxU y)).trans ((hfit y y (hxU y)).2 Q b hQ)
  have hconstant (x : M) (Q : F ≃ₗᵢ[ℝ] F) (b : F)
      (hQ : g =ᶠ[𝓝 x] fun z => Q (f z) + b) :
      a =ᶠ[𝓝 x] fun _ => (Q.toContinuousLinearEquiv : F →L[ℝ] F) := by
    filter_upwards [eventually_eventually_nhds.mpr hQ] with y hy
    exact hcapture y Q b hy
  have hazero : ∀ x ∈ s, mfderiv 𝓘(ℝ, E) 𝓘(ℝ, F →L[ℝ] F) a x = 0 := by
    intro x hx
    obtain ⟨Q, b, hQ⟩ := hlocal x hx
    exact mfderiv_zero_of_eventually_const (hconstant x Q b hQ)
  have haeq := eq_of_dense_mfderiv_zero ha hs hazero
  let t : M → F := fun x => g x - a x (f x)
  have ht : ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, F) 1 t :=
    (show ContDiff ℝ 1 (fun z : F × F => z.1 - z.2) from
      contDiff_fst.sub contDiff_snd).comp_contMDiff (hg.prodMk_space (ha.clm_apply hf))
  have htzero : ∀ x ∈ s, mfderiv 𝓘(ℝ, E) 𝓘(ℝ, F) t x = 0 := by
    intro x hx
    obtain ⟨Q, b, hQ⟩ := hlocal x hx
    apply mfderiv_zero_of_eventually_const (a := b)
    filter_upwards [hQ, hconstant x Q b hQ] with y hy hya
    simp [t, hy, hya]
  have hteq := eq_of_dense_mfderiv_zero ht hs htzero
  have hnorm : ∀ x ∈ s, ∀ v, ‖a x v‖ = ‖v‖ := by
    intro x hx v
    obtain ⟨Q, b, hQ⟩ := hlocal x hx
    rw [hcapture x Q b hQ]
    exact Q.norm_map v
  cases isEmpty_or_nonempty M with
  | inl hempty =>
    exact ⟨LinearIsometryEquiv.refl ℝ F, 0, fun x => isEmptyElim x⟩
  | inr hnonempty =>
    let x₀ : M := Classical.choice hnonempty
    refine ⟨orthogonalOfDense hs ha.continuous hnorm x₀, t x₀, ?_⟩
    intro x
    change g x = a x₀ (f x) + t x₀
    calc
      g x = a x (f x) + t x := by simp [t]
      _ = a x₀ (f x) + t x₀ := by rw [haeq x x₀, hteq x x₀]

end GenericRigidity.Gluing
