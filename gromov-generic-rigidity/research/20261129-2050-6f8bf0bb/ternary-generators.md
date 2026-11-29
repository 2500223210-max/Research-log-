# Six equations of order seven and their six characteristic points

Team 20261129-2050-6f8bf0bb. Proposed local regular-branch theorem, **unverified**. Inputs are the direct rank certificate in minimal-order.md (blob f9544cba4ae634df21a4ad66a106bb7f5df7aec6) and its propagation in ternary-hilbert.md (blob c5599b0a7b5a578727e8ad3ed454b7df1fc38ef7). The companion ternary_generator_rank.py is a complete runnable NumPy/finite-field witness for two additional small rank tests. No external commutative-algebra Hilbert-function theorem is needed here.

Use fixed source coordinates at an interior point, n=3, q=5, normal dimension two. Complexify the finite jet spaces, or take real points on the dense open conditions obtained below. Let Y_m be the irreducible algebraic closure of the order-m metric-jet image of Φ_m. The generic codimension of Y₇ is six. Choose six polynomial identities P₁,…,P₆ in its prime ideal whose differentials are independent on a nonempty smooth open subset of Y₇. Such a choice exists by the smooth-point Jacobian criterion; one may choose real polynomials since the underlying jet map is defined over R and the real jet parameter space is Zariski dense. We do not provide expanded coefficient formulas for these identities.

**Claim.** On a further open dense set of 8-jets of f, at every K≥7, the local germ of Y_K at the realized jet of f is cut out by those six identities and their ordinary source total derivatives of orders ≤K−7. The six undifferentiated identities suffice at K=7. There are dependencies among the differentiated identities. This is a local germ statement on the regular branch, simultaneous in K for smooth f having the indicated initial jet. It does not assert a six-generator global polynomial ideal across singular components or a smooth integral realization of arbitrary formal solutions.

## Extracting the quartic multipliers

Use the symbol convention in ternary-hilbert.md. The top tensor-matrix symbol of every order-seven conormal has the form M(ξ)a(ξ), with M the primitive cubic symmetric-matrix cofactor generator, and a a scalar homogeneous ternary quartic. At a good f the six-dimensional left kernel of dΦ₇ has no nonzero element supported in orders ≤6, because dΦ₆ is onto. Hence its quartic multipliers span a six-plane U in the space S₄ of ternary quartics, where S=R[ξ₁,ξ₂,ξ₃] (or its complexification). On the regular image locus the six chosen differentials recover a basis of U. Put I=(U). The following two rank tests use the Jacobian left kernel and therefore can be tested on a graph without presupposing smoothness of its represented metric in the image closure:

* the span S₁U has dimension at least 15;
* restriction of U to the plane ξ₃=ξ₂ maps onto all binary quartics, of dimension five.

Both hold generically. To check them on the common integer cubic model of ternary-hilbert.md, execute `python ternary_generator_rank.py`. Standard output begins `(6, 6, 15, 5)` after the explanatory label. The first two numbers check left nullity and quartic rank. In this model the diagonal 11 component of M is a nonzero scalar multiple of ξ₁ξ₂ξ₃. The Jacobian uses polynomial Taylor coefficients, so a row of its left kernel gives derivative-normalized symbols by dividing each entry by the multi-index factorial. Dividing its diagonal 11 polynomial by ξ₁ξ₂ξ₃ gives the quartics, up to one harmless common scale. Multiplication by the three variables and substitution ξ₃=ξ₂ are then ordinary polynomial operations in the code.

For the generic transfer, choose a nonzero maximal Jacobian minor at the witness to express a full left-kernel frame rationally nearby, using the established characteristic-zero rank upper bound. A local basis of the annihilator pencil J and then its cubic cofactor generator are also rational in the second jets. The quartics can be recovered by solving the injective degree-four polynomial multiplication map a↦M a on a fixed nonzero minor, instead of dividing an arbitrary nearby polynomial by the witness-specific monomial. At the witness all required denominators may be chosen nonzero modulo 1009: the maximal Jacobian minor exists by elimination, the displayed real diagonal-pencil basis has coefficients 0,±1,±2 up to denominators invertible modulo 1009, and multiplication using the diagonal 11 monomial gives an invertible extraction block. Therefore the nonzero minors of both auxiliary tests give characteristic-zero nonempty rank opens. On changing projection or source charts these are sufficient conditions; the dimensions computed are independent of the construction. The regular-image open for the P_i intersects this open densely, without needing the witness itself to represent a smooth point of Y₇.

## Propagation of the equations

Let A=S/I. The two rank tests imply dim A₅≤21−15=6 and A₄=(ξ₃−ξ₂) A₃. Multiplication by all variables gives A_{j+1}=(ξ₃−ξ₂)A_j for j≥3. In particular dim A_j≤6 for every j≥5.

At order K=7+t a total derivative of multi-index α, |α|=t, of P_i has highest-order symbol ξ^α M a_i. This follows from the chain rule in ordinary derivative coordinates; in Taylor coefficient coordinates a single derivative sends the jet coordinate c_β to (β_j+1)c_{β+e_j}. Each such prolonged polynomial vanishes on the full metric-jet image and thus on its algebraic closure. For K≥8 the rank of their highest symbols equals dim I_{K−3} and is at least d_{K−3}−6, with d_j=binom(j+2,2). On the other hand the full available highest-conormal dimension is c_K−c_{K−1}=d_{K−3}−6 by ternary-hilbert.md: a left kernel row with zero newest block is exactly a row of the preceding jet-map left kernel, because input truncation is onto. Thus equality holds, and dim A_j=6 for all j≥5. By induction, adding the preceding-order conormal rows spans the entire left kernel at each K.

To justify the germ assertion, restrict f's 8-jet to the rank and regular-image opens already specified. The uniform result about dΦ_K above that 8-jet ensures rank dim Y_K at every K. From the total derivatives of the P_i select c_K rows with independent differentials at the given value. Their common zero locus is smooth there and has dimension dim Y_K. The image lies in that locus. The differential of Φ_K surjects onto its tangent, so the image of a neighborhood of the realizing jet contains a relatively open neighborhood in that locus by the submersion theorem. The closure Y_K is contained in the selected zero locus since all selected equations are polynomial identities. This sandwiches all three local germs, proving the asserted local set equality and smoothness at this value; the same proof works with complex analytic germs. This separates the regular-image hypothesis at order seven from the resulting regularity at all higher orders.

## Identification of the zero scheme after saturation

The six projective characteristic covectors χ are the factors of the three rank-two singular members of the Hessian pencil. They are distinct on the generic pencil locus of ternary-hilbert.md. We prove that every quartic in U vanishes at all six, rather than inferring a particular scheme from its Hilbert function alone.

Use Monge coordinates f=(x,F¹,F²) at the point with dF=0, and write H_A(x)=Hess F^A(x). The full differential is symgrad α−2Σ_A v_A H_A(x), with α and v independent for testing conormals (arbitrary smooth representatives of input jets suffice). Write T=T₀+⋯+T₇ for the polynomial matrix of an order-seven conormal using the factorial pairing. The symmetric gradient implies T_j(ξ)ξ=0 at every j. Multiplication by H_A(x) transposes to H_A(∂_ξ); its degree-six equation is

    〈H_A(0),T₆〉 + Σ_i 〈∂_i H_A(0), ∂_{ξ_i} T₇〉 = 0.

Higher derivatives of H_A do not enter this degree. At a characteristic covector ℓ choose the singular pencil member H_c=Σ_A c_AH_A(0)=ℓ⊙μ up to a nonzero scalar. Then 〈H_c,T₆(ℓ)〉=0. All maximal minors vanish at ℓ, so M(ℓ)=0. Since T₇=aM the equation implies

    a(ℓ) β_c(ℓ)=0,   β_c(ℓ)=Σ_i 〈Σ_A c_A ∂_iH_A(0), ∂_{ξ_i} M(ℓ)〉.

Here M is formed from the pencil at the single base point, so the derivatives on it are in the polynomial variables ξ, not source derivatives of an arbitrarily moving basis. The zero/nonzero assertion is unchanged by rescaling ℓ, c or the primitive generator.

For the common cubic graph, put (x,y,z)=(ξ₁,ξ₂,ξ₃) only in the following coefficient calculation. A choice of M has diagonal 2xyz·(−1,2,−1) and off-diagonal entries

    M₁₂=z(x²−2y²−z²),  M₁₃=y(x²+2y²+z²),  M₂₃=x(−x²−2y²+z²).

Direct multiplication gives Mξ=0 and the two diagonal-pencil contractions vanish. These primitive degree-three entries thus yield the required generator. Let d_i=1,2,3, H_c=H₂−d_iH₁. From the xyz and z³ terms of the graph one obtains

    β_c = −2d_i(−x²+2y²−z²)−12xy.

At i=1 the characteristic points (0,1,t), t²=−2 give −8; at i=2 the points (1,0,±1) give 8; at i=3 the points (1,t,0), t²=−1/2 give 12−12t. None vanish, over C. These nonvanishings persist on a nonempty Zariski open locus: over a local chart of generic pencils the bad incidence is defined by rank drop C(ℓ), the proportional singular member H_c=ℓ⊙μ, and β_c(ℓ)=0, with the projective choices of ℓ,c,μ. The proportionality can be expressed by the two-by-two minors; neither H_c nor ℓ⊙μ is zero for legitimate projective choices. Projecting from the product of projective parameter spaces is closed relative to that chart. The exhibited normalized graph avoids it. Varying the normalized graph jets and transporting via coordinate charts gives the stated generic assertion; alternatively first keep an arbitrary nonsingular graph projection and translate the affine part of F, which leaves the normal differential span and the displayed adjoint test unchanged.

Thus I⊂I(χ), the homogeneous ideal of the **six reduced** points over C. At degree j≥5 their evaluation has rank six: for each chosen point take the product of five linear forms vanishing at the other points and nonzero at the chosen one; multiply by an additional nonvanishing power for j>5. Since dim(S/I)_j=6, it follows that

    I_j = I(χ)_j    for every j≥5,       I^sat = I(χ).

At degree four I₄ has dimension six, while I(χ)₄ has dimension nine. Indeed for any one of the points the other five have a pair whose joining line avoids the chosen point, since the six are not all on a single line. That joining line and three more lines give a degree-four separator. The explicit diagonal pencil description proves noncollinearity and it persists on the generic locus. Thus four-jet symbol multipliers are a proper subsystem of the six-point quartics even though the generated ideal agrees in all degrees ≥5. This identifies the projective support and its reduced scheme structure, without claiming a global differential generating set on all metric jets or solving a comparison problem away from the generic branch.
