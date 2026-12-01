module

public import GenericRigidity.Local.JetElimination
public import Mathlib.LinearAlgebra.Matrix.Rank
public import GenericRigidity.Jets.SmoothJet

@[expose] public section

noncomputable section

namespace GenericRigidity.Jets.HessianRowExpansion

open scoped ContDiff

variable {n q s : ℕ}

abbrev OrderedRow (n : ℕ) := Fin n ⊕ (Fin n × Fin n)

def collapse : OrderedRow n → Local.DerivativeRow n
  | .inl i => .inl i
  | .inr (i, j) => .inr (Sym2.mk i j)

theorem collapse_surjective : Function.Surjective (collapse (n := n)) := by
  intro r
  cases r with
  | inl i => exact ⟨.inl i, rfl⟩
  | inr p => exact Sym2.inductionOn p (fun i j => ⟨.inr (i, j), rfl⟩)

def exponent : OrderedRow n → MultiIndex n
  | .inl i => Finsupp.single i 1
  | .inr (i, j) => Finsupp.single i 1 + Finsupp.single j 1

theorem exponent_eq (r : OrderedRow n) : exponent r = Local.rowExponent (collapse r) := by
  rcases r with i | ⟨i, j⟩ <;> rfl

def index (hs : 2 ≤ s) (r : OrderedRow n) : JetIndex n s :=
  ⟨exponent r, (exponent_eq r ▸ Local.order_rowExponent_le_two (collapse r)).trans hs⟩

def matrix (hs : 2 ≤ s) (F : OrdinaryJet n q s) : Matrix (OrderedRow n) (Fin q) ℝ :=
  fun r a => F a (index hs r)

theorem matrix_eq_submatrix (hs : 2 ≤ s) (F : OrdinaryJet n q s) :
    matrix hs F = (Local.derivativeMatrix hs F).submatrix collapse id := by
  ext r a
  change F a (index hs r) = F a (Local.rowIndex hs (collapse r))
  exact congrArg (F a) (Subtype.ext (exponent_eq r))

theorem range_row (hs : 2 ≤ s) (F : OrdinaryJet n q s) :
    Set.range (matrix hs F).row = Set.range (Local.derivativeMatrix hs F).row := by
  rw [matrix_eq_submatrix]
  exact collapse_surjective.range_comp (Local.derivativeMatrix hs F).row

theorem span_row (hs : 2 ≤ s) (F : OrdinaryJet n q s) :
    Submodule.span ℝ (Set.range (matrix hs F).row) =
      Submodule.span ℝ (Set.range (Local.derivativeMatrix hs F).row) := by
  rw [range_row]

theorem rank_eq (hs : 2 ≤ s) (F : OrdinaryJet n q s) :
    (matrix hs F).rank = (Local.derivativeMatrix hs F).rank := by
  rw [Matrix.rank_eq_finrank_span_row, Matrix.rank_eq_finrank_span_row, span_row]

theorem mulVec_eq_zero_iff (hs : 2 ≤ s) (F : OrdinaryJet n q s) (v : Fin q → ℝ) :
    (matrix hs F).mulVec v = 0 ↔ (Local.derivativeMatrix hs F).mulVec v = 0 := by
  rw [matrix_eq_submatrix]
  constructor
  · intro h
    funext r
    obtain ⟨t, rfl⟩ := collapse_surjective r
    exact congrFun h t
  · intro h
    funext t
    exact congrFun h (collapse t)

def word : OrderedRow n → List (Fin n)
  | .inl i => [i]
  | .inr (i, j) => [i, j]

theorem word_exponent (r : OrderedRow n) :
    ((word r : List (Fin n)) : Multiset (Fin n)).toFinsupp = exponent r := by
  rcases r with i | ⟨i, j⟩ <;> simp [word, exponent]
  change Multiset.toFinsupp ({i} + {j}) = _
  rw [Multiset.toFinsupp_add, Multiset.toFinsupp_singleton, Multiset.toFinsupp_singleton]

theorem matrix_jetAt (hs : 2 ≤ s) {F : (Fin n → ℝ) → Fin q → ℝ}
    (hF : ContDiff ℝ ∞ F) (x : Fin n → ℝ) (r : OrderedRow n) (a : Fin q) :
    matrix hs (jetAt s F x) r a = coordinatePartials (fun y => F y a) (word r) x := by
  have hb : order ((word r : List (Fin n)) : Multiset (Fin n)).toFinsupp ≤ s := by
    rw [word_exponent]
    exact (index hs r).property
  rw [coordinatePartials_eq_jetAt hF a (word r) x hb]
  exact congrArg (jetAt s F x a) (Subtype.ext (word_exponent r).symm)

end GenericRigidity.Jets.HessianRowExpansion
