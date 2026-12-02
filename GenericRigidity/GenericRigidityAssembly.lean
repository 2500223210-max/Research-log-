module

public import GenericRigidity.Global.PolynomialMotion
public import GenericRigidity.Exceptional.CriticalJetClosure

@[expose] public section

namespace GenericRigidity

open Filter Set Jets Whitney Exceptional
open scoped ContDiff Manifold Topology RealInnerProductSpace

variable {n : ℕ} {M : Type*} [TopologicalSpace M]
  [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
  [IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M]
  [T2Space M] [SecondCountableTopology M] [PreconnectedSpace M]

local notation "qmax" => n * (n + 1) / 2 - 1
local notation "E" => EuclideanSpace ℝ (Fin n)
local notation "F" => EuclideanSpace ℝ (Fin qmax)
local notation "SmoothMap" => C^∞⟮𝓘(ℝ, E), M; 𝓘(ℝ, F), F⟯

private theorem sourceDim_lt_card_jetVariables (n q s : ℕ) (hq : 0 < q) :
    n < Fintype.card (Fin q × JetIndex n (s + 1)) := by
  let a : Fin q := ⟨0, hq⟩
  let j₀ : JetIndex n (s + 1) := ⟨0, by simp [order]⟩
  let j₁ (i : Fin n) : JetIndex n (s + 1) :=
    ⟨Finsupp.single i 1, by simp [order]⟩
  let f : Option (Fin n) → Fin q × JetIndex n (s + 1) :=
    fun t => (a, t.elim j₀ j₁)
  have hf : Function.Injective f := by
    intro i j h
    have h' := congrArg (fun z : Fin q × JetIndex n (s + 1) => z.2.val) h
    cases i with
    | none =>
      cases j with
      | none => rfl
      | some j =>
        change (0 : MultiIndex n) = Finsupp.single j 1 at h'
        have hn := congrArg (fun α : MultiIndex n => α j) h'
        simp at hn
    | some i =>
      cases j with
      | none =>
        change (Finsupp.single i 1 : MultiIndex n) = 0 at h'
        have hn := congrArg (fun α : MultiIndex n => α i) h'
        simp at hn
      | some j =>
        change (Finsupp.single i 1 : MultiIndex n) = Finsupp.single j 1 at h'
        exact congrArg some (Finsupp.single_left_injective (one_ne_zero : (1 : ℕ) ≠ 0) h')
  have h := Fintype.card_le_of_injective f hf
  simpa only [Fintype.card_option, Fintype.card_fin, Nat.succ_le_iff] using h

/-- A nonzero ordinary-jet polynomial with a local motion implication
suffices for generic rigidity at the maximal target dimension. The closed
exceptional fibers and their covers are constructed from polynomial descent. -/
theorem genericMetricRigidity_maximal_of_nonzero_localPolynomial
    (hn : 2 ≤ n) {s : ℕ}
    (R : MvPolynomial (Fin qmax × JetIndex n s) ℝ) (hR : R ≠ 0)
    (hlocal : ∀ {U : Set (Fin n → ℝ)} {f g : (Fin n → ℝ) → Fin qmax → ℝ}
      {x : Fin n → ℝ}, IsOpen U → ContDiffOn ℝ ∞ f U → ContDiffOn ℝ ∞ g U →
      x ∈ U → (∀ i j, EqOn (ChartBridge.inducedMetricCoeff f i j)
        (ChartBridge.inducedMetricCoeff g i j) U) →
      MvPolynomial.eval (Function.uncurry (jetAt s f x)) R ≠ 0 →
      ∃ (A : F →L[ℝ] F) (b : F), (∀ u v, ⟪A u, A v⟫ = ⟪u, v⟫) ∧
        Local.euclideanMap g =ᶠ[𝓝 x] fun y => A (Local.euclideanMap f y) + b) :
    GenericMetricRigidity n qmax M := by
  obtain ⟨m, _, r, hr, ⟨a, ha, hend⟩, hstep, _⟩ :=
    exists_polynomial_avoidance_chain R hR
  let D := Fintype.card (Fin qmax × JetIndex n (s + 1))
  have hprod : 2 * 3 ≤ n * (n + 1) := Nat.mul_le_mul hn (by omega)
  have hq : 0 < qmax := by omega
  have hD : n < D := sourceDim_lt_card_jetVariables n qmax s hq
  have hdim : Module.finrank ℝ (OrdinaryJet n qmax (s + 1)) = D := by
    rw [finrank_ordinaryJet]
    simp only [D, Fintype.card_prod, Fintype.card_fin, card_jetIndex]
  refine genericMetricRigidity_maximal_of_localPolynomial hn r m (D - (n + 1)) ha
    hend (by rw [hdim]; omega) ?_ ?_
  · intro j hj
    obtain ⟨i, hi, hm, he, _, _⟩ := hstep j hj
    rw [he]
    exact exists_countable_cover_criticalBadFiber_pderiv (r j) i hi hm
  · rw [hr]
    exact hlocal

end GenericRigidity
