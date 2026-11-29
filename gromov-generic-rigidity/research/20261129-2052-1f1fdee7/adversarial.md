# What the quartic construction realizes

Session 20261129-2052-1f1fdee7; source 09dc41a4235ca3ca547b0608a288a805266e4a31. Author derivation, unverified. Fix Euclidean spaces T,W of dimensions n,r, with n≥2, a surjection H:Sym²T→W, and S=Sᵗ≠0 on W such that A(u,v,w,z)=⟨SH(u,v),H(w,z)⟩ is totally symmetric. Scale S so I+S>0. These statements hold in any dimensions with such data; in the subcritical problem use q=n+r<n(n+1)/2. Work on a sufficiently small fixed connected ball about zero. All maps have fixed source parametrization and are compared modulo Euclidean target motions, reflections included.

## 1. The same span persists at *every* point

Write F(x)=H(x,x)/2, φ(x)=A(x,x,x,x)/48, Y=∇φ, L_x=dF_x=H(x,·), and U_x=L_xᵗS/2. Symmetry of A gives dY_x=L_xᵗSL_x/4 and D²Y_x(u,v)=U_x H(u,v). Given BᵗB=I+S, the maps f=(x+Y,F), g=(x−Y,BF) have the same induced metric: the difference of their horizontal metric terms is 4dY, and the difference of their vertical metric terms is −L_xᵗSL_x. They are immersions near zero since both differentials at zero are inclusion.

In the original source coordinates, the full Hessians factor as D²f_x=(U_x,I)H and D²g_x=(−U_x,B)H. The orthogonal normal projections of the two indicated column maps from W are isomorphisms near zero, since at zero they reduce to I and B. Thus the scalar second form row spaces are identically row(H) as subspaces of Sym²(T*) at *all* points of the ball. This compares the two immersions at the same point with exactly the same tangent coordinates, despite their different normal spaces. Also the normal Gram tensors at zero differ by the nonzero bilinear form HᵗSH on Sym²T, since H is onto. Therefore f and g are not congruent on any neighborhood of zero.

The normal covariant cubic ∇h at zero vanishes for both maps. In the chosen coordinates all f_ij(0),g_ij(0) are normal so all Christoffel symbols vanish there, and all third partials at zero are tangent (D³F=0). Projecting the derivative of the Gauss formula normally gives the claim. Nonlinear source reparametrization cannot create a nonzero value of this tensor from zero.

## 2. A first-derivative obstruction to prescribing arbitrary cubic data

Consider a much wider version of the same formula, f=(x+Z,F), g=(x−Z,BF), with arbitrary smooth horizontal vector field Z, arbitrary smooth F with dF(0)=0, and the same *fixed* normal matrix B. Equal pullbacks require the symmetric gradient equation
$$
2(\partial_i Z_j+\partial_j Z_i)=\langle S\partial_iF,\partial_jF\rangle=:E_{ij}.
$$
It imposes an explicit integrability condition. For any constant tangent u,v,
$$
\partial_{uu}E_{vv}+\partial_{vv}E_{uu}-2\partial_{uv}E_{uv}
=2(\langle SF_{uv},F_{uv}\rangle-\langle SF_{uu},F_{vv}\rangle).
$$
The left side vanishes for every symmetric gradient by commuting partial derivatives. At zero the right side vanishes by the input quartic condition. Its first derivative is a genuine restriction on C=D³F(0), even if Z is arbitrary. Given fixed H,S as above, choose u,w so that ⟨SH(u,u),w⟩≠0 (squares span Sym²T). Choose v linearly independent of u, a covector ℓ with ℓ(u)=0, ℓ(v)=1, and set C=w⊗ℓ³. On differentiating in direction v at zero, only the term involving F_uu and C(v,v,v) survives, giving −2⟨SH(u,u),w⟩≠0. Thus the permitted cubics lie in a proper linear subspace for *each fixed nonzero S*. This does not exclude the union over possible S, perturbations of the normal ansatz, or constructions for other higher-order data.

For the narrower choice Z=∇φ even more is required: E/4 must itself be a Hessian. Free high-order perturbations into ker S are possible within that specific ansatz. Replace F by F+K with arbitrary smooth K at least third order at zero and K(x)∈ker S; the same φ still gives exact isometry and preserves the noncongruence test at zero. The all-points same-span property also persists. Indeed U_x kills ker S, so U_x D²(F+K)=U_x H=D²Y. Both full Hessians factor through D²(F+K), now an x-dependent row space. It remains onto near zero and projection of the column maps to the normal spaces remains invertible. Hence the two second-form row spaces there agree exactly, while the normal covariant cubic at zero gains the freely prescribed ker S-valued third derivative of K.

## 3. Continuous families and their exact dimensional cost

Interpolating by (x+tY,B_t F) with constant B_t cannot keep this same metric for −1<t<1. The degree-four metric term is t²(dY_x)ᵗdY_x; the quadratic F contributes only degree two. Since H is onto and S≠0, A is nonzero, whence dY is not identically zero. Equality of the degree-four terms forces t²=1 in this particular interpolation.

There is an exact nontrivial interpolation after adding d=dim span{Y(x):x∈T}≤n ambient coordinates. Use that span with its original inner product. For −1≤t≤1 let B_t be the positive square root of I+(1−t)S/2 and define
$$
 f_t=(x+tY,\ B_tF,\ \sqrt{1-t^2}\,Y).
$$
The square root B_t exists by convexity of the positive definite cone. The other scalar square root can be written sin θ with t=cos θ for a smooth parametrization on [0,π]. The metric equals I+L_xᵗL_x+2dY_x+(dY_x)ᵗdY_x for every t. Orthogonality of the three ambient factors and the formula for dY give this identity. At zero the normal Gram tensor equals Hᵗ[I+(1−t)S/2]H, which separates all t. At t=±1 the maps are the original pair in a constant subspace, up to a fixed normal frame at one endpoint. This gives different fixed-metric orbits, but the ambient dimension is q+d and the first normal spaces at zero still have rank only r. No same-ambient general continuous deformation follows.

In the special rank-one case a genuine continuous family in the original q-space is easy. Suppose some normal component of H is a nonzero multiple of a square ℓ². Choose unit normal and tangent bases in which it is c dx₁². For any λ near c use the plane curve γ_λ(s)=(sin(λs)/λ,(1−cos(λs))/λ), with its limit (s,0) at zero parameter, in the pair of coordinates consisting of the first tangent coordinate and that normal direction. Use the remaining tangent coordinate maps x₂,…,x_n and the r−1 unchanged quadratic normal components of F in orthogonal ambient factors. The metric is Σdx_i² plus the metric of those remaining normal components, independent of λ. The first derivative at zero is the common inclusion and the normal curvature in the chosen plane direction is λ dx₁²; comparison at two distinct values of |λ| gives different normal Gram tensors. At λ=c this realizes H. Existence of a square in the row space is a special low-jet condition and cannot be required of general subcritical H. This family concerns a shared metric of its own; no claim that it interpolates the two polynomial endpoint maps of §1 is needed.
