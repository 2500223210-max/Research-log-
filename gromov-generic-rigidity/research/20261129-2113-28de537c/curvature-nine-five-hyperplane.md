# The surplus hyperplane count in source dimension nine and normal dimension five

Over the complex numbers write \(V=\mathbb C^9\), \(W=\mathbb C^{10}\) with its nondegenerate neutral bilinear form, and \(\beta=(h,g)\) for the paired normal form of two Gauss-equivalent endpoints in common tangent coordinates. The quadrilinear tensor \(T=\langle\beta,\beta\rangle\), evaluated in two pairs of slots, is fully symmetric. If T is not zero, the first-end tensors h are confined to an algebraic subset of codimension at least ten. This is the strict codimension needed for the previously established strong \(C^2\) globalization. The proof uses complex exceptional directions, which is legitimate for dimension bounds on real Euclidean endpoints. It never requires the rank-drop directions themselves to be real.

## Injective regular contractions

Fix regular \(x\) for which \(A=\beta_x\) is injective. Keep the conventions in globalalt-one-surplus-normal.md and curvature-review-hyperplane-flat.md, with \(I=A(V)=\nu^\perp\), \(M_yA=\beta_y\), \(B_y=M_y\nu\bmod\nu\), \(t=\operatorname{rank}B\), and \(L=\ker B\). When \(t\ge3\) the extensions can be made commuting and some contraction has rank at most two. When \(t\le1\) the sharpened small-rank argument gives the same upper bound. A first tensor h admitting even one projective e with \(\operatorname{rank}h_e\le2\) has codimension at least \((5-2)(9-2)-8=13\); evaluation at fixed nonzero e is an arbitrary \(5\times9\) matrix.

Suppose \(t=2\) and I is nondegenerate. For \(k\in L\), \(M_k\nu=a_k\nu\) and \(M_k\) preserves I. Jacobi with this k and two further arbitrary indices gives \(B_y\odot Q_{zk}=B_z\odot Q_{yk}\). Take y,z mapping to independent vectors, compare coefficients, and use \(Q_{wk}=0\) for \(w\in L\). It follows that \(Q_{ky}=c_kB_y\) modulo \(\nu\), with the scalar independent of y. Under \(W/\langle\nu\rangle=I\), evaluating the commutator on \(\nu\) now gives
$$
 (M_k-a_k)B_y=-\langle\nu,\nu\rangle c_k B_y .
$$
Thus the restriction of \(M_k\) to the two-dimensional space \(U=\operatorname{im}B\subset I\) is scalar for every \(k\in L\). For each \(Ae\in U\setminus\{0\}\), \(\beta(e,L)\) lies on its own line and the residual two domain directions contribute at most two additional image vectors. The whole projective line \(\mathbb P(A^{-1}U)\) has \(\operatorname{rank}\beta_e\le3\).

It remains to consider the case where every injective regular x has degenerate I and \(t=2\), since one x of the preceding types already suffices. Here \(Ae(x)\) spans \(I^\perp\subset I\); the direction \([e(x)]\) is defined algebraically on the regular open (compute it on matrix-minor charts). The rank of \(\beta_{e(x)}\) is at most three because \(y\mapsto M_y\nu\bmod\nu\) has rank two. If these directions formed a finite set, some fixed \([e]\) would occur on a dense subset of an open set. On that set \(\beta(e,x)\) is perpendicular to \(\beta(x,V)\). The polynomial identity \(T(e,x,x,z)=0\) then holds for all x,z. Polarization uses the symmetry of T to give \(T(e,V,V,V)=0\). At every such regular x the nonzero \(\nu\in\beta(e,V)\) is therefore perpendicular to every value of \(\beta\), so the entire span of values lies in \(I=\nu^\perp\). All \(M_y\) preserve I, and hence preserve \(\langle\nu\rangle\) by self-adjointness. This gives \(t=0\), a contradiction. Thus the first rank-at-most-three directional locus is positive-dimensional in this case too.

For any two distinct projective directions \(e_1,e_2\), choose them as the first two basis vectors. The two evaluations \(h_{e_i}\) are arbitrary \(5\times9\) matrices sharing precisely the single column \(u=h(e_1,e_2)\), up to column order. For \(u\ne0\), each remaining eight-column matrix must have rank at most two modulo u. This costs \((4-2)(8-2)=12\) parameters independently on each side. For \(u=0\) the total cost is \(5+2(5-3)(8-3)=25\). Allowing the ordered pair costs 16 parameters. Every h with a positive-dimensional directional locus contributes a fiber of dimension at least two (choose both points freely off the diagonal). Hence the first-end codimension is at least \(24-16+2=10\). This verifies the required bound for the injective alternatives.

## Noninjective contractions: retain their defining kernel equation

The following observation streamlines the incidence count in every one-dimensional surplus case. If the maximum contraction rank is below n and \(T\ne0\), there is a nonempty regular open on which the images are not isotropic. Otherwise \(T(x,y,x,z)=0\) on a dense open would imply \(T=0\) by polarization. The usual regular-contraction lemma puts \(\beta(K_x,V)\) in the radical of \(\beta_x V\), where \(K_x=\ker\beta_x\). If that radical has dimension \(r-s\), its first projection has annihilator of dimension at least s. Choose a source \(d\)-plane \(D\subset K_x\), \(d=\max(1,r-1-s)\), and a normal-covector s-plane \(\Lambda\) in this annihilator. In addition to \(h_\Lambda(D,V)=0\) one has
$$
 h(x,D)=0
$$
by the very definition of \(K_x\). These simultaneous incidences are closed after projecting away \(D,\Lambda\), by projectivity of their Grassmannians. Since only finitely many s occur, for the given h some s works on a dense subset and hence at any one predetermined nonzero source vector \(x_*\). One does not need \(x_*\) itself to be regular.

For fixed D and \(\Lambda\), the s corresponding matrices with D in their kernel cost \(s(dn-\binom d2)\) conditions. The other \(r-s\) scalar forms independently satisfy \(h_i(x_*,D)=0\), costing exactly d each because contraction of a symmetric form by a fixed nonzero vector followed by restriction to D is surjective onto \(D^*\), including when \(x_*\in D\). Subtracting the two Grassmannian dimensions leaves
$$
 s\left(dn-\binom d2\right)+(r-s)d-s(r-s)-d(n-d).
$$
For \(n=9,r=5\) this gives, in order \(s=1,2,3,4,5\), respectively \(14,20,15,25,37\). Each exceeds nine. The common-kernel part thus needs no further estimates on pencils of highly singular scalar forms.

Together the cases place the first-end Gauss ambiguity in a complex algebraic exceptional superset of codimension strictly greater than nine. Real restriction preserves the upper dimension bound on exceptional real jets. The pre-existing full-frame, immersion, and fixed-domain gluing steps remain the inputs for the resulting global theorem.
