module

public import GenericRigidity.Topology.RegularLevel
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.ToLin

/-! # Regular-level covers for triangular systems with bounded multiplicities -/

@[expose] public noncomputable section
namespace GenericRigidity.Exceptional
open Set
open scoped ContDiff Matrix

universe u
variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
variable {k d : ℕ}

private theorem exists_last_zero_before_nonzero (g : ℕ → ℝ) (h : g 0 = 0) (hd : g d ≠ 0) :
    ∃ r : Fin d, g r = 0 ∧ g (r.val + 1) ≠ 0 := by
  induction d with
  | zero => contradiction
  | succ d ih =>
    by_cases he : g d = 0
    · exact ⟨Fin.last d, he, hd⟩
    · obtain ⟨r, hr, hs⟩ := ih he
      exact ⟨r.castSucc, hr, hs⟩

/-- An endomorphism with lower triangular coordinate matrix and nonzero diagonal is invertible. -/
theorem isInvertible_of_lowerTriangular (L : (Fin k → ℝ) →L[ℝ] (Fin k → ℝ))
    (htr : ∀ i j : Fin k, i < j → L (Pi.single j 1) i = 0)
    (hd : ∀ i : Fin k, L (Pi.single i 1) i ≠ 0) : L.IsInvertible := by
  let M := LinearMap.toMatrix' L.toLinearMap
  have ht : M.IsLowerTriangular := fun {i j} hij => htr i j hij
  have hdet : M.det ≠ 0 := by
    rw [M.det_of_isLowerTriangular ht]
    exact Finset.prod_ne_zero_iff.mpr fun i _ => hd i
  have hu := M.isUnit_iff_isUnit_det.mpr (isUnit_iff_ne_zero.mpr hdet)
  have he : M.mulVec = L := funext fun _ => LinearMap.toMatrix'_mulVec _ _
  have hin := Matrix.mulVec_injective_iff_isUnit.mpr hu
  have hsur := Matrix.mulVec_surjective_iff_isUnit.mpr hu
  rw [he] at hin hsur
  exact ⟨ContinuousLinearEquiv.ofBijective L (LinearMap.ker_eq_bot.mpr hin)
    (LinearMap.range_eq_top.mpr hsur), rfl⟩

omit [CompleteSpace X] in
/-- At a common zero, select a derivative order in every row whose value
vanishes and whose next derivative does not. The selected rows have an
invertible derivative in the parameter variables. -/
theorem exists_triangular_regular_level
    (F : Fin k → ℕ → X × (Fin k → ℝ) → ℝ)
    (hs : ∀ i (r : Fin d), ContDiff ℝ 1 (F i r))
    (hdiag : ∀ i (r : Fin d) z,
      fderiv ℝ (F i r) z (0, Pi.single i 1) = F i (r.val + 1) z)
    (htri : ∀ i j : Fin k, i < j → ∀ (r : Fin d) z,
      fderiv ℝ (F i r) z (0, Pi.single j 1) = 0)
    (htop : ∀ i z, F i d z ≠ 0) {z} (hz : ∀ i, F i 0 z = 0) :
    ∃ r : Fin k → Fin d,
      (∀ i, F i (r i) z = 0) ∧
      (fderiv ℝ (fun y i => F i (r i) y) z ∘L
        ContinuousLinearMap.inr ℝ X (Fin k → ℝ)).IsInvertible := by
  choose r hr hn using fun i => exists_last_zero_before_nonzero (fun l => F i l z) (hz i) (htop i z)
  refine ⟨r, hr, isInvertible_of_lowerTriangular _ ?_ ?_⟩
  all_goals rw [fderiv_pi (fun i => (hs i (r i)).differentiable (by decide) z)]
  · exact fun i j hij => htri i j hij (r i) z
  · intro i
    change fderiv ℝ (F i (r i)) z (0, Pi.single i 1) ≠ 0
    rw [hdiag]
    exact hn i

/-- The full closed zero set of a triangular system is covered by countably
many differentiable images of the free-coordinate space. The finite row
multiplicity pattern only labels the pieces, and no regularity is assumed
for the zero set itself. -/
theorem exists_countable_cover_of_triangular_zeros [SecondCountableTopology (X × (Fin k → ℝ))]
    (F : Fin k → ℕ → X × (Fin k → ℝ) → ℝ)
    (hs : ∀ i (r : Fin d), ContDiff ℝ 1 (F i r))
    (hdiag : ∀ i (r : Fin d) z,
      fderiv ℝ (F i r) z (0, Pi.single i 1) = F i (r.val + 1) z)
    (htri : ∀ i j : Fin k, i < j → ∀ (r : Fin d) z,
      fderiv ℝ (F i r) z (0, Pi.single j 1) = 0)
    (htop : ∀ i z, F i d z ≠ 0) :
    ∃ (ι : Type u) (_ : Countable ι) (V : ι → Set X) (φ : ι → X → X × (Fin k → ℝ)),
      (∀ i, IsOpen (V i)) ∧ (∀ i, DifferentiableOn ℝ (φ i) (V i)) ∧
      {z | ∀ i, F i 0 z = 0} ⊆ ⋃ i, φ i '' V i := by
  classical
  let G (r : Fin k → Fin d) (z : X × (Fin k → ℝ)) (i : Fin k) := F i (r i) z
  let S (r : Fin k → Fin d) := {z | G r z = 0 ∧
    (fderiv ℝ (G r) z ∘L ContinuousLinearMap.inr ℝ X (Fin k → ℝ)).IsInvertible}
  have hreg (r : Fin k → Fin d) (z) (hz : z ∈ S r) : G r z = 0 ∧
      ContDiffAt ℝ 1 (G r) z ∧
      (fderiv ℝ (G r) z ∘L ContinuousLinearMap.inr ℝ X (Fin k → ℝ)).IsInvertible :=
    ⟨hz.1, (contDiff_pi.mpr fun i => hs i (r i)).contDiffAt, hz.2⟩
  choose I hI V φ hopen hdiff hsub using fun r =>
    GenericRigidity.RegularLevel.exists_countable_differentiable_cover_of_regular_level (hreg r)
  let (r : Fin k → Fin d) : Countable (I r) := (hI r).to_subtype
  refine ⟨Σ r, I r, inferInstance, fun i => V i.1 i.2, fun i => φ i.1 i.2,
    fun i => hopen i.1 i.2, fun i => hdiff i.1 i.2, ?_⟩
  intro z hz
  obtain ⟨r, hr, hi⟩ := exists_triangular_regular_level F hs hdiag htri htop hz
  have hzS : z ∈ S r := ⟨funext hr, hi⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hsub r hzS)
  exact mem_iUnion.mpr ⟨⟨r,i⟩, hi⟩

/-- Split a finite-dimensional ambient space into the prescribed independent
directions and complementary free coordinates. -/
theorem exists_complement_coordinates {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] (L : (Fin k → ℝ) →L[ℝ] E) (hL : Function.Injective L) :
    ∃ (V : Submodule ℝ E) (e : (V × (Fin k → ℝ)) ≃L[ℝ] E),
      (∀ b, e (0,b) = L b) ∧ Module.finrank ℝ V + k = Module.finrank ℝ E := by
  let : CompleteSpace E := FiniteDimensional.completeSpace ℝ E
  obtain ⟨V, hV⟩ := L.range.exists_isCompl
  let : CompleteSpace V := FiniteDimensional.completeSpace ℝ V
  let e := (ContinuousLinearEquiv.prodComm ℝ V (Fin k → ℝ)).trans
    (L.coprodSubtypeLEquivOfIsCompl hV (LinearMap.ker_eq_bot.mpr hL))
  refine ⟨V, e, ?_, ?_⟩
  · intro b
    change L b + (0 : V).val = L b
    simp
  · simpa using e.toLinearEquiv.finrank_eq

/-- Fixed triangular directions in an arbitrary finite-dimensional ambient
space suffice to cover the common zero set. Their independence follows from
the last nonvanishing derivatives, and their number is the codimension of
each parameter domain. -/
theorem exists_countable_cover_of_directional_zeros {E : Type u}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    (L : (Fin k → ℝ) →L[ℝ] E) (F : Fin k → ℕ → E → ℝ) (hd : 0 < d)
    (hs : ∀ i (r : Fin d), ContDiff ℝ 1 (F i r))
    (hdiag : ∀ i (r : Fin d) z,
      fderiv ℝ (F i r) z (L (Pi.single i 1)) = F i (r.val + 1) z)
    (htri : ∀ i j : Fin k, i < j → ∀ (r : Fin d) z,
      fderiv ℝ (F i r) z (L (Pi.single j 1)) = 0)
    (htop : ∀ i z, F i d z ≠ 0) :
    ∃ (V : Submodule ℝ E) (ι : Type u) (_ : Countable ι) (U : ι → Set V) (φ : ι → V → E),
      Module.finrank ℝ V + k = Module.finrank ℝ E ∧
      (∀ i, IsOpen (U i)) ∧ (∀ i, DifferentiableOn ℝ (φ i) (U i)) ∧
      {z | ∀ i, F i 0 z = 0} ⊆ ⋃ i, φ i '' U i := by
  classical
  let r : Fin d := ⟨d-1, by omega⟩
  have hr : r.val + 1 = d := by dsimp [r]; omega
  let A := fderiv ℝ (fun z i => F i r z) 0
  have hinv : (A ∘L L).IsInvertible := by
    apply isInvertible_of_lowerTriangular
    all_goals dsimp only [A]; rw [fderiv_pi (fun i => (hs i r).differentiable (by decide) 0)]
    · exact fun i j hj => htri i j hj r 0
    · intro i
      change fderiv ℝ (F i r) 0 (L (Pi.single i 1)) ≠ 0
      rw [hdiag, hr]
      exact htop i 0
  obtain ⟨a, ha⟩ := hinv
  have hL : Function.Injective L := by
    intro x y h
    apply a.injective
    change a.toContinuousLinearMap x = a.toContinuousLinearMap y
    rw [ha]
    exact congrArg A h
  obtain ⟨V, e, he, hdim⟩ := exists_complement_coordinates L hL
  let : CompleteSpace V := FiniteDimensional.completeSpace ℝ V
  let G (i : Fin k) (r : ℕ) := F i r ∘ e
  have hsG (i) (r : Fin d) : ContDiff ℝ 1 (G i r) := (hs i r).comp e.contDiff
  have hG (i : Fin k) (r : Fin d) z (j : Fin k) :
      fderiv ℝ (G i r) z (0, Pi.single j 1) =
      fderiv ℝ (F i r) (e z) (L (Pi.single j 1)) := by
    rw [show G i r = F i r ∘ e from rfl,
      fderiv_comp z ((hs i r).differentiable (by decide) _) e.differentiableAt,
      e.fderiv, ContinuousLinearMap.comp_apply]
    exact congrArg _ (he _)
  obtain ⟨ι, hι, U, φ, ho, hφ, hcov⟩ := exists_countable_cover_of_triangular_zeros G hsG
    (fun i r z => (hG i r z i).trans (hdiag i r (e z)))
    (fun i j hij r z => (hG i r z j).trans (htri i j hij r (e z)))
    (fun i z => htop i (e z))
  refine ⟨V, ι, hι, U, fun i => e ∘ φ i, hdim, ho,
    fun i => e.differentiable.comp_differentiableOn (hφ i), ?_⟩
  intro z hz
  have hbase : ∀ i, G i 0 (e.symm z) = 0 := by simpa [G] using hz
  obtain ⟨i, y, hy, heq⟩ := mem_iUnion.mp (hcov hbase)
  exact mem_iUnion.mpr ⟨i, y, hy, (congrArg e heq).trans (e.apply_symm_apply z)⟩

end GenericRigidity.Exceptional
