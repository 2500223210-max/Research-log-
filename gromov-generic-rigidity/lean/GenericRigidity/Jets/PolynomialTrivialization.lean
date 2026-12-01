module

public import GenericRigidity.Jets.JetEvaluation

/-! Smooth inversion of polynomial perturbation jet evaluation with a moving
marked point and a smooth fixed background. -/

@[expose] public noncomputable section
namespace GenericRigidity.Jets.Ordinary

open scoped ContDiff BigOperators

variable {n q s : ℕ}
local notation "U" => GenericRigidity.Jets.OrdinaryJet n q s
local notation "E" => (Fin n → ℝ)
local notation "F" => (Fin q → ℝ)

theorem contDiff_primaryJetAt (s : ℕ) {f : E → F} (hf : ContDiff ℝ ∞ f) :
    ContDiff ℝ ∞ (GenericRigidity.Jets.jetAt s f) := by
  apply contDiff_pi.mpr
  intro a
  apply contDiff_pi.mpr
  intro α
  change ContDiff ℝ ∞ (coordinatePartials (fun x => f x a) α.val.toMultiset.toList)
  rw [coordinatePartials_eq_partialWord _ (contDiff_pi.mp hf a)]
  exact contDiff_partialWord _ (contDiff_pi.mp hf a)

theorem contDiff_parameterJetEquiv_apply :
    ContDiff ℝ ∞ (fun z : E × U => parameterJetEquiv n q s z.1 z.2) := by
  let b := Module.finBasis ℝ U
  have hcol (i : Fin (Module.finrank ℝ U)) :
      ContDiff ℝ ∞ (fun c : E => parameterJetEquiv n q s c (b i)) := by
    simp_rw [parameterJetEquiv_apply]
    exact contDiff_primaryJetAt _ (contDiff_pi.mpr fun a => contDiff_eval _)
  have he (z : E × U) : parameterJetEquiv n q s z.1 z.2 =
      ∑ i, b.coord i z.2 • parameterJetEquiv n q s z.1 (b i) := by
    simp_rw [← map_smul]
    rw [← map_sum]
    · congr 1
      exact (b.sum_repr z.2).symm
  rw [show (fun z : E × U => parameterJetEquiv n q s z.1 z.2) =
      (fun z => ∑ i, b.coord i z.2 • parameterJetEquiv n q s z.1 (b i)) from funext he]
  apply ContDiff.sum
  intro i _
  exact (((b.coord i).toContinuousLinearMap.contDiff).comp contDiff_snd).smul
    ((hcol i).comp contDiff_fst)

/-- The inverse matrix at c is the forward translation at -c. -/
theorem contDiff_parameterJetEquiv_symm_apply :
    ContDiff ℝ ∞ (fun z : E × U => (parameterJetEquiv n q s z.1).symm z.2) := by
  have he (z : E × U) :
      (parameterJetEquiv n q s z.1).symm z.2 = parameterJetEquiv n q s (-z.1) z.2 := rfl
  simp_rw [he]
  let g : E × U → E × U := fun z => (-z.1,z.2)
  have hg : ContDiff ℝ ∞ g := contDiff_fst.neg.prodMk contDiff_snd
  simpa only [g, Function.comp_def] using
    (contDiff_parameterJetEquiv_apply (n := n) (q := q) (s := s)).comp hg

def solveParameter (s : ℕ) (f : E → F) (z : GenericRigidity.Jets.OrdinaryJet n q s × E) :
    GenericRigidity.Jets.OrdinaryJet n q s :=
  (parameterJetEquiv n q s z.2).symm (z.1 - GenericRigidity.Jets.jetAt s f z.2)

theorem jetAt_solveParameter (s : ℕ) {f : E → F} (hf : ContDiff ℝ ∞ f)
    (J : GenericRigidity.Jets.OrdinaryJet n q s) (c : E) :
    GenericRigidity.Jets.jetAt s (f + parameterPolynomial (solveParameter s f (J,c))) c = J := by
  rw [jetAt_add_parameterPolynomial_on s isOpen_univ (Set.mem_univ _) hf.contDiffOn]
  simp [solveParameter]

theorem solveParameter_jetAt (s : ℕ) {f : E → F} (hf : ContDiff ℝ ∞ f)
    (u : GenericRigidity.Jets.OrdinaryJet n q s) (c : E) :
    solveParameter s f (GenericRigidity.Jets.jetAt s (f + parameterPolynomial u) c,c) = u := by
  rw [jetAt_add_parameterPolynomial_on s isOpen_univ (Set.mem_univ _) hf.contDiffOn]
  simp [solveParameter]

theorem contDiff_solveParameter (s : ℕ) {f : E → F} (hf : ContDiff ℝ ∞ f) :
    ContDiff ℝ ∞ (solveParameter s f) := by
  let g : GenericRigidity.Jets.OrdinaryJet n q s × E → E × GenericRigidity.Jets.OrdinaryJet n q s :=
    fun z => (z.2, z.1 - GenericRigidity.Jets.jetAt s f z.2)
  have hg : ContDiff ℝ ∞ g :=
    contDiff_snd.prodMk (contDiff_fst.sub ((contDiff_primaryJetAt s hf).comp contDiff_snd))
  unfold solveParameter
  simpa only [g, Function.comp_def] using
    (contDiff_parameterJetEquiv_symm_apply (n := n) (q := q) (s := s)).comp hg

end GenericRigidity.Jets.Ordinary
