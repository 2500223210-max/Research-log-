# Normal residual to ordinary scalar two-jet

The coefficient-constancy collaborator reviewed the coordinator's entire
`GenericRigidity/Local/HessianRecovery.lean`, Git blob
35a7f1fe3885fcd8e97a8f2299f37a08f2fa6666, SHA-256
e077e9b99123e9470c1cfd44f900b98c985ccb2ef22f367992a281278d3a61c7, together with the
definitions and used normality and pairing lemmas in TangentVariation blob
868cdf3859d4eefa5d9839323bda50e8ed26806b. The comparison is with manuscript
98f2a08cd9771f65dffec2af562e912dc3ec6385, TeX blob
00f80f4c4ae107f50d54ecf6491f1e09dcd4c7d1, Section 2 paragraph on recovering
the ordinary derivatives.

At an immersed point write D for df. Its Gram operator D†D is invertible on
the finite-dimensional source, as used in the imported construction. For a
pair of source directions the correction is (D†D)⁻¹D† applied to the ordinary
second derivative of f in those directions. Consequently the second derivative
minus D of this correction is orthogonal to the range of D. These are the
coordinate coefficients of the tangential projection; the manuscript packages
the same correction using Christoffel symbols of the induced metric.

Assume a normal ambient ν pairs with all these normal residuals to give the
scalar covariant Hessian of u. The tangent lift T of du belongs to the range
of D and pairs with D applied to a vector to give du applied to that vector.
It is orthogonal to every normal residual. Thus its pairing with each ordinary
second derivative of f is precisely du of the tangential correction, the term
subtracted in the scalar covariant Hessian. Adding ν to T gives the single
ambient covector, via the real inner product, matching both first and second
ordinary derivatives. All source direction pairs are quantified. No spanning
condition on first and second columns is required for this existence step; the
argument also makes no claim of uniqueness of the normal representative.

Choosing c = u(x) − L(f(x)) matches the order-zero value. Fixed affine
postcomposition transports the remaining positive derivative orders for a C²
map f. The paper applies this result to smooth u. The Lean statement formulates
its scalar input explicitly using the derivatives appearing on both sides of
the hypothesis, so the algebraic implication needs no separate smoothness
assumption on u. This does not derive a third-order jet, constancy of the
covector across points, or the normal representative from the metric symbol.
The C² hypothesis and pointwise immersion are sufficient for the geometric
interpretation in the manuscript.

A fresh single-thread source elaboration in the merged project and an external
module-mode import both exited 0 under Lean 4.36.0 and mathlib
fc4f59e577feb1a4956671bc04ac18aaaf8cd842. The latter checked the exact types
and printed the axioms of both declarations, giving precisely propext,
Classical.choice and Quot.sound. It also compiled an application for an
arbitrary C² immersion at x and a constant scalar comparison with arbitrary
value t, discharging the normal premise with ν=0 while retaining every order
from zero through two. Within the stated normal-Hessian implication the
review found no critical error or mathematical gap.
