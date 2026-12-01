module

public import GenericRigidity.Local.GenericElimination

@[expose] public section
noncomputable section
namespace GenericRigidity.Local

open GenericRigidity.Jets MvPolynomial Set
open scoped Topology ContDiff

variable {n q : ℕ}

theorem affineJetFamily_range_eq (s : ℕ) (F : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) :
    range (affineJetFamily (jetAt s F x)) =
      insert (jetAt s (fun _ => fun _ : Fin 1 => (1 : ℝ)) x 0) (range (jetAt s F x)) := by
  have hc : affineJetFamily (jetAt s F x) none =
      jetAt s (fun _ => fun _ : Fin 1 => (1 : ℝ)) x 0 :=
    funext fun α => (smoothCoordinate_one s x α).symm
  ext b
  constructor
  · rintro ⟨_ | a, rfl⟩
    · exact Or.inl hc
    · exact Or.inr ⟨a,rfl⟩
  · rintro (rfl | ⟨a,rfl⟩)
    · exact ⟨none,hc⟩
    · exact ⟨some a,rfl⟩

theorem scalarJet_mem_affineSpan_of_residual_zero (I : Fin q ↪ DerivativeRow n) (d : ℕ)
    {F : (Fin n → ℝ) → Fin q → ℝ} {u : (Fin n → ℝ) → ℝ} {U : Set (Fin n → ℝ)}
    (ho : IsOpen U) {x : Fin n → ℝ} (hx : x ∈ U)
    (hF : ContDiffOn ℝ ∞ F U) (hu : ContDiffOn ℝ ∞ u U) (hI : selectedDet I F x ≠ 0)
    (hk : LinearMap.ker (evaluatedProlongation I d (jetAt (2+d) F x)).mulVecLin =
      Submodule.span ℝ (range (affineJetFamily (jetAt (2+d) F x))))
    (hr : ∀ r z, z ∈ U → eliminatedOnMaps I F u r z = 0) :
    (fun β : JetIndex n (2+d) => smoothCoordinate u x β.val) ∈
      Submodule.span ℝ (range (affineJetFamily (jetAt (2+d) F x))) := by
  let V := U ∩ (selectedDet I F) ⁻¹' ({0}ᶜ : Set ℝ)
  have hV : IsOpen V := (contDiffOn_selectedDet ho I hF).continuousOn.isOpen_inter_preimage
    ho isClosed_singleton.isOpen_compl
  have hxV : x ∈ V := ⟨hx,hI⟩
  rw [← hk]
  apply (evaluatedProlongation_kernel_iff_on I d hV hxV
    (hF.mono inter_subset_left) (hu.mono inter_subset_left) (fun _ hz => hz.2)).mpr
  intro r
  apply (vanishesToOrder_congr (g := fun _ => 0)
    (Filter.eventually_of_mem (ho.mem_nhds hx) fun z hz => hr r z hz) d).mpr
  intro α _
  exact congrFun (coordinatePartials_zero_fun α.toMultiset.toList) x

/-- A single ordinary-jet polynomial guarantees recovery for each smooth competitor
component whose scalar residual vanishes on the source-open set. -/
theorem exists_graphScalarJetRecoveryPolynomial {k : ℕ} (e : ScalarModel.Var k ≃ Fin n)
    (τ : (ScalarModel.Var k ⊕ Graph.Vertical k) ≃ Fin q) :
    let d := k+2
    let I := Graph.modelRows e τ
    let F₀ := jetAt (2+d) (Graph.modelMap e τ) (fun _ => 1)
    ∃ P : MvPolynomial (JetVariable n q (2+d)) ℝ, P ≠ 0 ∧
      eval (Function.uncurry F₀) P ≠ 0 ∧
      ∀ {F G : (Fin n → ℝ) → Fin q → ℝ} {U : Set (Fin n → ℝ)}, IsOpen U →
        ∀ {x : Fin n → ℝ}, x ∈ U → ContDiffOn ℝ ∞ F U → ContDiffOn ℝ ∞ G U →
        eval (Function.uncurry (jetAt (2+d) F x)) P ≠ 0 → ∀ j,
        (∀ r z, z ∈ U → eliminatedOnMaps I F (fun y => G y j) r z = 0) →
        jetAt (2+d) G x j ∈ Submodule.span ℝ (insert
          (jetAt (2+d) (fun _ => fun _ : Fin 1 => (1 : ℝ)) x 0)
          (range (jetAt (2+d) F x))) := by
  obtain ⟨P,hP,h₀,hgood⟩ := exists_graphEliminationPolynomial e τ
  refine ⟨P,hP,h₀,?_⟩
  intro F G U ho x hx hF hG hPx j hr
  obtain ⟨hI,hk⟩ := hgood (jetAt (2+(k+2)) F x) hPx
  rw [← affineJetFamily_range_eq]
  exact scalarJet_mem_affineSpan_of_residual_zero _ _ ho hx hF ((contDiffOn_pi.mp hG) j) hI hk hr

end GenericRigidity.Local
