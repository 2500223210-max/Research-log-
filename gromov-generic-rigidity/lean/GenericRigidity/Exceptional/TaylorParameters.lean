module

public import GenericRigidity.Jets.PolynomialDetermination
public import GenericRigidity.Jets.ParametricJet
public import GenericRigidity.Exceptional.RankDimension

public section

namespace GenericRigidity.Jets

open MvPolynomial Set
open scoped ContDiff

variable {n q s : ℕ}

/-- Transport coefficient parameters at the origin to their ordinary jet
coordinates at a possibly different base point. -/
noncomputable def translateJet (x : Fin n → ℝ) (u : OrdinaryJet n q s) :
    OrdinaryJet n q s := jetAt s (fun y a => eval y (taylorPolynomial u a)) x

theorem translateJet_apply (x : Fin n → ℝ) (u : OrdinaryJet n q s)
    (a : Fin q) (α : JetIndex n s) :
    translateJet x u a α = polynomialCoordinate (shift x (taylorPolynomial u a)) α.val := by
  classical
  have he : (α.val.toMultiset.toList : Multiset (Fin n)).toFinsupp = α.val :=
    Multiset.toFinsupp_eq_iff.mpr (Multiset.coe_toList _)
  change coordinatePartials (fun y => eval y (taylorPolynomial u a))
      α.val.toMultiset.toList x = _
  rw [coordinatePartials_eq_eval_derivativeWord]
  change eval x (derivativeWord (taylorPolynomial u a) α.val.toMultiset.toList) = _
  rw [← eval_zero_shift x, ← derivativeWord_shift, eval_zero_derivativeWord, he]
  rfl

/-- Polynomial reconstruction from normalized derivatives uses the total
degree bound to control all coefficients beyond the given jet. -/
theorem taylorPolynomial_of_polynomialCoordinates (P : Fin q → MvPolynomial (Fin n) ℝ)
    (hP : ∀ a, (P a).totalDegree ≤ s) (a : Fin q) :
    taylorPolynomial (fun b (α : JetIndex n s) => polynomialCoordinate (P b) α.val) a = P a := by
  classical
  apply MvPolynomial.ext
  intro α
  by_cases h : order α ≤ s
  · have hα := coeff_taylorPolynomial
      (fun b (β : JetIndex n s) => polynomialCoordinate (P b) β.val) a ⟨α, h⟩
    have hne : (multiFactorial α : ℝ) ≠ 0 :=
      Nat.cast_ne_zero.mpr (multiFactorial_pos α).ne'
    rw [hα]
    simp only [polynomialCoordinate]
    exact mul_div_cancel_left₀ _ hne
  · have hd : s < α.sum (fun _ e => e) := Nat.lt_of_not_ge h
    exact (coeff_eq_zero_of_totalDegree_lt ((totalDegree_taylorPolynomial _ a).trans_lt hd)).trans
      (coeff_eq_zero_of_totalDegree_lt ((hP a).trans_lt hd)).symm

theorem translateJet_neg_left (x : Fin n → ℝ) (u : OrdinaryJet n q s) :
    translateJet (-x) (translateJet x u) = u := by
  funext a α
  rw [translateJet_apply]
  have hP : ∀ a, (shift x (taylorPolynomial u a)).totalDegree ≤ s :=
    fun a => (totalDegree_shift_le _ _).trans (totalDegree_taylorPolynomial _ _)
  have ht : taylorPolynomial (translateJet x u) a = shift x (taylorPolynomial u a) := by
    have hu : translateJet x u = (fun b (β : JetIndex n s) =>
        polynomialCoordinate (shift x (taylorPolynomial u b)) β.val) :=
      funext fun b => funext fun β => translateJet_apply x u b β
    rw [hu]
    exact taylorPolynomial_of_polynomialCoordinates (fun b => shift x (taylorPolynomial u b)) hP a
  rw [ht, shift_neg_shift, polynomialCoordinate_taylorPolynomial]


/-- Evaluation of a Taylor polynomial is smooth jointly in its coefficient
parameters and its coordinate argument. -/
theorem contDiff_eval_taylorPolynomial_parameter :
    ContDiff ℝ ∞ (fun z : OrdinaryJet n q s × (Fin n → ℝ) =>
      fun a => eval z.2 (taylorPolynomial z.1 a)) := by
  classical
  apply contDiff_pi.mpr
  intro a
  change ContDiff ℝ ∞ (fun z : OrdinaryJet n q s × (Fin n → ℝ) =>
    eval z.2 (taylorPolynomial z.1 a))
  simp only [taylorPolynomial, map_sum, eval_monomial, Finsupp.prod]
  have hu : ContDiff ℝ ∞ (fun z : OrdinaryJet n q s × (Fin n → ℝ) => z.1) :=
    contDiff_fst
  have hx : ContDiff ℝ ∞ (fun z : OrdinaryJet n q s × (Fin n → ℝ) => z.2) :=
    contDiff_snd
  apply ContDiff.sum
  intro α _
  refine (((contDiff_pi.mp (contDiff_pi.mp hu a) α).div_const _).mul ?_)
  apply contDiff_prod
  intro i _
  exact (contDiff_pi.mp hx i).pow (α.val i)


set_option maxHeartbeats 2000000 in
theorem contDiff_translateJet :
    ContDiff ℝ ∞ (fun z : (Fin n → ℝ) × OrdinaryJet n q s =>
      translateJet z.1 z.2) := by
  have hs : ContDiff ℝ ∞ (fun z : (Fin n → ℝ) × OrdinaryJet n q s =>
      (z.2, z.1)) := contDiff_snd.prodMk contDiff_fst
  have hparam := contDiff_jetAt_withParameter (P := OrdinaryJet n q s) s
    (contDiff_eval_taylorPolynomial_parameter (n := n) (q := q) (s := s))
  simpa only [Function.comp_apply, translateJet] using hparam.comp hs

set_option maxHeartbeats 800000 in
theorem jetAt_add_taylorPolynomial
    {u : Set (Fin n → ℝ)} (hu : IsOpen u)
    {g : (Fin n → ℝ) → Fin q → ℝ} (hg : ContDiffOn ℝ ∞ g u)
    {x : Fin n → ℝ} (hx : x ∈ u) (a : OrdinaryJet n q s) :
    jetAt s (g + fun y b => eval y (taylorPolynomial a b)) x =
      jetAt s g x + translateJet x a := by
  have hp : ContDiff ℝ ∞ (fun y b => eval y (taylorPolynomial a b)) :=
    contDiff_pi.mpr fun b => contDiff_eval (taylorPolynomial a b)
  exact jetAt_add_of_contDiffOn s hu hg hp.contDiffOn hx

private theorem differentiableOn_parameter_recovery
    {X J : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    [NormedAddCommGroup J] [NormedSpace ℝ J]
    {u : Set X} {B : Set J} (background : X → J)
    (hb : DifferentiableOn ℝ background u)
    (T : X × J → J) (hT : Differentiable ℝ T) :
    DifferentiableOn ℝ (fun z : X × J => T (-z.1, z.2 - background z.1)) (u ×ˢ B) := by
  have hfst : DifferentiableOn ℝ (Prod.fst : X × J → X) (u ×ˢ B) :=
    differentiable_fst.differentiableOn
  have hsnd : DifferentiableOn ℝ (Prod.snd : X × J → J) (u ×ˢ B) :=
    differentiable_snd.differentiableOn
  have hb' : DifferentiableOn ℝ (background ∘ (Prod.fst : X × J → X)) (u ×ˢ B) :=
    hb.comp hfst (fun _ hz => hz.1)
  have harg : DifferentiableOn ℝ (fun z : X × J => (-z.1, z.2 - background z.1)) (u ×ˢ B) :=
    hfst.neg.prodMk (hsnd.sub hb')
  exact hT.comp_differentiableOn harg

set_option maxHeartbeats 2000000 in
/-- For a smooth background map on a coordinate region, Taylor perturbations
with arbitrarily small coefficient parameters avoid any bad subset that
admits the indicated countable low-dimensional cover. -/
theorem dense_avoiding_taylor_jet_of_cover
    {ι : Type*} [Countable ι] {E : ι → Type*}
    [∀ i, NormedAddCommGroup (E i)] [∀ i, NormedSpace ℝ (E i)]
    [∀ i, FiniteDimensional ℝ (E i)]
    {u : Set (Fin n → ℝ)} (hu : IsOpen u)
    {g : (Fin n → ℝ) → Fin q → ℝ} (hg : ContDiffOn ℝ ∞ g u)
    (B : Set (OrdinaryJet n q s))
    (f : ∀ i, E i → OrdinaryJet n q s) (v : ∀ i, Set (E i))
    (hf : ∀ i, DifferentiableOn ℝ (f i) (v i))
    (hmem : ∀ i, Set.MapsTo (f i) (v i) B)
    (hcover : B ⊆ ⋃ i, f i '' v i)
    {d : ℕ} (hd : ∀ i, n + Module.finrank ℝ (E i) ≤ d)
    (hlt : d < Module.finrank ℝ (OrdinaryJet n q s)) :
    Dense {a : OrdinaryJet n q s | ∀ x ∈ u,
      jetAt s (g + fun y b => eval y (taylorPolynomial a b)) x ∉ B} := by
  classical
  have hjet := (contDiffOn_jetAt s hu hg).differentiableOn (by simp)
  have htr : Differentiable ℝ (fun z : (Fin n → ℝ) × OrdinaryJet n q s =>
      translateJet z.1 z.2) := contDiff_translateJet.differentiable (by simp)
  have hr := differentiableOn_parameter_recovery (B := B) (jetAt s g) hjet _ htr
  have he : {a : OrdinaryJet n q s | ∀ x ∈ u,
      jetAt s (g + fun y b => eval y (taylorPolynomial a b)) x ∉ B} =
      {a | ∀ x ∈ u, jetAt s g x + translateJet x a ∉ B} := by
    ext a
    change (∀ x ∈ u, jetAt s (g + fun y b => eval y (taylorPolynomial a b)) x ∉ B) ↔ _
    exact forall_congr' fun x => forall_congr' fun hx => by
      rw [jetAt_add_taylorPolynomial hu hg hx a]
  rw [he]
  refine GenericRigidity.dense_avoiding_of_parameter_recovery
    (ι := ι) (E := E) (F := OrdinaryJet n q s) (X := Fin n → ℝ)
    (J := OrdinaryJet n q s) (d := d)
    (fun x a => jetAt s g x + translateJet x a)
    (fun z : (Fin n → ℝ) × OrdinaryJet n q s => translateJet (-z.1) (z.2 - jetAt s g z.1))
    u B ?_ hr f v hf hmem hcover ?_ hlt
  · intro x _ a
    change translateJet (-x) (jetAt s g x + translateJet x a - jetAt s g x) = a
    rw [add_sub_cancel_left, translateJet_neg_left]
  · intro i
    simpa only [Module.finrank_pi_fintype, Fintype.card_fin] using hd i

end GenericRigidity.Jets
