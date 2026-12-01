# The actual prolonged scalar system on a selected-row chart

Manuscript 98f2a08c, English source blob 00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1, the two paragraphs following “How many derivatives suffice.” Lean 4.36.0 and mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842. New module ProlongedElimination.lean, blob 35aab22e7f8dfb1f899488cf48d1669abf39cbd3.

## Statements

The matrix has polynomial entries in the map jet variables alone. Its rows are indexed by a genuinely unselected first/second derivative row r and a multiindex α of order at most d. Its columns are all scalar jet coordinates of order at most 2+d. Given an arbitrary smooth coordinate map F and scalar unknown u, multiplying the matrix evaluated at j^(2+d)F by the actual scalar derivative list gives, at each row (r,α), the α derivative of the r-th determinant-cleared E_F row. The theorem evaluatedProlongation_apply_on assumes smoothness only on a coordinate open set containing the center.

On the selected chart det J_I≠0, evaluatedProlongation_kernel_iff_on proves that this matrix applied to j^(2+d)u vanishes exactly when every derivative of E_F(u) of order at most d vanishes at the center. Taking d=D−2 gives the manuscript's map orders. Coefficients in the original rational residual and in the cleared polynomial system can differ. Their finite-order vanishing is equivalent. The matrix entries produced here are the entries for the prolonged *cleared* system; no identity of the two coefficient matrices is asserted.

## Why scalar-linearity holds at every order

A JetForm stores one multivariate polynomial A_β(F) for each scalar derivative u_β. Its evaluation is Σ_β A_β(F)u_β. The universal first/second derivative matrix J has map-jet indeterminates as entries. For the selected block B=J_I, the initial expression is det(B)u_r−(J adj(B)u_I)_r. Evaluation commutes with determinants and adjugates. Cramer's identity relates this expression to det(B)E_F(u)_r on the selected chart.

One coordinate derivative replaces each term by (Dᵢ A_β)u_β + A_β u_{β+eᵢ} and raises both order bounds by one. The previously proved total-derivative theorem treats the coefficient term, jetAt_coordinate_shift treats the scalar term, and the ordinary product rule proves their sum is the actual derivative. Word induction proves the result for all orders. The construction keeps map variables and scalar variables in separate tables throughout. It does not presume scalar-linearity from the symbolic chain rule. An inclusion of lower-order forms into a common ambient order commutes with evaluation, so short and long derivative words form rows of one matrix.

A local germ extension gives the same calculation on an open source chart. The selected determinant is smooth in the source coordinates. The cleared rows are smooth there too. On the nonzero-determinant chart, each original residual is the smooth quotient of its cleared numerator by that determinant. The independently established finite-order row-change lemma, with a single scalar multiplier, identifies the two systems' vanishing jets without differentiating an inverse matrix.

## Remaining use in generic transfer

This module constructs the missing concrete polynomial matrix, in contrast to a conditional rank template. It does not itself choose the graph pivot rows, prove the model determinant chart is nonempty, extract a model witness minor, or relate every numerical kernel vector to the N+1 geometric jets on a generic chart. These require combining the specialized model computation, polynomial Taylor realization, and finite-dimensional rank comparison. No generic-rigidity or geometric metric implication is concluded from this isolated module.

## Implementation checks

One preliminary proof used ambiguous finite-sum scope around two product terms. Explicit parentheses now ensure that both terms are summed over the same scalar index. A separate proof of single-coordinate selection prevents a recursive simplifier rewrite and also exhibits explicitly that coefficients for repeated scalar coordinates are added. The dependent order in word induction is managed by a recursively computed order, independently proved to equal s plus word length.

The pinned single-threaded Lake build completed cleanly (5875 jobs, including cached dependencies). All 27 explicit public declarations passed individual axiom checks with only propext, Classical.choice and Quot.sound. The index-length function raisedOrder is axiom-free; its length identity uses only propext. The other 25 exported declarations report the three named axioms. These are author checks pending independent fixed-version review.
