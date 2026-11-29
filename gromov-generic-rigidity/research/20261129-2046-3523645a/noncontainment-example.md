# Why the scalar certificate cannot remove the partner-span step

Team 20261129-2046-3523645a. This local counterexample concerns a proposed shortcut in the new simplification. Its first endpoint satisfies the scalar Hessian kernel conclusion and the intrinsic rational symbol test, while it has an equal-metric partner with a different span. The fixed generic rigidity statement makes the additional jet exclusion of proof.md §3 and is compatible with this example.

For every n≥3 take ambient dimension q=n+1 (so q<n(n+1)/2). On a neighborhood of the origin with real variables x,y and t in R^{n−2}, set z=x+iy and use the complex polynomial with three components
\[
  P(z)=(z-z^3/3,\ i(z+z^3/3),\ z^2).
\]
In the same source coordinates put f=(Re P,t) and g=(Im P,t). To check the metric directly, write P'=a+ib with real vectors a,b. The complex bilinear square of P' is
\[
 (1-z^2)^2-(1+z^2)^2+4z^2=0,
\]
so a,b are orthogonal with equal length. The two ordered pairs of surface derivatives are (a,−b) and (b,a), respectively. They have exactly the same real Gram matrix. The remaining coordinate derivatives are the same independent orthonormal vectors normal to the first three ambient coordinates, so the product maps have identical first fundamental forms. Their first derivatives have full rank at the origin and near it. At the origin the third ambient direction is normal to each surface tangent plane. In this direction the only nonzero second derivatives of f are f_xx=2e₃ and f_yy=−2e₃, and those of g are g_xy=g_yx=2e₃. In particular no constant orthogonal map takes the full second derivative data of f to those of g. The one-dimensional normal form spaces are distinct at the origin. These computations are made before either endpoint is reparametrized.

**Scalar rigidity holds at this first endpoint.** Use the first two real ambient coordinates of f and its t coordinates as graph parameters; their Jacobian is invertible at the origin. Its vertical graph function F has Hessian of rank two there: its differential at the origin vanishes and the original 2 by 2 Hessian of the height z↦Re z² is nonsingular. The rank stays at least two on a neighborhood. For any smooth u with Hess u=b Hess F the scalar b is smooth there, from a nonzero Hessian entry. Equality of third mixed derivatives gives
\[
 (\partial_i b)F_{jk}=(\partial_j b)F_{ik}.
\]
If db is nonzero at a point, all columns of Hess F are proportional to db at that point, forcing rank at most one. Therefore db=0, and the solutions are exactly the affine combinations of the coordinate functions and F. This also gives the finite scalar kernel condition: for a graph jet of order D≥3 with rank Hess F≥2 at the base point, the jet of b through D−2 is recovered via one pivot entry. The displayed equation holds through D−3. Its constant-coefficient linear part in db is injective. By successive differentiation, all positive-order derivatives of b through D−2 vanish: at each order lower derivatives of db have already vanished, leaving the same injective operator on each derivative of db. The Hessian identity then gives the indicated affine combination through the full D-jet.

**The intrinsic symbol test holds too.** In fact, for n≥3 it holds for every line H spanned by a nonzero form h. Suppose a constant quadratic form c belongs over the rational function field to H+ξ⊙U*. The generic rank of the latter is n+1: a direction with h nonzero on ker ξ exists, and for it h is outside ξ⊙U*. Every augmented (n+2)-minor therefore vanishes identically as a polynomial in ξ. Fix u with h(u,u) nonzero. For any v there is a nonzero covector ξ killing both u and v. At this ξ the original n+1 columns are independent because h(u,u) is nonzero. The vanishing augmented minors give c=λh+ξ⊙w at this ξ. Evaluating on u,u fixes λ=c(u,u)/h(u,u) independently of v. Evaluation on v,v now yields c(v,v)=λh(v,v) for every v, hence c=λh. This is the basis-invariant rank assertion used by §3.

Thus even for a hypersurface with a full second-order ambient frame and a rigid scalar Hessian system, the metric can have a remote partner with a transverse normal-form line. One must still derive containment, or otherwise exclude such partners, by some further hypothesis on the first endpoint. The example offers no lower bound for the order of all possible proofs or an obstruction to an entirely different criterion.
