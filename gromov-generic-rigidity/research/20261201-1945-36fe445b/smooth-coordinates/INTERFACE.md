# Stage 3 smooth coordinate calculus

Input e31ed878fe9fcc406a344d02ff1ff1c6155f3de1, namespace GenericRigidity.Jets.Ordinary; explicit global Euclidean functions on Fin n → ℝ and ContDiff ℝ ∞. Frozen target types:
```lean
theorem coordinatePartial_eq_fderiv (i : Fin n) (f : (Fin n → ℝ) → ℝ) (x : Fin n → ℝ)
    (hf : DifferentiableAt ℝ f x) :
    coordinatePartial i f x = fderiv ℝ f x (Pi.single i 1)
theorem contDiff_coordinatePartial (i : Fin n) (hf : ContDiff ℝ ∞ f) :
    ContDiff ℝ ∞ (coordinatePartial i f)
theorem contDiff_partialWord (w : List (Fin n)) (hf : ContDiff ℝ ∞ f) :
    ContDiff ℝ ∞ (partialWord w f)
theorem partialWord_perm {v w : List (Fin n)} (h : v.Perm w) (hf : ContDiff ℝ ∞ f) :
    partialWord v f = partialWord w f
def smoothJetAt (s : ℕ) (f : (Fin n → ℝ) → Fin q → ℝ) (x : Fin n → ℝ) : OrdinaryJet n q s
theorem partialWord_eq_smoothJetAt (hf : ContDiff ℝ ∞ f) (x : Fin n → ℝ) (a : Fin q)
    (α : MultiIndex n s) (w : List (Fin n)) (hw : ∀ i, w.count i = α.val i) :
    partialWord w (fun y => f y a) x = smoothJetAt s f x a α
def indexOfWord (w : List (Fin n)) (h : w.length ≤ s) : MultiIndex n s
theorem partialWord_eq_smoothJetAt_indexOfWord (hf : ContDiff ℝ ∞ f) (x : Fin n → ℝ)
    (a : Fin q) (w : List (Fin n)) (hw : w.length ≤ s) :
    partialWord w (fun y => f y a) x = smoothJetAt s f x a (indexOfWord w hw)
```
Dependencies: one-dimensional derivative of Function.update, symmetry of second Frechet derivative of a C² map, differentiation of evaluation at a constant vector, List.Perm induction and multiplicity characterization. This only establishes smooth-coordinate consistency, not the general metric formula.

Extension: `frechetDirections (w : List (Fin n)) : Fin w.length → (Fin n → ℝ)` places the first applied coordinate vector in the last multilinear slot (Fin.snoc). `partialWord_eq_iteratedFDeriv (w) (hf : ContDiff ℝ ∞ f) (x) : partialWord w f x = iteratedFDeriv ℝ w.length f x (frechetDirections w)`. This directly relates the ordinary coordinates to mathlib's Fréchet derivative object; permuting coordinate words is handled by partialWord_perm.

The optional additional frechetDirections / partialWord_eq_iteratedFDeriv proposal above was withdrawn before publication. The direct attempt was interrupted in a saturated build environment; no Lean theorem or failure of that mathematical equality is asserted. The frozen delivered result is the original mixed-partial permutation theorem, proven by Schwarz, together with the first-order Fréchet comparison and canonical array access for every word.
