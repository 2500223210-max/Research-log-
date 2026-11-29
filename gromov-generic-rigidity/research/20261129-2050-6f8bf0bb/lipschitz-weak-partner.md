# An endpoint with Lipschitz highest derivative

Internal research note, 2050 session. Work on a coordinate patch with n<q<n(n+1)/2 and the fixed constant measurement projection π of directional-lengths.md. Assume the smooth first endpoint f is in both the universal-symbol open set there and the independent scalar-matrix open set of scalar-span-finite.md. Write k≥2 for the actual order of the universal relation P. A second endpoint g in C^{k−1,1}_loc with πm_g=πm_f on the patch is locally Euclidean congruent to f. No rank of g is imposed. The scalar argument below also applies to the equal-dimensional case whenever its universal-symbol input is available.

## The top derivative at Lebesgue points

Use a smooth compactly supported nonnegative mollifier of integral one in fixed coordinates, shrinking the patch when necessary. Put Cε(a,b)=(ab)*ρε−aεbε. For scalar components a,b of dg all derivatives through order k−1 exist weakly and are locally bounded. Differentiating Cε weakly k−1 times distributes the derivatives between its two arguments by Leibniz. This follows by the Sobolev product rule (or by mollifying the two factors before computing their distributional product derivatives). In each term Cε(c,d), at least one factor, say d, still has a locally Lipschitz representative, because at most one factor can have all k−1 derivatives. The other factor c can be only locally bounded and measurable. This includes k=2, where either differentiated factor can be the merely bounded one.

For a final derivative use
[
 \partial_j C_\epsilon(c,d)(x)=
 \int \partial_j\rho_\epsilon(x-y)(c(y)-c_\epsilon(x))(d(y)-d_\epsilon(x))\,dy .
]
At each Lebesgue point x of c the average of |c(y)−cε(x)| over the kernel ball is o(1), by the Lebesgue point property and cε(x)→c(x). The other difference is O(ε) uniformly on that ball. Since |∂ρε|≤const·ε^{-n-1}, the integral is o(1). For orders at most k−1 all differentiated products converge at the common Lebesgue points, including the products with undifferentiated Lipschitz factors. Only finitely many functions occur. Intersect also with the Lebesgue sets for D²g, which are needed when k=2. In particular j^kπm(gε)(x)→j^kπm(f)(x) almost everywhere: sum the commutator identities and use that π is constant and πm(g) itself smooth.

## From the measured jet to ordinary scalar equations

At such an x write Λ=dP at the measured jet of f and Λε=dP at that of gε. Take φ(y)=(ξ·(y−x))^k/k! and uε=gε^a. Vary gε by φ times its a-th ambient basis vector. This gives Λε applied to the measured k-jet of dφ⊙duε equal to zero; ⊙ is the symmetrized product without a factor 1/2. At f vary by the tangential vector df((φduε)^♯), using the metric of f. It gives Λ applied to the measured k-jet of dφ⊙duε+2φ Hess_f uε equal to zero. The first term's tested k-jet uses only duε(x),D²uε(x), both bounded and convergent. Since Λε→Λ, subtraction gives L(ξ)π Hess_f g^a=0 a.e. Here L is the highest row of dP. The common kernel of all such L(ξ) is πH_f by the input. The chosen Lebesgue set is independent of ξ. Dropping the last measured slot gives e(g^a) in the span of e(f^b), where e(u)=(du,π₀∂²u) and π₀ selects all diagonals and the chosen edges. This last equivalence uses the common Christoffel term applied to du, the f-tangent/normal splitting, and the full frame minor from scalar-span-finite.md. These are second-order distributional equations with smooth coefficients.

## Direct distributional closure

Let N=2n+1 and B_N be the smooth-coefficient matrix formed by the scalar equations and all derivatives through order N−2. For a distribution u satisfying the equations, B_N j^N u=0 distributionally by the product rule. On the good open patch the kernel of B_N is exactly the span of the independent columns j^N1,j^N f^b. Using a fixed invertible minor gives smooth matrix identities expressing j^N u as c₀j^N1+Σc_bj^N f^b, with distribution coefficients c. Differentiate the rows for indices |I|≤N−1 and subtract the I+eᵢ row. It follows that j^{N−1}(1,f) ∂ᵢc=0. Its columns are already independent through order two, so ∂ᵢc=0. Thus all c are locally constant and u is an affine function of f. In particular g=A f+b for constants A,b.

For completeness put C=AᵗA−I, F=f−f(x₀), v=FᵗCF/2. The data equality yields e(v)=(CF)·e(f) at every point, so v is affine in f. At x₀ its value and e-row vanish, and the frame minor forces all its affine coefficients to vanish. Hence (CF)·e(f)=0 everywhere; the frame gives CF=0, and differentiation through order two gives C=0 by the same frame. This proves the stated local result without a separate regularity bootstrap. The argument uses the weak derivative of the last Lipschitz factor. It supplies no general C^{k−1,α} theorem for α<1.
