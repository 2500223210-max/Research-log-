# Recovering the full affine coordinate space by one finite scalar kernel

Author derivation, pending independent review. Base 3384830. Let n<q=n+r<p at a marked point of a fixed parametrized source; all maps and germs are smooth. Let k denote any uniform ordinary *metric* order of the first-symbol recovery in principal-relations.md. Let D≥3 be a uniform order for the scalar full-kernel witness of 2046/nested.md; D=n+2 works from that file, or D=max(3,n−1) by globalalt-scalar.md. Set K=k+D−2. This bridge concerns the finite scalar operation itself and its precise dependence on the earlier scalar witness. It uses no comparison of endpoint normal spaces and no second variations.

Let Y_K be the algebraic closure of the image of the ordinary metric K-jet map, in fixed coordinates. For a realizable metric jet y use either the Zariski conormal at y or the following finite set of rows in it. For each chosen universal identity P_I of order s≤k include the differential at y of each formal total source derivative D^γ P_I, |γ|≤D−2. The coefficients of these rows depend only on y and the fixed polynomial identities. Define a vector subspace of scalar (K+1)-jets by
[
 \mathcal R(y)=\{u:\ \Lambda(j^K(du\odot dv))=0
       \quad\text{for every listed row }\Lambda
       \text{ and every scalar }(K+1)\text{-jet }v\}.
]
Here the constant and the scalar-jet coefficients of u are variables, v ranges over a monomial basis, and ⊙ is the unnormalized symmetric tensor product. This is one ordinary finite matrix kernel; take its projection to scalar D-jets. On a dense open of first-endpoint jets the result is exactly
[
       \operatorname{pr}_D\mathcal R(j^K m_f)
          =\operatorname{span}\{j^D1,j^D f^1,\ldots,j^D f^q\}.
]
The formula is unchanged if all conormal rows of Y_K are used, since proving the upper inclusion takes only the listed subset. At a generic smooth image point and a full-rank realization the conormal is also the left kernel of the endpoint metric Jacobian. Merely computing that Jacobian at a singular realization could produce extra rows that are not universal identities.

**One endpoint gives the lower inclusion for every realization.** For each component f^a independently vary f in that ambient coordinate by an arbitrary scalar v. Its first metric variation is df^a⊙dv; every universal conormal row kills that variation. The same holds for any other realization of y, irrespective of genericity, even if there is no common metric neighborhood. Constants are automatic. The first and second osculating derivative columns span the ambient space generically, so the q+1 listed scalar jets are independent.

**Conversion of the single kernel into a prolonged scalar equation.** For an arbitrary metric representative m=m_f near zero let ∇ denote its Levi-Civita derivative. For scalar u,v,
[
  du\odot dv=\operatorname{sym}\nabla(v\,du)−2v\operatorname{Hess}_m u .
]
The first term is an actual tangent first variation of the metric of f, using ambient variation df((v du)^sharp). Thus the root equations for u imply Λ(j^K(v Hess_m u))=0 for every scalar multiplier v. All statements are identities for smooth representatives and so independent of higher extensions whenever only the stated jets enter.

To see the precise jet order, put B=Hess_m u and at each variable center z let v_z(x)=(ξ·(x−z))^s/s!. Write L_I for the principal row of P_I, with the component projection understood. Then identically as a function of z
[
  dP_I|_{j^s m(z)}(j^s(v_z B)(z))=L_I(j^s m(z),ξ)B(z).
]
For any source derivative of order ≤D−2 of the left side at z=0, differentiate the center on the metric jet and the jet evaluation with the multiplier held fixed, and also differentiate the polynomial coefficient family v_z. In the held-fixed differentiation, linearization commutes with total source differentiation: D^η[dP_I|_m(j^s N)] is d(D^ηP_I)|_m(j^(s+|η|)N) for a fixed field N. Taylor's product rule therefore makes every summand a listed row applied to a scalar multiple of B, hence zero at the center. Taking coefficients in ξ proves
[
 j^{D−2}\big(C(j^k m)\operatorname{Hess}_m u\big)=0
]
for the universal finite coefficient matrix C of principal-relations.md. The test at z is used only to derive these formal coefficients; the assumption on u was the single marked kernel, not membership at every nearby point.

At the first endpoint, on an open representative neighborhood choose full independent rows C₀ with ker C₀=H_f, as established by the symbol test. In graph coordinates f=(x,F) the Christoffel coefficient forms are themselves in the span of the independent ordinary Hessians of F. Vanishing of the just displayed residual through D−2 is exactly Hess u∈span{Hess F^a} through that order: solve for the coefficients by a fixed invertible Hessian minor; the other quotient components differ from C₀ only by an invertible smooth frame. The generic finite scalar witness then puts the whole j^D u into the indicated span. A shared fixed coordinate change transports the equality of scalar-jet spaces. The metric-symbol generic open and scalar-witness open may be intersected; neither numerical witness has to be a regular point of the metric image.

**How much this removes.** An arbitrary partner contributes its component jets directly to the single metric-defined radical. Once the projection equality is proved, its D-jet is an affine image of the first map D-jet. The common metric through order two and the osculating full second frame make that affine linear part orthogonal by the first-kind Christoffel identity and its first derivative, since D≥3. On a good neighborhood the third frame then forces the matrix constant. There is no need to construct h_g=A h_f first, take second variations, or solve a nonlinear partner equation. In practice the entries of the universal identity differentials remain an implicit algebraic input unless a concrete basis of conormals is available.

**A real obstruction to a witness-free argument.** Suppose a scalar u satisfies Hess_m u∈H_f throughout a full-rank neighborhood. There is a unique smooth ambient field a with ⟨a,f_i⟩=u_i and ⟨a,f_ij⟩=u_ij: match the tangent component by the first derivatives, then solve on normals using the independent h_f rows and the covariant Hessian. Consequently ⟨∂_j a,f_i⟩=0 and first variation δf=v a realizes exactly du⊙dv for *every* v. All the universal bilinear-conormal tests at every finite order necessarily accept this u. Thus their full smooth radical on a good symbol locus consists precisely of the scalar Hessian solutions. This establishes both the sufficient route above and the first genuine obstruction to discarding a scalar rigidity argument altogether.

For example take n≥5 with maximal r=p−n−1, a general constant H of that dimension, and the quadratic graph with independent Hessian basis H. The cubic prolongation is nonzero because dim Sym³V* > n(p−r)=n(n+1) when n≥5. Hence some nonzero homogeneous cubic U has every component of its Hessian in H. It solves the graph scalar equation identically (the connection corrections already lie in H) and cannot be affine in the quadratic graph. All its coordinate pairings pass the entire first-variation radical test, even though H may have generic low-order transversality and the graph has full osculating span. The base graph here need not satisfy the *high-order* metric regular-value hypotheses. This is an obstruction to a low-jet or purely pointwise-radius argument, not to the generic finite kernel theorem.
