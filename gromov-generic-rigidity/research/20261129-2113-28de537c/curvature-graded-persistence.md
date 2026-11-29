# Top-slot persistence at one prescribed order

Audit of primal-gram-lifting.md at 4c904e5a771625464d83f3b917dded9befe4bf71: its primary constant-rank-slice, quadratic tangent, homogeneous integration and rigid-motion arguments pass. The first deficient order may be replaced throughout the reconstruction by a single prescribed high order.

Let T_j(x) be the image of the raw j-jet linearized metric map for the fixed center x, and C_j its intersection with the pure degree-j homogeneous slot. The projection T_j→T_(j−1) is onto at compatible realizations because every lower variation jet extends. Whenever the first realization at level s has maximal Jacobian rank at 0, the images T_s(x) form a smooth bundle for x near zero. Every smooth realization of the prescribed higher raw jets can be used here, including the Taylor polynomial itself.

**Prolongation.** For any m≥s and nonzero constant v,

    ∂_v^(m−s) C_m(0) ⊂ C_s(0).

Indeed write U∈C_m(0) as the first possibly nonzero homogeneous degree of the smooth metric variation δg=2 sym(dFᵀdW). The lower Taylor coefficients vanish. For x=tv the vector j_x^s δg, in the ordinary translated chart, belongs to T_s(tv). Its Taylor series in t starts in order m−s, with coefficient supported only in the top s-slot and equal, up to the usual nonzero factorial, to ∂_v^(m−s)U. This last identity follows by symmetry of the degree-m derivative tensor. Divide by t^(m−s) and pass to the limit: a smooth fixed-rank bundle has closed fibers varying continuously, so the coefficient lies in T_s(0). Since it is in the pure slot it belongs to C_s(0). No regularity of the Jacobian at orders between s and m is used. This argument works equally for the jets of any given smooth linear differential operator with a constant-rank s-jet image near the marked point.

The directional contraction from all degree-m homogeneous polynomials to all degree-s ones is surjective by repeated integration in the direction v. Therefore C_s proper implies C_m proper for every m≥s at every raw jet extending the specified regular low jet. Quantitatively codim C_m≥codim C_s under this hypothesis.

**Preset an order.** Fix M=nq by the raw input count, or M=n²−1 by replacing the two top Leibniz terms with free tangent inner products. Intersect the generic maximal-rank opens for the finitely many raw prefix maps. If C_M were full then contraction shows every C_s is full. Since T_0=C_0 and the truncations T_j→T_(j−1) are surjective, elementary induction would give T_M equal to the entire output, contradicting the fixed-order parameter count. Thus for fixed M the pure top slot is proper on a nonempty finite jet open. One can now compute only J_M and test the condition C_M proper at that numerical endpoint; the common-tangent generic-open qualification in the original argument is still necessary. Neither the proof nor this computation chooses an implicit defining polynomial or searches for a first index.

Alternatively at consecutive maximal-rank levels, discrete prolongation follows immediately by differentiating the polarization identity. If U∈C_(s+1) is realized by W, then j^s δg=0 and ∂_iδg=J_F(∂_iW)+J_(∂_iF)W. The first summand is in T_s. The second lies there by the maximal-rank quadratic tangent lemma with W in the kernel. The sum is pure of degree s, yielding ∂_i C_(s+1)⊂C_s. This version uses only ordinary jet matrices.
