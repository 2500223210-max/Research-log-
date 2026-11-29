# The maximal-target full scalar jet closes at the symbol threshold

Internal research, 2050 team. Let p=n(n+1)/2, q=p−1, t=ceil(n/2), D=t+1. For n≥7 we construct a cubic map for which the scalar D-jet kernel of full first/second-row containment prolonged through D−2 has dimension q+1, exactly the affine coordinate span. By a maximal minor this holds on a nonempty raw D-jet Zariski open. The symbol lower bound in 2113/globalalt-scalar-order-limits.md makes this sharp among full jet tests with D≥3. The order 2 tautology for a full two-frame gives no propagation to degree 3. For n=4,5 the two Hamming layers already give D=n−1, for n=6 the cited sixth-dimensional construction gives D=4. For n=3 the coordinate squares and the extra sum square kill the top cubic symbol (the only squarefree cubic is x₁x₂x₃), so D=3 suffices. For n=2, q=n, full second-order frame equations already give the affine coordinate 2-jets and have no higher symbol. The new uniform argument below needs n≥7.

## Normalized matrix and a transverse cubic perturbation

Use the baseline of 2113/cubic-full-frame.md, commit 84d02a6. Put L=Σxᵢ and fix an anchor pair e₀. Its tangent coordinates are Fᵢ=xᵢ+i xᵢ²L/2 (i is the integer index); its remaining coordinates are φ_e=x_ax_b−x_{e₀,1}x_{e₀,2} for all unordered pairs e={a,b}≠e₀. Perturb these normal coordinates to φ_e+εH_e with homogeneous cubics H_e. At 0 the first columns and nonanchor mixed columns form the same frame for all ε. Subtract a unique affine combination to normalize a candidate scalar jet by setting its value, gradient and all nonanchor mixed derivatives at 0 to zero. Call the residual prolongation matrix on these normalized jets B(ε). Solve for the smooth frame coefficients a_i,b_e first, then impose the remaining row equations as Taylor identities through degree D−2. Matrix coefficients are analytic in ε (fixed frame inverse).

For clarity we record exactly which Taylor layers of the baseline are used. For a normalized baseline homogeneous lowest term U_s, s≥2, the Hessian at degree s−2 is given by Σb_e^{[s−2]} Hess φ_e. The selected entries give b_e^{[s−2]}=∂_eU_s; we use ∂_e=∂_a∂_b. The pure squares and (Σ∂ᵢ)² annihilate U_s. At s=2 normalization then annihilates U_s itself. The degree s−1 gradient equations, by homogeneous Euler contraction of the Hessian identity with x, give a_i^{[s−1]}=(2−s)∂ᵢU_s. Lower coefficients vanish by the invertible frame. If the pure Hessian equations are available through degree s, then
[
 (U_{s+2})_{ii}=i(L+2x_i)(2-s)\partial_iU_s .
]
Commuting ∂ⱼ²,∂ᵢ² gives 2(i−j)(2−s)∂ᵢⱼU_s=0. Thus a nonzero lowest normalized term of degree s≥3 cannot survive with Hessian residual zero through degree s. These computations also apply to truncated inhomogeneous equations whenever their right-hand sides have zero terms through the stated degree.

In the normalized D-kernel of B(0) this rules out s≤t−1. The pure degree t+1 symbol vanishes: on squarefree degree s let T=Σ∂ᵢ be deletion and R its transpose (addition of an absent variable), so TR−RT=(n−2s)I. If T²v=0 and s>ceil(n/2), apply the norm identity to Tv at degree s−1 to get RTv=0, then ‖Tv‖²=〈v,RTv〉=0, then v=0. For s=t the Hessian equations at degree t−1 have no forcing from U_t: the baseline normal Hessians are constant and the tangent Hessian starts in degree one, with a=O(|x|^{t−1}). Thus the degree t+1 term also lies in the zero top symbol. A kernel vector is precisely a possible single U=U_t, squarefree and T²U=0. Necessity suffices below.

## First-order obstruction modulo all corrections

If the class of B'(0)U in coker B(0) is zero, take a normalized jet V with B(0)V+B'(0)U=0. Differentiate the original frame equations along U+εV, allowing the uniquely determined frame coefficients to vary. The extra Hessian forcing Σ b_e Hess H_e begins in degree t−1 because the baseline b_e start in degree t−2; the extra gradient forcing Σ b_e dH_e starts in degree t. Hence the baseline equations for V have zero Hessian forcing through degree t−2, and zero gradient forcing through degree t−1. The preceding lowest-degree argument rules out every layer of V below t−1, including the borderline s=t−2, whose commutator needs the Hessian equations at precisely degree t−2. The quadratic layer is separately excluded by normalization. Write P=V_{t−1}, allowing zero. Its leading Hessian implies P is squarefree and T²P=0. The differentiated tangent coefficient at degree t−2 equals (3−t)∂ᵢP by the same Euler contraction. For W=V_{t+1}, the degree t−1 pure equations now read
[
 W_{ii}=i(L+2x_i)(3-t)P_i+\sum_{e\ne e_0}(H_e)_{ii}\partial_e U.
]
No V_t term enters: a contribution from its tangent coefficient times the linear tangent Hessian would have degree t. Twice differentiating the i row in j and the j row in i and subtracting gives
[
 0=2(i-j)(3-t)P_{ij}
 +2\sum_{e\ne e_0}\big[(H_e)_{iij}\partial_{je}U-(H_e)_{jji}\partial_{ie}U\big].
]
Since P and U are squarefree, applying ∂ᵢ kills both the unknown P term and the second normal sum. For each ordered pair i≠j this gives
[
                 \sum_{e\ne e_0}(H_e)_{iij}\partial_{ije}U=0.                 \tag{1}
]
Thus these tests hold after allowing **every** first-order correction. They have not been inferred from frozen commutators alone.

For any one ordered pair, the coefficients in (1) can realize any linear combination of degree-two edge derivatives applied after ∂ᵢⱼ. Indeed T²U=0 and U squarefree give Σ_{all e}∂_eU=0, so the missing anchor derivative equals minus the sum of all others, also after ∂ᵢⱼ. Cubic derivatives (H_e)_{iij} for different ordered pairs and different nonanchor labels are independent: the monomial xᵢ²xⱼ/2 prescribes only the specified repeated-index triple in that component. Other derivatives of a cubic occur elsewhere in the system and can only add conditions. We prove that the freely selectable consequences (1) already imply U=0.

## A block of seven

Designate seven variables as a block A. First assign all 35 four-element subsets of A to different ordered pairs contained in them. In the incidence graph, each subset has degree 12 and each ordered pair degree 10, so counting edges out of an arbitrary group of subsets verifies Hall's condition. Set the corresponding (1) equal to its fourfold derivative, using the complementary pair. Every monomial surviving in U has at most three A variables.

Here is the level bound on the remaining polynomial. In seven Boolean variables the degree-p primitive space is ker T in degree p. Through level 3 the squarefree spaces decompose into the raising strings R^j w, w a primitive of degree p≤3, 0≤j≤3−p. Indeed the orthogonal complement of the image of R is ker T at each level, R is injective below the middle by the commutator norm identity, and TR^j w=j(7−2p−j+1)R^{j−1}w by induction. Truncating at level 3 preserves T. On each resulting length l=3−p string rescale its basis v_j to have Tv_j=jv_{j−1}, and define the replacement raising map by R'v_j=(l−j)v_{j+1}. Use positive diagonal inner-product weights making these two maps adjoint. With the usual Boolean structure on the n−7 outside variables, the tensor product deletion is still the actual polynomial T. The new total raising operator obeys [T,R']=N−2s at total degree s, with N=p+3+(n−7)=n−4+p. The same norm argument as above excludes T²-kernel above ceil(N/2) on this summand. For n odd and s=t all summands disappear; for n even the only possible summand has p=3. Thus in the even case each surviving U has block degree exactly 3, is block-harmonic (T_A U=0), and has positive outside degree t−3 because n≥8.

For each outside index a, the 14 previously unused ordered pairs (i,a),(a,i), i∈A, may test two block cubic coordinates involving i, or any linear combination of those coordinates, on ∂ₐU. They can be chosen to span the dual of harmonic block cubics. Here is one explicit finite certificate avoiding a subspace selection theorem. Number A cyclically by 0,…,6. For i choose the triples {i,i+1,i+2} and {i,i+1,i+3} modulo 7. They are 14 distinct triples. On the remaining 21 triples, the 21 harmonic equations are indexed by pairs J and have coefficient 1 for J⊂I. Their determinant equals −192 for lexicographically ordered pairs and surviving triples. Reproducible exact integer verification:

~~~python
from itertools import combinations
pairs = list(combinations(range(7), 2))
selected = {tuple(sorted((i, (i+1)%7, (i+j)%7)))
            for i in range(7) for j in (2, 3)}
triples = [I for I in combinations(range(7), 3) if I not in selected]
a = [[int(set(J) <= set(I)) for I in triples] for J in pairs]
previous, sign = 1, 1
for k in range(20):
    h = next(j for j in range(k, 21) if a[j][k])
    if h != k:
        a[k], a[h] = a[h], a[k]
        sign = -sign
    pivot = a[k][k]
    for i in range(k+1, 21):
        for j in range(k+1, 21):
            value = a[i][j]*pivot - a[i][k]*a[k][j]
            assert value % previous == 0
            a[i][j] = value // previous
    previous = pivot
assert sign * a[-1][-1] == -192
~~~

Consequently ∂ₐU=0 for every outside index (apply the constant block test to each outside monomial). This contradicts positive outside degree unless U=0.

Finally the map ker B(0)→coker B(0) induced by B'(0) is injective. Choose a complement to the baseline kernel and eliminate its pivot columns and rows. The residual matrix on the kernel has zero constant coefficient and first coefficient of full column rank; an appropriate minor has nonzero leading coefficient in ε. The normalized kernel is zero at sufficiently small nonzero ε. All constraints are ordinary finite jet linear algebra. The full, unnormalized matrix then has exactly the coordinate span, and nonvanishing of the rank and frame minors gives the general open assertion.
