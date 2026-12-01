# Polynomial pencil specialization and generic kernel, v1

Root owns Local/PencilClearing.lean and notes. Fixed inputs: checked stage5
PencilPolynomial at37fbd3ce7daf313caaaa9b0e2ea2764056ac598a and unchanged external
PolynomialRank atd0e87820c7107d3a74c3ec3a73ec9d4941524bf9, blob
50fc0eb62bef92cc1b66e4dea4c7faa190289666. That proof, current session and classified
records were read before reuse; the history has been merged without editing it.

Given an actual polynomial family of r forms B, substitute its entries into
the universal finite coefficient matrix and prove that evaluation is exactly
the previously constructed coefficient matrix of eval(B). Select an actual
independence minor from an independent model family, then use the actual model
kernel equality and the automatically proved kernel inclusion of each B column
to obtain one nonzero polynomial locus on which the coefficient kernel equals
their span and the r columns are independent.

Compatibility refinement of the earlier denominator-clearing plan: no fraction
field or determinant scaling lemma is needed. For the geometric application,
choose the polynomial forms to be fixed normal-weight combinations of the
already cleared normal-Hessian numerators, divided only by the fixed nonzero
model value of the Gram determinant (a real coefficient). At the model these
are exactly the independent model Hessians. At every immersive jet they are
a common scalar times combinations of actual component residuals. Linearity of
the common symbol and the dimension bound on the component span suffice.

This module proves the universal algebraic specialization/rank step. The next
GenericPencil module must supply the actual normal numerator family and model
witness, then prove actual residual recovery. No generic kernel or model
realization is hidden in a definition, and no main theorem is claimed here.
