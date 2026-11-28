# Closed analytic nonflat examples with failure of wall-stress propagation

For every n≥9 (and, by the additional construction below, n≥5) there is a closed connected real analytic nonflat metric g on T^n, an isometric reflection τ with fixed hypersurfaces, and analytic isometric embeddings F and G=F∘τ into R^{N}, N=n(n+1)/2, which share a stress at every fixed point but have trivial joint kernel on an open dense set. These examples have a subcritical realization, so no claim about generic metric jets is made.

## Initial torus

Use orthonormal axes a_i,b_i of R^{2n}, f(x)=T Σ_i(cos x_i a_i+sin x_i b_i), where the invertible shear T maps a₁ to a₁+ε a₂ and fixes all other basis vectors, ε≠0. The reflection τ fixes x₁,...,x_{n−1} and negates x_n; the shear commutes with the resulting ambient reflection. At x₁=x₂=0 the first two coordinate derivatives are b₁,b₂, the mixed Hessian is zero and the pure normal accelerations are −(a₁+ε a₂) and −a₂. Thus the sectional curvature in that plane is ε by Gauss (ε can be taken small and positive). At p=(0,...,0,π/4) and p'=τp the tangent planes meet in n−1 directions. At both points the shape row space is exactly the n-dimensional space of diagonal forms: mixed second derivatives vanish and the n pure accelerations are independent modulo the tangent frame. These facts persist under the initial nonsingular shear by linear independence.

## A direct construction for n≥9

For a unit vector a in the current ambient E and height s=a·y, use
H_a(y)=y−s a+c₁(s)a+c₂(s)e_new,
where c'=(cos θ,sin θ) is analytic and unit speed. With sufficiently small θ the first component c₁ is strictly increasing on the compact height interval used, so composition with the embedding is still embedded. This is an isometric immersion on all of Euclidean E.

Pick a whose evaluation on the intersection of the two tangent images is nonzero and whose heights at p,p' differ. These are two proper linear exclusions. Choose θ=0 at p's height and a sufficiently small nonzero angle at p's reflected height. The first tangent plane is unchanged as a subspace of E. A vector of the second tangent plane stays in E after the bend precisely if it annihilates a, in which case it stays unchanged. Hence the intersection shrinks by one dimension. After n−1 bends the planes are independent in dimension 3n−1.

Thereafter each bend may prescribe independently its pullback covectors at p and p', up to a common normalization, because the two tangent images are independent. Choose an angle vanishing at both heights with nonzero derivative at each (small multiple of a product of linear factors if distinct, one factor if they coincide). Tangents at the test points remain fixed. The old normal second forms are included under isometric DH_a and the orthogonal new second form is a nonzero multiple of the prescribed covector square, by the chain rule. The τ pullback is absorbed into the choice of the second covector. Each bend hence adds two freely chosen quadratic squares to the combined shape row space. Since rank-one squares span all Sym² and N−3n+1 dimensions remain, the initial n-dimensional diagonal subspace can be filled whenever 2(N−3n+1)≥N−n, true for n≥9. Thus joint stress vanishes at p. Every stage preserves g, so g remains nonflat as checked above.

At any reflection-fixed point the even-stress space Sym²TC⊕Rν² has dimension q+1 and its two second-form contractions agree, forcing joint stress. The Gram determinant of the combined second form on Sym² is analytic and nonzero at p. Therefore it is nonzero on a dense open set. No neighborhood of any wall point is covered by the joint-stress locus.

## Optional extension to every n≥5

A five-dimensional starting certificate uses all five bends available after the ten-dimensional initial torus. Identify the two source tangent spaces by dτ. If T_1=dF(p) and T_2=d(F∘τ)(p), initially the common ambient tangent vectors are T₁z=T₂z for z in span(e₁,...,e₄). At each separating bend take the angle zero at p and nonzero at p' as above. By the same intersection calculation, after j such bends the common tangent vectors are T₁z=T₂z for z in ker L_j where L_j is the span of e₅* and the first j prescribed pullbacks v₁,...,v_j at p. The attainable two pullbacks (v,w) of the ambient axis are exactly those with w−v∈L_j up to common scaling, since this is precisely consistency on the common tangent image.

The following row data specify v and the coefficients of w−v in [e₅*,v₁,...,v_{j−1}]. For the fifth row L₄ is already all of V*. Use nonzero angle derivatives at both heights in every bend so both squared covectors contribute. Such analytic interpolation of angle values and first derivatives is polynomial Hermite interpolation at the two heights.

| step | v | coefficients |
|---|---|---|
|1| (−1,−1,−1,0,−1) | (1) |
|2| (1,0,0,1,−1) | (1,−1) |
|3| (1,1,−1,0,1) | (0,1,1) |
|4| (0,1,0,1,0) | (−1,−1,0,0) |
|5| (0,0,0,1,−1) | (1,−1,−1,−1,−1) |

The vectors e₅*,v₁,...,v₄ are independent. List the ten entries z_i z_j, i<j, lexicographically for z=v₁,w₁,...,v₅,w₅. The resulting 10-by-10 determinant equals −88. These give ten independent directions modulo the five diagonal quadrics. Axis heights should be distinct in the first four steps; these are open dense conditions on the corresponding axes and can be arranged by arbitrary small perturbations of the row data. More explicitly, at each step the attainable pullback pairs are the image of a surjective linear map from ambient covectors. The complement of the hyperplane annihilating F(p)−F(p') projects densely to that image. Independence of the prescribed row data, the full determinant and the intermediate pivot minors persist under small perturbations. These perturbations may be chosen successively: use the coefficients defining w−v in the previously constructed basis, perturb v and those coefficients, and then choose a lift with distinct heights. Common normalization of each pair only rescales its two rows and does not change any span L_j.

For induction, take the product of an example in dimension n with a further circle, leaving τ trivial on the new circle. At the new pair of test points the shape row space sum contains all Sym² of the original n variables and the square dy², while the two tangent images meet only on the new circle direction. At a separating bend the attainable covectors can be chosen as dy+dx₁ and dy+dx₂, because they agree on the one-dimensional intersection. Their squared forms contribute two independent mixed directions modulo the old span; an arbitrary small perturbation preserving this rank gives distinct heights if needed. Choose different tangent angles at the two heights, nonzero angle derivatives, so that the two tangent images become disjoint. Each subsequent bend contributes two freely selectable mixed directions. There are N_{n+1}−N_n−2=n−1 bends available, with 2(n−1)≥n. Thus all n mixed directions can be added; further bends may simply be linear inclusions. This preserves nonflatness of the inherited product metric, embeddedness, and disjoint final tangent planes, completing induction.
