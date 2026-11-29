# Small arithmetic witness for the ternary sharpness bound

Session 2113, main 3384830569e8d4c559e5d4ec3bb8283413b9d7e9. Author derivation, pending independent review. This replaces the large rank calculation for the *restricted* map in curvature-three.md with one quintic monomial. The full-map bound may be taken from jacobian-ternary-elementary.md in this session. The certificate in curvature_ternary_symbol.py remains a separate arithmetic check.

For polynomial metric variations in dimension three through degree six, quotient by all symmetrized gradients as in curvature-three.md. The quotient has dimension 150. Restrict normal variations to start in degree three, fixing their two Hessians. To show the marked normal span varies in a generic fiber it suffices to prove that the rank of this restricted normal map is ≥140: the full quotient rank is 150 generically, so the dimension of possible Hessian variations is ≥12−150+140=2, exceeding the 1-dimensional orthogonal normal gauge.

In the dual of the metric quotient a conormal is a symmetric polynomial matrix T in dual variables (X,Y,Z)=ξ, of degrees 2 through 6, satisfying Tξ=0. Degrees zero and one have trivial quotient. Pair source and dual monomials by factorials. At a graph with shape functions F_a, conormality for the restricted normal variations is the further condition that (Hess F_a)(∂):T vanish **in degrees 3 through 6 only**. This follows by testing the coefficient w_a of each monomial of those degrees in the metric variation Σ w_a Hess F_a. Lower output degrees of the dual contraction impose no constraint.

Take the two graph components
```
F_1=(x²−z²)/2+ ε G_1,      G_1=y³+yz⁴,
F_2=(y²−z²)/2+ ε G_2,      G_2=xyz,       G_3=0.
```
Consider limits as ε tends to zero of bounded conormals. At ε=0 the homogeneous degree-two part T₂ is arbitrary subject to T₂ξ=0, a space of dimension 6 by the degree-two quotient computation. In each degree ≥3 the diagonal entries must agree, so the remaining stress is C P with deg P≤3, where
```
C_ii=2XYZ,     C_ij=−ξ_k(ξ_i²+ξ_j²−ξ_k²),   {i,j,k}={1,2,3}.
```
This follows directly from the three equations Tξ=0: if s is the common diagonal entry, the off-diagonal entries are −s(ξ_i²+ξ_j²−ξ_k²)/(2ξ_iξ_j); polynomiality forces XYZ to divide s.

Use the six sample vectors v with missing coordinate i, v_j=1, v_k=δ=±1, j<k. For each conormal, T_jj(tv)=T_kk(tv) identically by Tξ=0. Taking the difference of the j,k three diagonal constraints in degrees ≥3 (the third graph perturbation G₃ denotes zero), dividing by ε and passing to the finite-dimensional limit gives vanishing of the degrees ≥3 of (Hess(G_j−G_k))(∂):T at tv. T₂ contributes no such degrees. As in the direct product rule of jacobian-ternary-elementary.md,
```
(Hess G)(∂):T = Σ ξ_i ξ_j G(∂)T_ij,          if Tξ=0.
```
Consequently after removing the common t², we obtain the vanishing of all **positive powers of t** in
```
(G_j−G_k)(∂)(Q_v P)(tv),      Q_v=vᵗ C v=2δ ξ_i (ξ_i²−(ξ_j−δξ_k)²).
```
All derivatives of Q_v below order three vanish on tv. Hence the cubic perturbation contributes λ_v P(tv), where λ_v is the cubic operator applied to Q_v. In the six-line order (missing i=1,2,3; δ positive then negative), the values are 4,4,12,−12,−4,−4, all nonzero. The quintic part acting on Q_v times a polynomial of degree d has output degree d−2. Therefore in degrees t³ and t² the cubic term alone appears, showing that P₃ and P₂ vanish on all six listed vectors. The second constraint forces P₂=0 (opposite signs isolate off-diagonal entries, then the three pairwise diagonal sums). Cubics vanishing at the six vectors form a 4-dimensional space: in each coordinate plane the two sign equations determine the two mixed monomials from the pure cubes, and the XYZ coefficient is free.

The coefficient of t¹ gives six equations
```
λ_v P₁(v) + [(G_j−G_k)_5(∂)(Q_v P₃)](v) = 0 .
```
For each P₃ they determine P₁ uniquely if it exists because the six vectors span. At least one cubic direction in the four-dimensional space is excluded by these equations. For P₃=XYZ the quintic evaluations are (0,0,0,0,48,−48). The first two vanish since G₂−G₃ contains no quintic, the next two vanish by differentiating Q_v XYZ with ∂_Y ∂_Z⁴ on the missing-Y lines, and on the missing-Z lines Q_v XYZ contains the term 2δ X Y Z⁴, yielding 48δ X. All other surviving terms have too few Z powers. The first four evaluations force P₁=0 because those four vectors span, contradicting the last two evaluations.

We conclude that all limiting conormals lie in a space of dimension ≤6+1+3=10: at most six coefficients of T₂, the unrestricted constant of P, and at most three cubic parameters, which already determine P₁. If there were a sequence ε→0 of nonzero ε with conormal dimension ≥11, choose eleven orthonormal conormals at each ε; simultaneous convergent subsequences would yield eleven orthonormal vectors in that limiting space. Thus in every sufficiently small nonzero ε the restricted rank is ≥140. Polynomial openness gives the bound on a Zariski open dense set.

The full submersion in jacobian-ternary-elementary.md was stated with unrestricted first variations. Its full-rank assertion also implies the full normalized rank here. In its differential prescribe output data with zero constant metric variation. At a normalized graph the value variation and the variation of its first derivative can then be removed by infinitesimal ambient translations and rotations: the tangential block of that derivative is skew and its normal block is arbitrary, exactly the action of a skew ambient matrix on the standard tangent plane. This does not change the metric variation. Finally the graph tangent projection has independent higher reparametrization jets. Equivalently the original submersion lands onto all metrics of degrees 1 through 6 after fixing the value and first derivative. The two graph rank witnesses may differ; their nonempty polynomial opens intersect densely. This supplies the unverified but human-checkable proof of sharpness proposed in curvature-three.md without a large matrix certificate.
