# Two independent frequencies reduce the derivative loss for a marked frame

Author derivation, pending independent review. Base 3384830. This supplements the higher-frame conclusion in globalalt-finite-variation.md. Let n<q=n+r<p at a fixed regular marked point and impose the same generic first-endpoint conditions. Write k for the highest metric-identity order used to reconstruct H, and s≤k for the actual order of any chosen identity P with nonzero principal row. At the marked point, choose such an identity of the smallest s available if desired. With e≥0, equality of the two metric jets through

    k + floor((s−1)/2) + e

suffices for second-frame agreement through e; for e≥1 it gives one-motion agreement through map order e+2 by the finite-frame argument cited above. This concerns arbitrary finite partner jets, without assuming a smooth equal-metric neighborhood. It changes only the order needed in the polarized norm calculation.

Let L(ξ) be the principal row of P composed with its coordinate projection, regarded as a scalar linear functional on all symmetric forms. It is nonzero as a polynomial, homogeneous of degree s and kills ξ⊙v for every v. In particular s≥2. For s=0 the constant symmetric coefficient matrix kills every ξ and vanishes. For s=1 write its coefficients as T_ijk symmetric in i,j and antisymmetric in j,k by L(ξ)ξ=0; the two opposite adjacent-transposition signs contradict the braid relation, forcing the tensor zero. Fix ζ,θ real with L(ζ)(θ²)≠0, possible by nonzero rank and polarization.

Use separate variables t,u and variation multipliers exp(tλ·x), exp(uμ·x). Comparing the mixed second derivative of P across the two realizations, divide out the common exponential. At a point this leaves a polynomial in t,u. Its homogeneous term of total degree s+2 in the dP part is

    tu L(tλ+uμ)(λ⊙μ) [⟨Sν,Sν'⟩−⟨ν,ν'⟩],

where S is the comparison of normal directions from the first-span reconstruction. All other dP terms have smaller total degree. Write a=floor((s+2)/2), b=ceil((s+2)/2) and d=s−min(a,b)=floor((s−1)/2). In the Hessian-of-P part the coefficient of t^a u^b uses no more than s−a derivatives of the first normal form and s−b of the second: in a derivative of order h the exponential consuming j derivatives leaves h−j on the normal form. Thus the chosen coefficient agrees across endpoints as soon as h_f^* S and h_g^* agree through order d, including arbitrary chosen smooth normal fields. Metric agreement through k+d gives this by the fixed full-row-rank kernel matrix for H and smooth right inverse on a complement. For e-jets in the source, apply the same coefficientwise calculation after removing the common exponential at the variable source point; it needs only d+e matching derivatives of the normal forms and e matching derivatives of the measured metric coefficients. These follow from metric equality through k+d+e.

It remains to guarantee that the chosen bidegree really sees the norm bracket. Set λ=ζ+δθ, μ=ζ−δθ, where δ is a third scalar. Modulo the direction tλ+uμ, the two classes are 2uδθ/(t+u) and −2tδθ/(t+u). This identity may be computed in the rational function field and cleared, since all original expressions are polynomials. The coefficient of δ² in tu L(tλ+uμ)(λ⊙μ) is consequently

    −8 t²u² (t+u)^(s−2) L(ζ)(θ²),

with ⊙ the sum of the two tensor products. Every t^a u^b term with a+b=s+2 and a,b≥2 occurs with nonzero coefficient. The indicated balanced coefficient is thus nonzero for a real choice of δ and is a unit in the source e-jet ring. The norm bracket now vanishes through e for all normal frame pairs. In the case e≥1 the usual skew-adjoint, five-slot calculation applied modulo terms of order e gives the remaining frame agreement. No analytic existence or frequency limit is required.

**A shorter monomial test for smooth partners.** In the matched ambient-field formulation of two-variations.md, at the center use just W=u(η·x)²/2 and Z=v(ζ·x)^s/s!, with ambient u,v and fixed covectors η,ζ. Since s≥2, the first nonzero homogeneous term in the mixed metric difference has degree s. It is precisely

    ⟨u,(TTᵗ−I)v⟩ (η⊙ζ) (η·x)(ζ·x)^(s−1)/(s−1)! .

Each term differentiating T leaves the corresponding multiplier undifferentiated, increasing its vanishing order by one, so that term has degree at least s+1. Pairing the displayed normalized monomial with the order-s row of dP gives (∂_η L)(ζ)(η⊙ζ) times the ambient scalar. The identity L(ζ)(ζ⊙η)=0 differentiated with respect to ζ along η gives

    (∂_η L)(ζ)(η⊙ζ)=−L(ζ)(η⊙η).

Choose ζ where L≠0, then η where the right side is nonzero. Thus TTᵗ=I. This formulation uses only the same first-variation tangent identity, two ordinary polynomial multipliers and the product rule. The subsequent skew-polarization proof gives constancy as before.

Likewise, in the balanced finite-order test take the two homogeneous polynomials (λ·x)^a/a! and (μ·x)^b/b! with a+b=s+2. Testing dP at the center on their differentiated product extracts exactly the coefficient of t^(a−1)u^(b−1) in L(tλ+uμ)(λ⊙μ). Each first variation through order s now needs at most s−a or s−b derivatives of its normal form. To get e derivatives in the center, translate these same tests to be centered at a varying source point, then differentiate the coefficient identities there; differentiating the originally fixed-center multiplier after evaluation is unnecessary. This is equivalent to the bivariate exponential calculation above.
