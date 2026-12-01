module

public import GenericRigidity.Exceptional.ClosedCriticalDimension

/-! # A finite exceptional family for each nonzero ordinary-jet polynomial -/

@[expose] public section

open Set MvPolynomial
open scoped ContDiff ENNReal

namespace GenericRigidity.Exceptional

open GenericRigidity.Jets

/-- The descent chain and all of its exceptional fibers are fixed by the polynomial
before quantifying over smooth maps or their open coordinate domains. -/
theorem exists_finite_critical_bad_family {n q s : ℕ}
    (R : MvPolynomial (Fin q × JetIndex n s) ℝ) (hR : R ≠ 0) :
    ∃ m ≤ R.totalDegree, ∃ r : ℕ → MvPolynomial (Fin q × JetIndex n s) ℝ,
      r 0 = R ∧ (∃ a : ℝ, a ≠ 0 ∧ r m = C a) ∧
      IsClosed (criticalChainBadFiber r m) ∧
      HasCoordinateRelations (q * (n + (s + 1)).choose n - (n + 1))
        (criticalChainBadFiber r m) ∧
      dimH (criticalChainBadFiber r m) ≤ (q * (n + (s + 1)).choose n - (n + 1) : ℕ) ∧
      ∀ (f : (Fin n → ℝ) → Fin q → ℝ) (U : Set (Fin n → ℝ)),
        IsOpen U → ContDiffOn ℝ ∞ f U →
        (∀ x ∈ U, Function.uncurry (jetAt (s + 1) f x) ∉ criticalChainBadFiber r m) →
        U ⊆ closure (U ∩ {x | eval (Function.uncurry (jetAt s f x)) R ≠ 0}) := by
  obtain ⟨m, hm, r, hstart, hend, hstep, hdense⟩ := exists_polynomial_avoidance_chain R hR
  refine ⟨m, hm, r, hstart, hend, isClosed_criticalChainBadFiber r m,
    coordinateRelations_criticalChainBadFiber r m hstep,
    dimH_criticalChainBadFiber_le r m hstep, ?_⟩
  intro f U hU hf hav
  apply hdense f U hU hf
  intro j hj x hx
  exact (not_mem_criticalChainBadFiber_iff r m _).mp (hav x hx) j hj

end GenericRigidity.Exceptional
