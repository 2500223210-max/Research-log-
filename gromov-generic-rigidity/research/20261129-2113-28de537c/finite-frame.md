# From intrinsic metric jets to the ambient three-jet up to a Euclidean motion

Session 20261129-2113-28de537c, base 3384830569e8d4c559e5d4ec3bb8283413b9d7e9. New marked finite-jet consequence of principal-relations.md (076441eb22c521681d48cddfa77c5e3ed0729c55) and scalar-relations.md (f3ebd092cc5bfb8caaa59f4b465a07e41322c90c). The point is to compare endpoints even when they only have equal *finite* metric jets. Their metrics need not coincide on any neighborhood. The last calculation also gives a shorter orthogonality argument for smooth germs. Author derivation, awaiting a fixed-version check.

**Statement.** Let n<q=n+r<p=n(n+1)/2, and fix a marked point and source coordinates. Put k=qn and t=3n. On a nonempty open dense set of first-endpoint jets, equality of the metric jets through k+t between f and any other immersion jet g implies equality of their ordinary map three-jets up to one Euclidean motion at the point. The comparison jet is arbitrary. A single fixed orthogonal matrix maps every first, second, and third derivative at the marked point; the translation matches values. Conventions on jets are raw derivatives. This is a local finite-order assertion. The source need only be smooth near the point; it places no global hypotheses on compactness.

**A metric-dependent scalar differential operator.** The principal-symbol construction gives a finite matrix C(y), polynomial in the metric k-jet y in fixed coordinates, whose kernel K equals H_f at a generic first endpoint. For every immersion a, generic or exceptional, every scalar component of its normal second fundamental form belongs to ker C(j^k m_a). Choose p−r independent rows C₀ of C at f. On shrinking a coordinate neighborhood of any representative f of this good jet, these rows stay independent, H_f has rank r, and ker C₀(j^k m_f)=H_f throughout. There is no need for all the other rows to have constant rank off the metric image.

For a positive metric m on this chart define the linear second-order scalar operator
\[
   \mathcal L_m u=C_0(j^k m)\big(\partial_i\partial_j u
                              -\Gamma^s_{ij}(m)\partial_s u\big)_{ij}.
\]
Every component of any immersion a satisfies this equation for its own m_a. Constants do too. If j^(k+t)m_g=j^(k+t)m_f, the coefficients of these two operators have equal derivatives through order t. This is because the Christoffel symbols only use the first metric jet and inversion of the invertible metric. Thus each component of g has residual j^t(ℒ_(m_f) g^a)=0 at the marked point, independent of how the endpoint jets are extended.

**The metric determines the affine subspace of scalar three-jets.** View ℒ_(m_f) in graph coordinates of f, using a fixed invertible ambient coordinate projection to write f=(x,F). Coefficients of C₀ transform as linear functionals on symmetric forms; its kernel on the f-neighborhood is exactly the actual normal-form span. One may transport this already-defined operator by the shared source change, without recomputing its formula in the new chart. Vanishing of its residual through t is preserved. In graph coordinates the Hessians H_a of F form a smooth independent basis for this span, and each collection (Γ^s_ij)_ij belongs to it, since f_ij is vertical and tangential projection resolves the Christoffel coefficients. Thus membership j^t(ℒ_(m_f)u)=0 is equivalent to the existence of b with j^t(Hess u−Σ b_a H_a)=0. Explicitly, solve for b using one nonsingular Hessian row minor; the remaining residual components identify with coordinates on the quotient using C₀, of full row rank and with that kernel. A smooth invertible change of quotient frame preserves jets of vanishing.

A generic graph F obeys the scalar-relations test. It says db(0)=0 for any such truncated solution. Differentiating the Hessian identity once therefore gives at the point u_ij=Σ b_a F^a_ij and u_ijl=Σ b_a F^a_ijl. A constant and a linear function of the graph coordinates then match the value and gradient. Consequently the projection of the kernel of j^t ℒ_(m_f) to scalar three-jets is *exactly*
\[
       \operatorname{span}\{j^3 1,j^3 f^1,\ldots,j^3 f^q\}.
\]
The reverse inclusion follows from the actual solutions f^a and 1. This equality is unchanged by the common inverse source change. The two open generic requirements can be imposed simultaneously: the polynomial-open metric test is dense on a fixed full-rank projection chart of raw jets, and the graph coefficients are arbitrary after inverting that projection. Therefore the rationally transported graph test is also open dense there. The projections of the first through second derivatives of the q coordinates onto their spans are independent by the full second osculating frame. In particular the mass of possible high-order coefficients of a truncated scalar solution does not affect this projected kernel.

Apply this equality to the components of g. At the point there is a constant matrix T taking every derivative of f of orders 1, 2 and 3 to the corresponding derivative of g. Its coefficients are determined by the first and second derivative columns of f, which span the ambient space. No extension of T as an isometry or even as a matrix field is assumed here.

**Orthogonality at a single point.** Write B=TᵗT−I. The equality of metrics gives ⟨Bf_i,f_j⟩=0. The elementary identity
\[
       \langle f_{ij},f_k\rangle
       =\tfrac12(\partial_i m_{jk}+\partial_j m_{ik}-\partial_k m_{ij})
\]
gives ⟨Bf_ij,f_k⟩=0 as well. Full second osculating span implies Bf_k=0 for each k. Differentiate the displayed identity once when comparing the two actual representative maps and use equality of metric derivatives through order two. Their third derivative columns already match via T at the point, hence
\[
     \langle B f_{ijl},f_k\rangle + \langle B f_{ij},f_{kl}\rangle=0 .
\]
The first term vanishes because Bf_k=0. Now B pairs trivially between all spanning first and second columns, giving B=0. This proves the finite-jet claim. The pointwise reasoning never differentiates the matrix T.

**A shorter conclusion for actual smooth partners.** If an earlier argument already supplies g=Af+b with A constant on a neighborhood, the first-kind Christoffel identity and full second span give (AᵗA−I)f_i=0 *throughout* that neighborhood. Differentiate this equality and use full span again to get AᵗA=I. No use of scalar rigidity on a quadratic function or on a second unknown is needed. Alternatively apply the marked three-jet result throughout any good open neighborhood. Select a square invertible subframe from first and second derivatives of f and define the smooth Q from the corresponding columns of g. Its pointwise orthogonality and the matching third derivatives force (∂_j Q)f_i=(∂_j Q)f_ik=0, hence Q is locally constant and g−Qf is locally constant. The same calculation on a dense good set permits the familiar gluing through singular points under the separately established generic osculating-span condition.
