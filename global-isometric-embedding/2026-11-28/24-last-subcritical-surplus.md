# One further allowed surplus: Gram monotonicity through D−d=n−1

For n≥6 the conclusion of note 22 holds also for D−d=n−1, still with D<N. This requires an additional differential condition on a particular algebraic stratum. A count from the ranks alone does not give this improvement.

## The only new equality case

Retain the notation of note 22. For a negative Gram difference and r<n we still have r_H≥l+1. For r≥n, (3) there gives 2r_H−r≥n whenever j≥2 (at j=2 it is at least 2n−5, and the other endpoint is no smaller than n for n≥6); for j=0 it is at least n. For j=1 the value is r−2. The case r=n was excluded using total symmetry in note 22. All ranks r≥n+2 thus satisfy the strict count. Only r=n+1,j=1 remains, with r_H=n. Unless l=n the original symbol already suffices: r≥2l−(n−1) implies l≤n. In the equality case we shall gain one more independent symbol row.

## Classifying an exceptional quartic catalecticant

All pointwise arguments here may be made over C. Let A, viewed as a middle catalecticant, correspond to a quartic P. Let V=ann W=ker A with W=im A. Put m=n−1. In the equality case dim V=N−n−1=binom(m+1,2)−1, and the Jacobian rank of its vector of quadratic evaluations Ψ is t=n−1=m. As in (3) of note 22, restrict to an m-dimensional linear subspace with dominant image. Restriction on V is injective, with image a hyperplane among all quadratics on that subspace. Write its coordinates y and one complementary coordinate s. The quadratic vector takes the form

    Ψ(y,s)=q(y)+s L(y)+s² c

with q consisting of a basis of the said hyperplane. The map dq_y has full column rank m except at directions y for which y⊙v is a multiple of the fixed nonzero symmetric tensor annihilating that hyperplane, for some v≠0. A quadratic has at most two projective linear factors, so the exceptional locus lies in at most two lines; the origin may also be included. Its complex codimension is at least two.

The rank of dΨ nowhere exceeds m. At s=0 this implies L(y)=dq_y b(y), with b uniquely determined wherever dq_y has full rank. Its components are rational functions regular there, obtained by inverting any nonzero minor. A rational function on affine complex m-space regular off codimension ≥2 is polynomial: a nonconstant irreducible denominator in a reduced fraction would give a polar hypersurface. Homogeneity makes b of degree zero, hence constant. A linear shear now removes the mixed term, leaving Ψ=q(y)+s² c'. At s=1 the same rank condition gives c'=dq_y b'(y); these again extend polynomially, but have degree −1, so c'=0. Thus every quadratic in V ignores one fixed coordinate. Dually W contains ℓT* for a fixed linear form ℓ, and has just one further dimension.

Take ℓ as a variable of the quartic, with y denoting the remaining variables. Restriction of all second derivatives of P to ℓ=0 spans a single quadratic q₀(y), since all but one dimensions of W contain the factor ℓ. Expand P=P₀(y)+ℓP₁(y)+ℓ²P₂(y)+ℓ³P₃(y)+cℓ⁴. All second derivatives of P₀, all first derivatives of P₁, and P₂ are multiples of q₀. If q₀ has rank at least two, symmetry of derivatives forces P₀=P₁=0: for any function whose gradient is a constant vector times q₀, equality of mixed derivatives would otherwise make the gradient of q₀ always parallel to that vector; apply this also to each first derivative of P₀. If q₀ has rank one, these same equations say P₀ and P₁ are powers, up to constants, of the same linear form and P₂ is its square up to scale. The quartic would then depend on at most three linear variables, contradicting W⊃ℓT* for n≥6. Consequently

    P=ℓ² Q,                  Q restricted to ℓ=0 has rank n−1.

For the last assertion the span of its second derivatives has dimension at most rank(q₀)+2: the pure y derivatives are multiples of ℓ², the mixed derivatives are ℓ times forms from the image of q₀ modulo ℓ², and the last derivative supplies at most one more. Our rank n+1 forces the claim. In particular the repeated factor is unique. On this stratum the tangent space of the locus of such quartics is

    ℓ² Sym²(T*) + ℓ Q T*.

Indeed the parametrization ([ℓ],[Q])↦[ℓ²Q] is proper on the projective product, has a unique preimage at these points and injective differential modulo rescaling because ℓ does not divide Q and Q has rank at least n−1. Thus it is a local embedding with no other nearby sheets. One may use algebraic defining equations on the smooth locus with this tangent kernel.

## An extra independent highest-weight equation

On an open patch in the equality stratum add to the old system the equations that the full symmetrization of the Gram difference belongs to the quartic locus just classified. Their coefficients are rational in immersion jets apart from selecting algebraic defining equations for that fixed locus. The normal variation of a second form at highest weight three is ξ² u or ξ² v; contributions from tangent variations and variations of projections or bases have lower weight, as in note 11. Thus the top-weight variation of the quartic is, up to a nonzero fixed scalar,

    ξ² (B_G* v−B_f* u).

Here products of forms mean symmetric polynomial multiplication. We show that on the kernel of the previous metric and stress symbol this element can equal a nonzero multiple of ξ³ℓ. Choose a general ξ realizing the restriction rank, not proportional to ℓ, for which the normalized joint stress S has S(ξ,ξ)≠0. The complement to the joint kernel used for δS maps under A onto W. Choose δS there with AδS=ξ⊙ℓ. Set u=−B_fδS/S(ξ,ξ) and v=−B_GδS/S(ξ,ξ), killing both stress blocks. Then B_G*v−B_f*u is a nonzero multiple of ξ⊙ℓ. The remaining metric row is canceled by choosing the difference of the two tangent variations proportional to ℓ. This gives the claimed nonzero symbol value.

But ξ³ℓ does not lie in ℓ² Sym² + ℓQT*. Divide by ℓ and reduce modulo ℓ: the cube of the nonzero restricted ξ is not divisible by the full-rank restricted Q. Hence at least one added defining equation has independent principal row over the rational-function field. Its scalar order is bounded at this fixed n. Prolonging that row adds C(L)−O(L^{n−1}) to the finite Jacobian rank by exactly the triangular symbol argument of note 11. The equality coefficient d drops to at most d−1 and the negative branch is excluded as well.

To take account of jumps, on any open region with negative A select a smaller region with constant joint-kernel rank, constant rank of A, and constant generic restriction rank (these finite ranks admit constant-rank open subsets via their minors). Every nonexceptional such patch was already counted. On an exceptional such patch the quartic equations hold throughout, so their prolongations are legitimate. This finishes the proof of (1) in note 22 for the extra surplus n−1. The argument does not address k=0 at D=N.
