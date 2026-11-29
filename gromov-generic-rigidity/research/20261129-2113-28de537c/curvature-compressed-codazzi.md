# Compressing the Codazzi comparison by the positive-dimensional Gauss tangent

Fix a comparison normal form \(k:\operatorname{Sym}^2 V\to N\) of full normal span, and let \(e_k\) be the kernel dimension of the linearized Gauss projection on the smooth manifold of rank-r Gram tensors at its Gram. Thus an infinitesimal variation of the normal forms with zero Gauss derivative, modulo variations \(\Omega k\) with \(\Omega\) skew on N, has dimension \(e_k\). All arguments below concern the ordinary Gauss derivative or the actual first covariant curvature derivative. They do not use higher true metric conormals as replacements for homogeneous cubic stresses.

## A compressed vanishing lemma

Let \(P\subset V\) have codimension j. Let a symmetric normal cubic U on the comparison end satisfy \(d\Gamma_k(U_x)=0\) for every \(x\in P\), where \(U_x(y,z)=U(x,y,z)\). The map \(x\mapsto[U_x]\) into the above quotient has rank at most \(e_k\). On its kernel \(P_0\subset P\) of codimension at most \(e_k\), one has \(U_x=\Omega_x k\) with \(\Omega_x\) uniquely determined, skew, and linear in x.

**If \(k(P_0,P_0)\) spans N, then U vanishes whenever any one of its three slots belongs to P.** First put all five arguments of \(\langle\Omega_xk(y,z),k(u,v)\rangle\) in \(P_0\). Symmetry in the first three slots and skew interchange give its negative under an order-five cycle. Thus \(\Omega_x\) has zero pairing on the full span of \(k(P_0,P_0)\), so \(\Omega_x=0\) for \(x\in P_0\). Full symmetry of U gives \(U(P_0,V,V)=0\). Now for \(x\in P\) the tensor
$$
 T_x(a,b,c,d)=\langle k(a,b),U_x(c,d)\rangle+
                    \langle U_x(a,b),k(c,d)\rangle
$$
is fully symmetric by \(d\Gamma_k(U_x)=0\). Put \(a,b\in P_0\). The grouping \((a,c),(b,d)\) gives zero, whereas grouping \((a,b),(c,d)\) gives \(\langle k(a,b),U_x(c,d)\rangle\). Spanning forces \(U_x=0\). In particular there is no need to posit separately that a quartic Gauss tangent is determined by its restriction to \(P_0^4\). It is the equality of the two pairings, including arguments outside \(P_0\), that forces vanishing.

An easily checked sufficient condition is that every nonzero scalar normal combination restricted to P has complex rank greater than \(2e_k\). A form vanishing on an entire subspace of codimension at most \(e_k\) has rank at most \(2e_k\), by its block matrix. The rank condition is stronger than the exact spanning requirement in the lemma.

## Several pure cubes at once

Choose j independent covectors \(\xi_i\) with common kernel P. Test the first endpoint with \(U_h=\sum_i v_i\xi_i^3\), with independently chosen \(v_i\in N_h\). If the first curvature derivative matches that of a normal cubic U at k, the compressed lemma applies because the tested Gauss derivative is zero in every direction of P. Consequently U is supported on \(V/P\). Choose \(z_i\) dual to the \(\xi_i\). Evaluate the common curvature derivative in direction \(z_i\) on the four slots \((y,z_i,y',z_i)\) for \(y,y'\in P\). The Gauss product rule gives precisely
$$
 \langle v_i,h(y,y')\rangle=\langle U(z_i,z_i,z_i),k(y,y')\rangle.
$$
All terms with a cubic slot in P vanish. Therefore the codimension in first cubics imposed by agreement with this fixed comparator is at least
$$
 j\,\dim\bigl((H|_P+K|_P)/K|_P\bigr).
$$
Indeed the j independent coefficients \(v_i\) can be tested separately and the displayed necessary conditions are linear; the rank on a subspace is a lower bound on the full rank. For j=1 this proves that any matching U must itself be a single normal pure cube.

## Separating restrictions without a rank bound on the new form

Put \(m=n-j\ge2\). If K restricts injectively to a general \((m-1)\)-plane, any constant \(b\notin K\) satisfies \(b|_P\notin K|_P\) for general m-planes P. Otherwise choose a general basis of V so that on every coordinate m-plane the putative restriction belongs to K, and on every coordinate \((m-1)\)-plane restriction of K is injective. These are finitely many general-plane conditions. The coefficients in K representing b must agree on m-planes sharing a coordinate \((m-1)\)-plane. All m-subsets of a basis are connected by such single-index exchanges. The common coefficients therefore represent b on every pair of basis vectors, hence on V. This proof avoids any independent assumption about the minimum rank of \(K+\mathbb R b\).

## A dimension-only sufficient condition once the Gauss defect is known

Suppose the general rank-r Gram fiber has dimension e. To apply the preceding results simultaneously to all its branches, the following are sufficient, writing \(j=e+1\), \(m=n-j\):
$$
 m\ge2,\qquad m>2e,\qquad
 \binom{m-2e+1}{2}-r+1>e,\qquad
 \binom m2-r+1>e,\qquad p-r+1>e,\quad p=\binom{n+1}{2}.
$$
Here the binomial numerator convention for the symmetric rank defect is \(\binom{m-2e+1}{2}=(m-2e)(m-2e+1)/2\). These inequalities also work with any \(j\) for which the geometric codimension estimate exceeds the actual dimension of the comparison family.

Indeed the lower-rank Gram locus has codimension \(p-r+1\) inside the rank-at-most-r locus, so its image misses a general value. After restricting to the smooth rank-r Gram stratum in characteristic zero and the smooth generic image, the critical values can likewise be removed (generic smoothness, or stratified rank plus dimension of each critical image). Thus all remaining comparators over a general image point have \(e_k=e\). At a fixed m-plane P the map taking the r normal forms to their m-dimensional restrictions is onto. The existence of a nonzero scalar combination of rank at most \(2e\) has codimension at least \(\binom{m-2e+1}{2}-(r-1)\): impose the symmetric determinantal condition at each projective normal covector and allow the latter to vary. Failure of injective restriction of K at a fixed \((m-1)\)-plane similarly has codimension \(\binom m2-r+1\). These estimates pass to full-rank Grams by quotienting normal orthogonal changes. Since each exceeds e, the image of each bad locus misses a general Gauss value. Good restriction at even one fixed plane is open in the plane variable, hence supplies the general-plane conditions for every remaining comparator. All these algebraic estimates can be taken over the complex numbers and then used for real Euclidean comparisons.

If a comparison normal span K differs from the first H, choose a general P detecting a member of \(H\setminus K\). The cubic codimension estimate is at least \(j=e+1\), which eliminates this e-dimensional family after allowing unrestricted comparison cubics. To conclude full congruence one must additionally address identical spans, for example by generic injectivity of Gauss on Grams supported in H. Under that condition the ordinary three-jet suffices and e>0 on the regular real locus gives the corresponding actual two-jet obstruction via polynomial Gauss-pair realization. These inequalities assume the true Gauss fiber dimension; they do not prove dominance or an expected fiber dimension in unverified sizes.

The compression does not recover the recent low-dimensional certificates just from e. In (5,9), e=4 and even for j=1 the guaranteed dimension of \(P_0\) is zero. In (6,13) and (7,16) the same lower bound is again zero. In (8,19), e=5 and j=1 guarantee only \(\dim P_0\ge2\), whose three scalar quadratic slots cannot span the eleven-dimensional normal space. These are limitations of the dimension guarantee, not proofs of the existence of bad cubics for those general endpoints. The explicit homogeneous cubic stress tests in the other notes avoid that bottleneck.

There is also a direct example showing why full normal span on V alone cannot replace spanning on the compressed subspace. In real normal dimension one and \(n\ge3\) let \(k=dx_1^2+dx_2^2\) at the marked point. Take \(C=D^3\operatorname{Re}(x_1+\mathrm i x_2)^3\). Every two-form \(C_x\) is supported on this two-plane and has trace zero there, hence \(k\wedge C_x=0\) for all x. For \(\xi=dx_3\) the two cubics \(\xi^3\) and \(\xi^3+C\) therefore have identical first curvature derivatives at the same full-normal-span k. The second cubic is not pure along \(\xi\). Both are marked normal jets of real polynomial hypersurfaces. This is a pointwise counterexample to a weakening of the lemma; the hypersurface second form is tangentially rank deficient, and no exact equal-metric neighborhood is claimed.
