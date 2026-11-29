# Direction planes in the ordinary real paired-jet count

Reference: 2113 ordinary-jets-one-real-count.md, blob 48a0491ee33ecd64c299919a600895ad353242eb. This note concerns complete metrics on the fixed domain, n<q<p=n(n+1)/2, r=q−n, m=p−r. It improves that particular ordinary-jet rank count for lower targets. Write d_v(j)=binom(v+j−1,v−1), B_s=binom(n+s,n). All constructions work over the reals.

## Simultaneous plane separation

Write V for source covectors. For 1≤k≤n−1 assume d=kn−binom(k,2)≤m−1. There are finitely many fixed k-planes L_i in V such that a nonempty Grassmannian open of r-planes H in Sym²V has both properties
1. H intersects L_i⊙V trivially for every i.
2. For every b outside H, some H+Rb intersects L_i⊙V trivially.

To prove this take m independent evaluation functionals at real points u_i of the source vector space, evaluation of a quadratic at u_i. Their common kernel gives the witness H. Choose L_i in the annihilator of u_i. The ideal component L_i⊙V has dimension d: its quotient is Sym²(V/L_i). Its evaluation at u_i vanishes. For fixed u_i,L_i the remaining m−1 general evaluations separate this d-dimensional polynomial space: choose points successively since a nonzero real polynomial is nonzero somewhere. Simultaneous choices for all i follow by nonempty open intersection in the irreducible real incidence of independent pairs (u_i,L_i), u_i nonzero, L_i in its annihilator. This incidence has rational dense charts (a vector bundle or Grassmann bundle on each base chart), and the other evaluations may first be freely chosen and then furnished with planes. Independence of the m evaluations is another nonempty open since the squares span the quadratic dual. In Sym²V/H the images of L_i⊙V therefore have dimension d and lie in the respective i-th coordinate hyperplanes. Their intersection is zero. Hold all L_i fixed and vary H: injectivity on each plane and zero joint intersection persist by a rank minor in a quotient coordinate chart (use the linear map (b̄,z_i)↦(b̄−[z_i])_i). This proves both assertions, with complex exceptional sets if desired.

## A smaller top quotient

For a separated H,b choose such an L=Rξ⊕W, with dim W=a=k−1; choose a hyperplane V' containing W and avoiding ξ. Then W⊙V' belongs to L⊙V, and intersects ξ⊙V trivially: in V=Rξ⊕V', it lies in Sym²V'. Consequently
\[
 (W⊙V')\cap(H+Rb+ξ⊙V)=0.
\]
Indeed any intersection would give an element of (H+Rb)∩(L⊙V) before using the ξ direct summand. There is a constant projection π to q+1 components, an isomorphism on H+Rb+ξ⊙V, killing W⊙V'. A different bad pair may use a different π.

Let X store ordinary map derivatives through s, omitting values, and D_s be the homogeneous degree-s symmetric gradients. The paired equality measurement is the full metric through s, quotiented by D_s only in its highest layer. Projecting further gives the π-measurement with top quotient πD_s. All maps are computed using the same source chart for both ends; chart changes preserve D_s on differences supported only in the top layer.

At the bad pair the projected Jacobian surjects onto this latter target. In horizontal coordinates its image contains projected jets of sym dw+Σ c_α Hess f^α+c_0 Hess u by the product rule and ordinary map variations. To implement that rule use degree-s representatives for variations: chopping a product used inside a symmetric gradient changes only its top output by a member of D_s. Products in degree >s+1 do nothing. For a left annihilator of highest order j<s, pure j+1 inputs w and degree-j multipliers force its polynomial symbol to kill both z⊙V and the zero-order columns, after π. At j=s the first identity is already part of the definition of annihilating πD_s, and testing degree-s multipliers gives the second. The corresponding joined columns have full row rank near z=ξ, so the polynomial annihilator is zero. This proof uses ordinary s-jet variables throughout.

The projected symmetric gradient on degree-(s+1) covector polynomials has a kernel containing W⊗Sym^{s+1}V': differentiating such a polynomial gives a symmetric tensor in W⊙V'. Hence dim πD_s≤n d_n(s+1)−a d_{n−1}(s+1). The fixed full equality map's joint differential has at least the rank of its pair-specific projection. At each bad zero an actual minor therefore bounds the real zero-set dimension, independently of any partner-fiber count. Subtract dim X=q(B_s−1) to bound the real bad first projection codimension below by
\[
 q+B_s-n d_n(s+1)+a d_{n-1}(s+1).
\]
Taking the real semialgebraic closure preserves the bound. No division by the rotation group is included. The standard low-order density, full-frame gluing and smooth-partner closure may be taken from the referenced proof; the narrowed source order below still exceeds three. The claim is for the smooth first-end space in strong C^s topology (ordinary C^s on compact source).

## Exact integer threshold for the displayed contribution

Write t=n²−1−s. The correction after q is
\[
 {B_s\over(s+1)(s+n)}
 [a n(n−1)-t(n²+n−1−t)].
\]
For a≥1 the last bracket at t=a−1 equals (n−a)(n−a+1)>0 and at t=a equals −a(2n−1−a)<0. In the near-critical range 0≤t≤n−1 it decreases strictly. Hence this kernel offsets the entire near-critical deficit through order s=n²−k+1 for k≥2. At the next lower order s=n²−1−a the negative term already exceeds q in magnitude: here s≥n²−n (a≤n−1), and k≥2 is feasible only at n≥4. For n=4 the binomial factor B_s/((s+1)(s+n))≥binom(16,4)/(13·16)>1 and it increases with s for n≥3 (equivalently it equals binom(n+s−1,n−2)/(n(n−1))). For n≥4 and s≥n²−n this factor exceeds n: use n+s−1≥n²−1 and binom(n²−1,n−2)≥binom(n²−1,2)>n²(n−1). With a≥1, a(2n−1−a)≥2n−2, so the loss exceeds q<p. This establishes the integer cutoff of the stated lower-bound formula in this near-critical range. The true projected kernel can be larger and other methods can give better orders.

The largest admissible k is n−d₀, where d₀ is the smallest integer with d₀(d₀+1)/2≥r+1. Thus k≥3 exactly when m≥3n−2; throughout that range s=n²−2 is sufficient. If k≥4 the displayed bound improves further. For k=1 retain s=n²−1. This is optimal for the dimension requirement on this particular joint direct-sum test, not an optimality assertion about directional configurations, the ordinary jet measurement, or rigidity itself.
