# Polynomial truncation interface v1

Owner: root. New module Jets/PolynomialTruncation.lean. Fixed public inputs are includeJetVariable/injectivity, pderiv_ne_zero_of_mem_vars and exists_maximal_pderiv at published stage3 f4e0ff83c9b223911e6e3ae03e3aa1de6540d75d.

For P in order-s jet coordinates and t≤s, if every nonzero formal variable derivative has coordinate order≤t, then P is the rename of a polynomial Q on order-t coordinates. A nonconstant P admits such a representation at its maximal occurring derivative order, with a nonzero partial in the exact top block. This is necessary because the descent chain lives in one common ambient jet order while its actual highest order may drop; the critical-symbol fresh-block lemma must not silently assume the ambient order is the actual one.

Also expose exact evaluation and partial-derivative compatibility under this inclusion. These are finite ordinary-jet algebra facts, not codimension or generic avoidance. External Exceptional/AugmentedSymbol remains owned by session e4cbbadd.
