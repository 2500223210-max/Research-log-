# One-cutoff seams can really have a rank-two normal form

For a fixed smooth real cutoff consider an exact pair f_±=F±φU, agreeing on one side of a smooth wall. The reviewed one-coordinate localization (2050/compactly-supported-remote-pairs-at-prescribed-two-jets.md at 1ed3cee) works for every choice of φ. In that case the coefficient of dφ in the strain forces <U,dF>=0; the coefficient of φ gives sym<dU,dF>=0. Differentiating the first identity and using symmetry gives <U,D²F>=0. Wherever U is nonzero the middle map therefore loses rank in its full ordinary first/second derivative frame. This failure closes up to the exterior boundary of the displacement support; there the flat displacement leaves the endpoint two-jets unchanged. Thus moving two maps together or allowing U to vanish on the wall does not remove this obstruction in the arbitrary-amplitude construction.

For a single specified amplitude the same conclusion is false even on an honest smooth wall. Take coordinates (t,y,z) on R^n, n>=2, and the smooth graph F=(t,y,z,ty) into R^(n+1), where z lists any other coordinates. Choose w(t)=exp(−1/t) for t>0 near 0, and zero for t<=0. Write b=w'/2 and set
$$
       W=(-yb,\ w-tb,\ 0,\ b).
$$
The zero represents all z-components. The covector v_i=<W,F_i> has only one nonzero component v_y=w. Since the sole nonzero graph Hessian components are F^last_ty=F^last_yt=1, the strain is
$$
      \partial_i v_j+\partial_j v_i-2 b\,\partial_{ij}(ty)=0 .
$$
Consequently F+W and F−W have exactly the same full metric and agree throughout t<=0. The entire ordinary two-frame of F is full on both sides and on the wall. Both endpoints remain immersed with full two-frame on a sufficiently small box about any fixed wall point, since all derivatives of W vanish at that wall. They are not related by a single Euclidean motion there: such a motion would fix the affinely spanning graph on the negative open half, hence would be the identity.

For t>0 the displacement has the smooth nonvanishing normalization W=bU with U=(-y,2t²−t,0,1), extended across t=0 by this polynomial formula. At the wall U is normal and <U,D²F>=dt⊗dy+dy⊗dt has rank two, with zero restriction to wall tangent pairs. This saturates the rank-at-most-two necessity of globalalt-review-one-coordinate-cutoff.md; it does not imply ordinary frame drop or rank-one height for one cutoff. This pair is a one-sided slab example; it does not have compact support in all transverse directions. Its Hessian span is special. It does not show that a noncongruent exact pair can approximate an arbitrary general first map in strong C².

The same strain construction on a general quadratic graph works wherever a fixed scalar linear combination of its vertical Hessians equals dt⊗η+η⊗dt for a constant η. Prescribe v=w(t)η and choose the constant normal multiplier vector times w'(t) with the corresponding normalization. The actual horizontal field is reconstructed as v−(dF_vertical)^t b. This supplies exact one-sided bendings at a characteristic wall for any such quadratic data, with no claims about compact support or open generic sets.
