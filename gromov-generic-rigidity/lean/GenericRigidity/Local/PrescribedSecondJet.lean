module

public import GenericRigidity.Local.JetPivot

/-! A finite ordinary model jet with independently prescribed first and second derivatives. -/

@[expose] public section

namespace GenericRigidity.Local.MetricSymbol

open GenericRigidity.Jets

noncomputable section

variable {n q K : ℕ}

/-- The ordinary multi-index of one independent second derivative. -/
def pairIndex (p : Sym2 (Fin n)) : MultiIndex n :=
  (Sym2.equivMultiset (Fin n) p).val.toFinsupp

@[simp] private theorem pairIndex_mk (i j : Fin n) :
    pairIndex (Sym2.mk i j) = Finsupp.single i 1 + Finsupp.single j 1 := by
  change (i ::ₘ j ::ₘ (0 : Multiset (Fin n))).toFinsupp = _
  rw [← Multiset.singleton_add, map_add, Multiset.toFinsupp_singleton,
    ← Multiset.singleton_add, add_zero, Multiset.toFinsupp_singleton]

private theorem pairIndex_injective : Function.Injective (pairIndex (n := n)) := by
  intro p s h
  apply (Sym2.equivMultiset (Fin n)).injective
  apply Subtype.ext
  simpa only [pairIndex, Multiset.toFinsupp_toMultiset] using
    congrArg Finsupp.toMultiset h

private theorem pairIndex_degree (p : Sym2 (Fin n)) : Finsupp.degree (pairIndex p) = 2 := by
  refine Sym2.inductionOn p (fun i j => ?_)
  rw [pairIndex_mk, map_add, Finsupp.degree_single, Finsupp.degree_single]

/-- Prescribe first and symmetric second derivatives. Unspecified coordinates are zero. -/
def prescribedSecondJet (first : Fin q → Fin n → ℝ) (second : Fin q → SymmetricEntries n) :
    OrdinaryJet n q (K+1) := by
  classical
  exact fun a α =>
    (∑ i, if α.val = Finsupp.single i 1 then first a i else 0) +
      (∑ p, if α.val = pairIndex p then second a p else 0)

theorem firstEntry_prescribedSecondJet (first : Fin q → Fin n → ℝ)
    (second : Fin q → SymmetricEntries n) (a : Fin q) (i : Fin n) :
    firstEntry (prescribedSecondJet (K := K) first second) a i = first a i := by
  classical
  simp only [firstEntry, prescribedSecondJet]
  have h₁ : (∑ j, if Finsupp.single i 1 = Finsupp.single j 1 then first a j else 0) =
      first a i := by
    rw [Finset.sum_eq_single i]
    · simp
    · intro j _ hji
      apply if_neg
      intro h
      have hi := congrArg (fun α : MultiIndex n => α j) h
      simp [Ne.symm hji] at hi
    · simp
  rw [h₁]
  suffices hz : (∑ p, if Finsupp.single i 1 = pairIndex p then second a p else 0) = 0 by
    rw [hz, add_zero]
  apply Finset.sum_eq_zero
  intro p _
  apply if_neg
  intro h
  have he := congrArg Finsupp.degree h
  rw [Finsupp.degree_single, pairIndex_degree] at he
  omega

theorem secondEntry_prescribedSecondJet (first : Fin q → Fin n → ℝ)
    (second : Fin q → SymmetricEntries n) (hK : 1 ≤ K) (a : Fin q) (i j : Fin n) :
    secondEntry (prescribedSecondJet first second) hK a i j = second a (Sym2.mk i j) := by
  classical
  simp only [secondEntry, prescribedSecondJet, ← pairIndex_mk]
  have h₁ : (∑ k, if pairIndex (Sym2.mk i j) = Finsupp.single k 1 then first a k else 0) =
      0 := by
    apply Finset.sum_eq_zero
    intro k _
    apply if_neg
    intro h
    have he := congrArg Finsupp.degree h
    rw [pairIndex_degree, Finsupp.degree_single] at he
    omega
  rw [h₁, zero_add, Finset.sum_eq_single (Sym2.mk i j)]
  · simp
  · intro p _ hp
    exact if_neg (fun h => hp ((pairIndex_injective h).symm))
  · simp

/-- The model jet uses the identity as its horizontal block and the given Hessian
forms as the vertical second derivatives. The vertical first derivatives can
be left zero because they do not enter the pivot Hessian numerator. -/
def horizontalModelJet {r : ℕ} (target : Fin q ≃ Fin n ⊕ Fin r)
    (H : Fin r → SymmetricEntries n) : OrdinaryJet n q (K+1) :=
  prescribedSecondJet
    (fun a i => Sum.elim (fun j => if i = j then 1 else 0) (fun _ => 0) (target a))
    (fun a => Sum.elim (fun _ => 0) H (target a))

theorem firstPivotMatrix_horizontalModelJet {r : ℕ} (target : Fin q ≃ Fin n ⊕ Fin r)
    (H : Fin r → SymmetricEntries n) :
    firstPivotMatrix (horizontalModelJet (K := K) target H) (fun j => target.symm (.inl j)) = 1 := by
  ext i j
  simp [firstPivotMatrix, horizontalModelJet, firstEntry_prescribedSecondJet, Matrix.one_apply]

theorem pivotHessianNumerator_horizontalModelJet {r : ℕ} (target : Fin q ≃ Fin n ⊕ Fin r)
    (H : Fin r → SymmetricEntries n) (hK : 1 ≤ K) (a : Fin r) :
    pivotHessianNumerator (horizontalModelJet target H) (horizontalModelJet target H) hK
      (fun j => target.symm (.inl j)) (target.symm (.inr a)) = H a := by
  rw [pivotHessianNumerator_eq_of_identity_pivot _ _ _ _ _
    (firstPivotMatrix_horizontalModelJet target H)]
  · funext p
    refine Sym2.inductionOn p (fun i j => ?_)
    simp [hessianEntriesOfJet, horizontalModelJet, secondEntry_prescribedSecondJet]
  · intro k i j
    simp [horizontalModelJet, secondEntry_prescribedSecondJet]

end
end GenericRigidity.Local.MetricSymbol
