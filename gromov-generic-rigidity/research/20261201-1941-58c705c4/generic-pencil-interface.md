# Actual generic normal-Hessian pencil, v1

Root owns Local/GenericPencil.lean and notes. Inputs: frozen GraphPencilKernel
d8f950dbf633413073803bdf1a9c6dfe135d1642, GraphNormalWeights
971bd104481c8995c57fd3afc3911553175897fe, NormalPolynomial
d382c9f6644441158d22640853a759e6a6aff573, GramImmersion
f9e7f80fe77c7f55349a51f492ae7bf203f3616b, and root PencilClearing's actual
polynomial specialization/rank theorem. All preceding proof sources were read.

Choose the explicit graph's constant normal weights w and its nonzero Gram
determinant value d0 at the all-ones jet. Define an actual polynomial family
B_a = C(d0^-1) * sum_j C(w_a_j) * normalHessianNumerator_j.
At the model, eval(B_a) is exactly the modelPencilBasis. At every immersive jet,
it equals (d/d0) times a fixed linear combination of the component residuals.

The model independence and exact determinant coefficient kernel therefore
supply a genuine nonzero polynomial via PencilClearing. Multiply by the Gram
denominator. At its nonzero smooth jets, immersion follows, B has r independent
columns inside the component-Hessian span, and its coefficient kernel equals
span(B). If r=q-n, the already proved dimension bound identifies this span with
the entire actual component-Hessian span.

Consequently, with a separately surviving actual metric-symbol coefficient,
every arbitrary common-metric comparison component lies in that Hessian span.
This supplies the ordinary first/second matching input. No model-kernel,
generic independence, immersion or Hessian recovery is merely presumed in the
existence theorem; all must follow from the actual explicit polynomial.
The eventual common-order product and global Whitney avoidance remain separate.
