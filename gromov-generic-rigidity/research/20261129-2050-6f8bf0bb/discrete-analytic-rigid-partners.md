# An analytic pair with two infinitesimally rigid endpoints

The source has dimension four and the target is Euclidean five-space. Congruence acts on the target only. The assertion concerns all smooth bending germs on a common ordinary open patch.

Put
\[
S=e_5+(u+v)e_1+ve_2+(u^2e_3+v^2e_4)/2.
\]
Use the total space of the rank-two bundle of vectors orthogonal to \(S,S_u,S_v\) as source, and set \(f(u,v,w)=w\). Mark \((0,0,e_3+e_4)\). The vertical differential has rank two. Differentiating the defining constraints gives \(df\perp S\), \(\langle df,S_u\rangle=-w_3du\), \(\langle df,S_v\rangle=-w_4dv\). This proves immersion and identifies the vertical directions with the relative nullity. Its unit normal is \(g=S/|S|\). Up to overall sign its second form is \((w_3du^2+w_4dv^2)/|S|\). Shrink so both coefficients are positive. A three-dimensional affine ruling would require a three-dimensional totally isotropic subspace for this second form.

The splitting operator along a vertical section \(z\) is minus the horizontal projection of \(dz\), with the tangent identification by \(df\). The same constraint differentiation gives horizontal eigenvalues \(-z_3/w_3,-z_4/w_4\) in the quotient coordinates. They are distinct for a suitable vertical section near the marked point. A surface-like cylinder has zero splitting tensors and a surface-like cone times a Euclidean factor has scalar splitting tensors (the radial derivative rescales both quotient directions equally). This excludes both cases.

Take local analytic primitives of
\[
dR=S\wedge(S_u\,du-S_v\,dv),\qquad dT=R\,df
\]
with \(R\) skew. The first form is closed since \(S_{uv}=0\); the second is closed by the three differential constraints above. Thus \(T\) is an actual analytic infinitesimal bending. If it were Euclidean on an open set, the skew map \(R-A\) would vanish on a hyperplane there, hence vanish identically there. This contradicts \(dR\ne0\).

The spherical Gauss surface has real conjugate coordinates and mixed Christoffel coefficients \(\Gamma^1=-(\log |S|)_v,\Gamma^2=-(\log |S|)_u\). Its two pure normal second derivatives are independent at the mark (normal components \(e_3,e_4\)), hence nearby. The simultaneous equations for a real conjugate basis force the two coordinate axes, up to scaling and exchange. A complex conjugate basis would force the sum of two squares to vanish separately for each coordinate, which excludes a basis. The real first-species condition fails since
\[
\Gamma^1_u-2\Gamma^1\Gamma^2=-\langle S_u,S_v\rangle/|S|^2\ne0 .
\]
The vanishing of this expression is invariant under separate reparametrizations of the unique conjugate coordinates. The support function is zero. The Gauss classification thus excludes continuous class.

Dajczer and Jimenez, *A construction of Sbrana–Cartan hypersurfaces in the discrete class*, Theorem 1, now applies. For sufficiently small fixed positive \(t\), the analytic maps \(f+tT,f-tT\) are noncongruent, isometric and of discrete class. Applying the theorem with the opposite bending treats the two ends symmetrically. In the local ordinary sense specified by the authors, the common metric has two immersion germs modulo target congruence and every smooth infinitesimal bending at either end is Euclidean. Intersect the ordinary patches of the two ends before choosing the final mark. The explicit midpoint and the primitives above supply analyticity independently of the regularity assumed in the theorem. [Primary paper, Theorems 1–3](https://arxiv.org/pdf/2210.07813).

## What orbit counting measures

For the finite metric map from map jets of order K+1 to metric jets of order K, the highest pure normal coefficients are invisible. Count orbits in the projection of the fiber to the lower map-jet order of interest, and distinguish this set from the projections of actual solutions. Even a singleton orbit in a real finite fiber can have extra linearized directions, as witnessed by the ramification of the squaring map at zero. At a regular fiber the constant-rank theorem instead realizes every kernel vector by a path in that finite fiber. Several isolated lower-jet orbits are then compatible with Euclidean lower-jet tangents on each sheet. Paths at finite order need not extend.

In the maximal-target neutral Newton construction the two true ends come with low-jet control. Those low orders permit a moving Hessian in the finite metric fiber. No property of the corrected higher jets placing both ends in a bending-rigidity chart follows from the ordinary openness of the low endpoint projection alone. The hypersurface example proves compatibility of the two properties; it does not prescribe the maximal target or ordinary low jets there. Padding adds arbitrary perpendicular bendings.
