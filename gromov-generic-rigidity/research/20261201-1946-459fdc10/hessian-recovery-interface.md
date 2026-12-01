# Recovering ordinary first and second derivatives

Root owns `Local/HessianRecovery.lean`. The fixed dependency is this session's
TangentVariation.lean blob 868cdf3859d4eefa5d9839323bda50e8ed26806b,
whose Gram inverse and canonical correction are actually constructed and
compiled. No foreign graph or Hessian module is changed.

At a fixed point with injective df, let Γ be the canonical inverse-Gram
correction. Assume the scalar covariant Hessian of u is the pairing of one
normal vector ν with the normal Hessian of f. The theorem constructs the
metric tangent lift of du and adds ν. Its inner-product functional then
matches every first and second ordinary derivative of u with that of f.
This is Section 2's passage from the normal-Hessian span to equation (ordinary).

The normal-Hessian membership itself must still come from the common symbol
and pencil-intersection argument. It is an explicit input, not an assumption
of the ordinary matching conclusion. A corollary will include the scalar
translation and all actual derivatives of order zero through two.

Source: finite-dimensional real inner-product space; target: real Hilbert
space. This algebraic step needs an injective differential only at its point,
and does not assume any comparison map is generic or close.
