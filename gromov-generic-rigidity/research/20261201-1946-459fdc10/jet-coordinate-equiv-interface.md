# Compatibility of the two published finite-jet coordinate APIs

Primary Finsupp coordinates are fixed at 87df046f42e62460684752d3eba177b4ca66ab14,
Basic blob a3f92886e01930d941024dcdd94ed2e1181cb58d, Taylor blob
9cccd070cd09b31dce4a2196c78b13b85812469a. Alternative bounded tuple coordinates
are fixed at 9d26a4e, Ordinary blob 37a7f08d7838531001e02b42a16f01e1d01c742d.

`LocalRigidity.ordinaryIndexEquiv n s` maps a bounded tuple to its finitely supported
exponent. `LocalRigidity.ordinaryJetEquiv n q s` is the continuous linear equivalence on
the full jet arrays induced by that index equivalence; target coordinates stay fixed.
`taylorPolynomial_ordinaryJetEquiv J a` equates the two factorial-normalized polynomial
realizations component by component. There are no positivity requirements on n,q,s.
This module neither introduces a third jet type nor changes either existing definition.

The corollary `jetAt_ordinaryTaylorPolynomial J` recovers the reindexed data by applying
the primary jet extractor at zero to the alternative Taylor polynomial. This is derived
from the fixed primary realization theorem and the equality of the polynomials.
