module

public import GenericRigidity.Algebra.FiniteJetKernel
public import GenericRigidity.Jets.JetCongruence

/-! Genuine smooth residuals of the explicit graph in its absolute coordinates. -/

@[expose] public noncomputable section

namespace GenericRigidity.Jets.Ordinary

open MvPolynomial
open GenericRigidity.Algebra
open scoped BigOperators ContDiff

variable {k : ℕ}

abbrev GraphDomain (k : ℕ) := Fin (k+2) → ℝ

/-- The absolute coordinate functions, before translation to the marked point. -/
def graphAxis (i : ScalarModel.Var k) (x : GraphDomain k) : ℝ := x (graphCoordinates k i)

def graphPartial (i : ScalarModel.Var k) (u : GraphDomain k → ℝ) : GraphDomain k → ℝ :=
  coordinatePartial (graphCoordinates k i) u

/-- The polynomial multiplier uses the actual position x. -/
def smoothGraphMixed (i j : ScalarModel.Var k) (u : GraphDomain k → ℝ) : GraphDomain k → ℝ :=
  graphAxis i * graphAxis j * graphPartial i (graphPartial j u)

/-- Each unordered horizontal pair occurs twice because both orders are summed. -/
def smoothGraphL (k : ℕ) (u : GraphDomain k → ℝ) : GraphDomain k → ℝ :=
  (∑ i : Fin k, ∑ j ∈ Finset.univ.erase i, smoothGraphMixed (ScalarModel.x i) (ScalarModel.x j) u) -
    (∑ i : Fin k, smoothGraphMixed ScalarModel.A (ScalarModel.x i) u) +
      smoothGraphMixed ScalarModel.A ScalarModel.B u

/-- All ordinary marked derivatives through D−2 of each actual graph equation. -/
def smoothGraphResidual (k : ℕ) (c : GraphDomain k) (u : GraphDomain k → ℝ) :
    (ScalarModel.Var k → GraphResidualList k) × GraphResidualList k :=
  (fun v α => partialWord (directions α) (graphPartial v (graphPartial v u)) c,
   fun α => partialWord (directions α) (smoothGraphL k u) c)

def graphEval (p : ScalarModel.Poly k) (x : GraphDomain k) : ℝ :=
  eval x (renameEquiv ℝ (graphCoordinates k) p)

theorem graphPartial_eval (v : ScalarModel.Var k) (p : ScalarModel.Poly k) :
    graphPartial v (graphEval p) = graphEval (pderiv v p) := by
  unfold graphPartial graphEval
  rw [coordinatePartial_eval]
  funext x
  simp only [renameEquiv_apply, pderiv_rename (graphCoordinates k).injective]

theorem smoothGraphMixed_eval (i j : ScalarModel.Var k) (p : ScalarModel.Poly k) :
    smoothGraphMixed i j (graphEval p) = graphEval (ScalarModel.mixed i j p) := by
  rw [smoothGraphMixed, graphPartial_eval, graphPartial_eval]
  funext x
  simp [ScalarModel.mixed, graphEval, graphAxis]

theorem smoothGraphL_eval (p : ScalarModel.Poly k) :
    smoothGraphL k (graphEval p) = graphEval (ScalarModel.L p) := by
  funext x
  simp [smoothGraphL, ScalarModel.L, smoothGraphMixed_eval, graphEval, Finset.sum_apply]

theorem smoothGraphResidual_poly (c : GraphDomain k) (J : OrdinaryJet (k+2) 1 (k+4)) :
    smoothGraphResidual k c (graphEval (graphJetRepresentative k (k+4) c J)) =
      finiteGraphResidual k c J := by
  rw [finiteGraphResidual_apply]
  simp only [smoothGraphResidual, graphPartial_eval, smoothGraphL_eval]
  rfl

/-- In ordinary coordinates, the absolute graph representative evaluates as the
factorial-normalized Taylor polynomial in the displacement x−c. -/
theorem graphEval_representative (s : ℕ) (c : GraphDomain k) (J : OrdinaryJet (k+2) 1 s) :
    graphEval (graphJetRepresentative k s c J) = fun x => eval (x-c) (taylorPolynomial J 0) := by
  funext x
  change eval x ((renameEquiv ℝ (graphCoordinates k)) ((renameEquiv ℝ (graphCoordinates k).symm)
    (translatePolynomial (-c) (taylorPolynomial J 0)))) = _
  rw [← renameEquiv_symm, AlgEquiv.apply_symm_apply, eval_translatePolynomial, sub_eq_add_neg]

theorem partialWord_graphEval_representative (s : ℕ) (c : GraphDomain k)
    (J : OrdinaryJet (k+2) 1 s) (α : MultiIndex (k+2) s) (w : List (Fin (k+2)))
    (hw : ∀ i, w.count i = α.val i) :
    partialWord w (graphEval (graphJetRepresentative k s c J)) c = J 0 α := by
  rw [graphEval_representative, partialWord_translate w (fun x => eval x (taylorPolynomial J 0)) c]
  simpa using partialWord_taylorPolynomial J 0 α w hw

/-- The actual scalar ordinary jet of a function at a center, with the paper's
canonical order for each multi-index. -/
def graphScalarJet (s : ℕ) (c : GraphDomain k) (u : GraphDomain k → ℝ) :
    OrdinaryJet (k+2) 1 s := fun _ α => partialWord (directions α) u c

theorem graphScalarJet_representative (s : ℕ) (c : GraphDomain k) (J : OrdinaryJet (k+2) 1 s) :
    graphScalarJet s c (graphEval (graphJetRepresentative k s c J)) = J := by
  funext a α
  have ha : a = 0 := Subsingleton.elim _ _
  subst a
  exact partialWord_graphEval_representative _ _ _ α _ (count_directions α)

theorem smooth_graphEval (p : ScalarModel.Poly k) : ContDiff ℝ ∞ (graphEval p) :=
  contDiff_eval _

/-- The representative of the extracted smooth jet matches every derivative
word of bounded length, including words outside the chosen canonical ordering. -/
theorem partialWord_graphScalarJet_matches (s : ℕ) (c : GraphDomain k) (u : GraphDomain k → ℝ)
    (hu : ContDiff ℝ ∞ u) (w : List (Fin (k+2))) (hw : w.length ≤ s) :
    partialWord w u c =
      partialWord w (graphEval (graphJetRepresentative k s c (graphScalarJet s c u))) c := by
  let α := indexOfWord w hw
  rw [partialWord_graphEval_representative s c _ α w (fun _ => rfl)]
  have hp : w.Perm (directions α) := List.perm_iff_count.mpr fun i => (count_directions α i).symm
  exact congrFun (partialWord_perm hp hu) c

theorem contDiff_graphPartial (i : ScalarModel.Var k) {u : GraphDomain k → ℝ}
    (hu : ContDiff ℝ ∞ u) : ContDiff ℝ ∞ (graphPartial i u) :=
  contDiff_coordinatePartial _ hu

theorem contDiff_graphAxis (i : ScalarModel.Var k) : ContDiff ℝ ∞ (graphAxis i) :=
  contDiff_apply ℝ _ _

theorem contDiff_smoothGraphMixed (i j : ScalarModel.Var k) {u : GraphDomain k → ℝ}
    (hu : ContDiff ℝ ∞ u) : ContDiff ℝ ∞ (smoothGraphMixed i j u) :=
  ((contDiff_graphAxis i).mul (contDiff_graphAxis j)).mul
    (contDiff_graphPartial i (contDiff_graphPartial j hu))

private theorem smoothGraphMixed_comm (i j : ScalarModel.Var k) {u : GraphDomain k → ℝ}
    (hu : ContDiff ℝ ∞ u) : smoothGraphMixed i j u = smoothGraphMixed j i u := by
  rw [smoothGraphMixed, smoothGraphMixed, mul_comm (graphAxis i), graphPartial, graphPartial,
    graphPartial, graphPartial, coordinatePartial_comm _ _ hu]

/-- The literal manuscript formula, with coefficient two over the unordered
horizontal pairs, holds for smooth functions by symmetry of second derivatives. -/
theorem smoothGraphL_eq_unordered (k : ℕ) (u : GraphDomain k → ℝ) (hu : ContDiff ℝ ∞ u) :
    smoothGraphL k u =
      2 * (∑ i : Fin k, ∑ j ∈ Finset.univ.filter (i < ·), smoothGraphMixed (ScalarModel.x i) (ScalarModel.x j) u) -
      (∑ i : Fin k, smoothGraphMixed ScalarModel.A (ScalarModel.x i) u) +
      smoothGraphMixed ScalarModel.A ScalarModel.B u := by
  classical
  let term (i j : Fin k) := smoothGraphMixed (ScalarModel.x i) (ScalarModel.x j) u
  let upper (i j : Fin k) := if i < j then term i j else 0
  have he (i j : Fin k) : (if j ≠ i then term i j else 0) = upper i j + upper j i := by
    have hsym : term i j = term j i := smoothGraphMixed_comm _ _ hu
    rcases lt_trichotomy i j with h | h | h
    · simp [upper, h, h.ne', h.not_gt]
    · subst j; simp [upper]
    · simp [upper, h, h.ne, h.not_gt, hsym]
  have hs (i : Fin k) : (∑ j ∈ Finset.univ.erase i, term i j) = (∑ j, upper i j) + ∑ j, upper j i := by
    rw [← Finset.filter_ne', Finset.sum_filter, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl (fun j _ => he i j)
  have hu' (i : Fin k) : (∑ j ∈ Finset.univ.filter (i < ·), term i j) = ∑ j, upper i j := by
    rw [Finset.sum_filter]
  unfold smoothGraphL
  change (∑ i : Fin k, ∑ j ∈ Finset.univ.erase i, term i j) - _ + _ =
    2 * (∑ i : Fin k, ∑ j ∈ Finset.univ.filter (i < ·), term i j) - _ + _
  simp only [hs, hu', Finset.sum_add_distrib, two_mul]
  rw [Finset.sum_comm (f := fun i j => upper j i)]

/-- Any kernel jet has a single polynomial representative satisfying the two
graph equations identically, not only to the tested order at c. -/
theorem exists_smooth_solution_of_mem_finiteGraphKernel (c : GraphDomain k)
    (J : OrdinaryJet (k+2) 1 (k+4)) (hJ : J ∈ LinearMap.ker (finiteGraphResidual k c)) :
    ∃ u : GraphDomain k → ℝ, ContDiff ℝ ∞ u ∧ graphScalarJet (k+4) c u = J ∧
      (∀ v, graphPartial v (graphPartial v u) = 0) ∧ smoothGraphL k u = 0 := by
  let P := graphJetRepresentative k (k+4) c J
  obtain ⟨hD,hL⟩ := (ScalarModel.mem_solutionSpace P).mp ((mem_finiteGraphKernel_iff _ _).mp hJ)
  exact ⟨graphEval P, smooth_graphEval P, graphScalarJet_representative _ _ _,
    fun v => by rw [graphPartial_eval, graphPartial_eval, hD v]; funext x; simp [graphEval],
    by rw [smoothGraphL_eval, hL]; funext x; simp [graphEval]⟩

private structure Matched {n : ℕ} (s : ℕ) (c : Fin n → ℝ) (f g : (Fin n → ℝ) → ℝ) : Prop where
  left : ContDiff ℝ ∞ f
  right : ContDiff ℝ ∞ g
  eq : SameDerivatives s c f g

private theorem Matched.add {n s : ℕ} {c : Fin n → ℝ} {f g p q : (Fin n → ℝ) → ℝ}
    (h : Matched s c f g) (h' : Matched s c p q) : Matched s c (f+p) (g+q) :=
  ⟨h.left.add h'.left, h.right.add h'.right, h.eq.add h'.eq h.left h.right h'.left h'.right⟩

private theorem Matched.sub {n s : ℕ} {c : Fin n → ℝ} {f g p q : (Fin n → ℝ) → ℝ}
    (h : Matched s c f g) (h' : Matched s c p q) : Matched s c (f-p) (g-q) :=
  ⟨h.left.sub h'.left, h.right.sub h'.right, h.eq.sub h'.eq h.left h.right h'.left h'.right⟩

private theorem Matched.sum {n s : ℕ} {c : Fin n → ℝ} {ι : Type*} (t : Finset ι)
    {f g : ι → (Fin n → ℝ) → ℝ} (h : ∀ i, Matched s c (f i) (g i)) :
    Matched s c (∑ i ∈ t, f i) (∑ i ∈ t, g i) := by
  have hf (i) (_ : i ∈ t) := (h i).left
  have hg (i) (_ : i ∈ t) := (h i).right
  have he := SameDerivatives.sum t (fun i _ => (h i).eq) hf hg
  simpa only [← Finset.sum_apply] using
    (show Matched s c (fun x => ∑ i ∈ t, f i x) (fun x => ∑ i ∈ t, g i x) from
      ⟨ContDiff.sum hf, ContDiff.sum hg, he⟩)

/-- Actual prolonged graph rows depend only on ordinary derivatives through n+2.
The two variable coordinate factors are retained when taking higher derivatives. -/
theorem smoothGraphResidual_congr (k : ℕ) (c : GraphDomain k) (u v : GraphDomain k → ℝ)
    (hu : ContDiff ℝ ∞ u) (hv : ContDiff ℝ ∞ v)
    (h : ∀ w : List (Fin (k+2)), w.length ≤ k+4 → partialWord w u c = partialWord w v c) :
    smoothGraphResidual k c u = smoothGraphResidual k c v := by
  have hjet : SameDerivatives ((k+2)+2) c u v := h
  have deriv (i j : ScalarModel.Var k) : SameDerivatives (k+2) c
      (graphPartial i (graphPartial j u)) (graphPartial i (graphPartial j v)) :=
    hjet.partial_twice (graphCoordinates k j) (graphCoordinates k i)
  have mixed (i j : ScalarModel.Var k) : Matched (k+2) c (smoothGraphMixed i j u) (smoothGraphMixed i j v) :=
    ⟨contDiff_smoothGraphMixed _ _ hu, contDiff_smoothGraphMixed _ _ hv,
      (deriv i j).mul_left (contDiff_graphPartial _ (contDiff_graphPartial _ hu))
        (contDiff_graphPartial _ (contDiff_graphPartial _ hv)) ((contDiff_graphAxis i).mul (contDiff_graphAxis j))⟩
  have hL : Matched (k+2) c (smoothGraphL k u) (smoothGraphL k v) :=
    ((Matched.sum Finset.univ (fun i => Matched.sum (Finset.univ.erase i)
      (fun j => mixed (ScalarModel.x i) (ScalarModel.x j)))).sub
      (Matched.sum Finset.univ (fun i => mixed ScalarModel.A (ScalarModel.x i)))).add
        (mixed ScalarModel.A ScalarModel.B)
  have hlen (α : MultiIndex (k+2) (k+2)) : (directions α).length ≤ k+2 := by
    simpa [directions, Finsupp.card_toMultiset, Finsupp.sum_fintype, exponent] using α.property
  apply Prod.ext
  · funext i α
    exact deriv i i _ (hlen α)
  · funext α
    exact hL.eq _ (hlen α)

/-- The finite polynomial residual of the extracted jet agrees coordinate by
coordinate with prolongation of the actual smooth graph equations at c. -/
theorem smoothGraphResidual_eq_finiteGraphResidual (k : ℕ) (c : GraphDomain k) (u : GraphDomain k → ℝ)
    (hu : ContDiff ℝ ∞ u) :
    smoothGraphResidual k c u = finiteGraphResidual k c (fun _ α => partialWord (directions α) u c) := by
  let J := graphScalarJet (k+4) c u
  let P := graphJetRepresentative k (k+4) c J
  exact (smoothGraphResidual_congr k c u (graphEval P) hu (smooth_graphEval P)
    (partialWord_graphScalarJet_matches _ _ _ hu)).trans (smoothGraphResidual_poly c J)

/-- The finite residual kernel consists of exactly the ordinary jets of genuine
smooth functions whose prolonged graph equations vanish at the marked point. -/
theorem smoothResidualJets_eq_ker (k : ℕ) (c : GraphDomain k) :
    {J | ∃ u : GraphDomain k → ℝ, ContDiff ℝ ∞ u ∧
      smoothGraphResidual k c u = 0 ∧ graphScalarJet (k+4) c u = J} =
    (LinearMap.ker (finiteGraphResidual k c) : Set (OrdinaryJet (k+2) 1 (k+4))) := by
  ext J
  constructor
  · rintro ⟨u,hu,hz,rfl⟩
    exact (smoothGraphResidual_eq_finiteGraphResidual k c u hu).symm.trans hz
  · intro hJ
    let P := graphJetRepresentative k (k+4) c J
    exact ⟨graphEval P, smooth_graphEval P, (smoothGraphResidual_poly c J).trans hJ,
      graphScalarJet_representative _ _ _⟩

end GenericRigidity.Jets.Ordinary
