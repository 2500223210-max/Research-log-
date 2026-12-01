# Independent primary jet adapter review

Reviewed source SHA256 376769315b724bd6cfc7e311a4a75d59121e630dd60af10dfd385e3400c01ea6. Checked local Basic and Taylor Git blobs against 87df046f42e62460684752d3eba177b4ca66ab14. They match a3f92886e01930d941024dcdd94ed2e1181cb58d and 9cccd070cd09b31dce4a2196c78b13b85812469a respectively.

* The source exponent maps to its coordinate function. Summation over finite support equals summation over Fin n, so the same order bound s holds in both directions. The inverse uses the unique Finsupp with those coordinate values. The linear reindexing fixes the target label a and never permutes axes.
* Factorial equality is definitional. Exponent equality is pointwise. The Taylor theorem relabels every term in the finite sum, preserving both its monomial and its real factorial denominator. Jet entries themselves remain ordinary unnormalized derivatives. This is the local polynomial in displacement variables. Translation to a marked center is handled downstream.
* Both word recursions take the head derivative first. For a globally smooth real function, its Fréchet derivative on the i-th unit vector equals the derivative along the i-th coordinate line, and each resulting coordinate derivative is again smooth. Induction gives equality for the actual word without imposing a sorting convention. Extraction uses the same list for the corresponding exponent in both presentations and takes each target component separately. The result holds at every marked point.
* The signatures quantify arbitrary n,q,s. For zero order only the empty word contributes, and an empty target gives the unique empty family. The adapter's extraction theorem assumes global smoothness. Neighborhood-only extraction requires a germ argument. No kernel, eliminated-row geometry, or genericity follows from the adapter alone.

I found no index, normalization, or order correction to request.
