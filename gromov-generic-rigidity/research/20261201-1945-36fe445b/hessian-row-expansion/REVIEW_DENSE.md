# Independent source review of HessianRowExpansion

Source SHA-256 `f7515870d5eeda76df8b14e31f68d6e5d9282b08c37542ab00e2b56973aab7a5`.

For a numerical primary ordinary jet, an ordered first row reads the exponent single(i,1). A second row reads single(i,1)+single(j,1). At i=j this is one second derivative with exponent 2; no factorial division or multiplication occurs. At distinct indices the two ordered positions share precisely the same jet slot. The collapse into Sym2 preserves diagonal pairs, and induction on Sym2 supplies a representative for every unordered pair. Consequently the ordered matrix is exactly the row pullback of Local.derivativeMatrix with the identity on output columns.

The statements equate row ranges as sets, row spans, matrix ranks, and vanishing of the product with every given output-coordinate vector. Reordering or duplicating constraints preserves each conclusion. No linear equivalence of the two row-indexed codomains is asserted. For n=0 both row index types are empty, giving zero rank and imposing no restriction on v. For q=0 the row vectors belong to the zero space and rank is zero. The order bound s≥2 is explicit even in these vacuous cases.

For a globally smooth map on ordinary real coordinates the final theorem identifies the matrix entry with the actual iterated coordinate derivative in the written list order. SmoothJet.coordinatePartials_eq_jetAt uses permutation invariance for the chosen multiindex word. This proof uses real derivatives of actual smooth maps and the unnormalized numerical jet convention; it makes no chart-local smoothness assertion. I found no specification or index-order defect. This is a different-author source review, using the published proof bodies. No aggregate build was repeated.
