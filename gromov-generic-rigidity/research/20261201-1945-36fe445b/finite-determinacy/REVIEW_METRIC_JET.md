# Independent in-session review of finite formal metric jet coordinates

Reviewer: ordinary_jets. Author: root. Reviewed all of `lean/GenericRigidity/Jets/MetricJet.lean`, SHA256 `ded16905ad4ab8cd52eae44ea47e1d5922bd4dbdb762f863c9469aa27b2a90f3`, the complete file's mathematical prerequisites in MetricPolynomial.lean and Ordinary.lean, and the frozen expectations in `metric-jet/INTERFACE.md`. Manuscript: publication 98f2a08cd9771f65dffec2af562e912dc3ec6385, English source blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1, “A relation of least order”, lines 50–59. This review addresses only the finite algebraic coordinate encoding.

## Representation and bounds

The full formal coordinate labels are (target component a, finitely supported ordinary multiindex m); coordinatesThrough s tests ∑ᵢmᵢ ≤ s. boundedCoordinateEquiv preserves a and converts the exponent to/from the finite-domain coordinate function with the same componentwise entries. Both inverse equalities are proved componentwise; the new Fintype is transported along the actual equivalence. card_boundedCoordinates consequently counts q·choose(n+s,n) formal coordinate labels, i.e. the dimension of the ordinary input coordinate array shown separately by finrank_ordinaryJet. It asserts no finite real dimension of the polynomial ring. The formula is valid for zero q or n.

The ordinary directions list represents a multiindex with the right multiplicities by Ordinary.count_directions. length_directions identifies the word length with the total multiorder. In the full formal ring, metricCoefficient is ∑ₐX(a,eᵢ)X(a,eⱼ). Each totalDerivative is a genuine ring derivation over ℝ shifting X(a,m) to X(a,m+eᵢ) without a factorial. Its commutator vanishes and iterating it is invariant under permutation of the word. A derivative of word length l depends on coordinate variables only through l+1. The present theorem weakens this precise bound to the common s+1 for all α of degree ≤s. This supports an actual single finite polynomial domain for all output entries, with q·choose(n+s+1,n) coordinate labels.

## Algebraic comparison and remaining analysis

metricJetPolynomial uses the canonical supported-subalgebra equivalence and an honest rename to ordinary bounded coordinates. It does not choose a polynomial fitting sampled jets. The first-order symmetry i↔j survives iteration of the same formal derivations, then is transported through precisely the same equivalence. formalMetricJet evaluates each polynomial on a supplied arbitrary finite jet. Although it presents an n by n array, both symmetry theorems identify repeated entries. There is no count of independent target metric entries n(n+1)/2 in this file.

rename_metricJetPolynomial reinserts the bounded variables into the existing full ring; the composition through boundedCoordinateEquiv is proved equal to subtype inclusion componentwise, proving exact equality of polynomials. eval_metricJetPolynomial follows via evaluation after renaming. This statement uses a full assignment K and its restriction to finite labels. For an independently provided J and any K agreeing on those labels, function extensionality immediately identifies formalMetricJet J with evaluation of the universal expression. I checked this latter formulation separately in Lean.

The paper's analytic expression derivatives of f*δ for arbitrary smooth f requires a chain rule identifying pointwise analytic coordinate differentiation of jet-polynomial evaluation with the formal derivation. Successive ordinary derivatives and the usual mixed-partial interchange must be justified on the smooth coordinate domain. A bridge from the symmetric coordinate array to an independent symmetric-index representation, quadratic-degree bounds for the metric jet entries, algebraic dependence, minimality, and the subsequent symbol arguments also fall outside the reviewed module. The formal metric polynomial has the intended source-order bound in all finite orders. No disagreement with the frozen interface was found.

## Reviewer-run checks

Pinned `lake build GenericRigidity.Jets.MetricJet` succeeded (4461 jobs). I printed axioms of card_boundedCoordinates, metricDerivative_mem_of_multiIndex, metricJetPolynomial_symm, rename_metricJetPolynomial and eval_metricJetPolynomial; only propext, Classical.choice and Quot.sound appeared. A fresh `lake env lean --stdin` typechecked the explicit agreement comparison:
```lean
example {n q s : ℕ} (J : OrdinaryJet n q (s+1)) (K : Coordinate n q → ℝ)
    (h : ∀ v : Fin q × MultiIndex n (s+1), J v.1 v.2 = K (ordinaryCoordinateInclusion v))
    (α : MultiIndex n s) (i j : Fin n) :
    formalMetricJet J i j α = MvPolynomial.eval K (metricDerivative (directions α) i j) := by
  have h' : (fun v : Fin q × MultiIndex n (s+1) => J v.1 v.2) = K ∘ ordinaryCoordinateInclusion :=
    funext h
  rw [formalMetricJet, h', eval_metricJetPolynomial]
```
No source modifications by reviewer.
