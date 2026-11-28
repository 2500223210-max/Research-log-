# Small squarefree products throughout the near-resonant layer

This strengthens [the exact dual-surface computation](../48-homogeneous-dual-resonance.md). At the contact considered there, every integer quadruple in the *full effective stationary layer* with
\(\operatorname{sf}(m_0m_1)\le R^{11/86}\) may be summed absolutely with the desired saving, including those not exactly on the dual surface. Here \(\operatorname{sf}\) denotes the unique positive squarefree representative modulo squares.

Use the positive-shift notation of that note. Put
\[
 M=Z/T,\quad G=Z/H,\quad L=Z/U,\quad J_0=Z/B .
\]
The dual sizes are \(m_i\asymp M,\ m_0-m_1\asymp G,\ \ell_i\asymp L,\ \ell_0-\ell_1\asymp J_0\). All are large positive powers at the contact.

**Width of the shell.** Put \(p=r/U\) and normalize the other three physical coordinates \((h/H,t/T,j/B)\) relative to \(p\). In these projective coordinates the homogeneous Fourier phase is \(p\) times a function of the three angular coordinates and the four fixed frequencies. Angular stationary phase is nondegenerate on boundedly many compact charts by the Hessian calculation in the linked note. The stationary angular position is independent of \(p\). Its phase value is linear in the dual frequency of \(r\), with derivative \(-U\) before multiplication by \(p\). All radial derivatives of the stationary amplitudes are bounded after taking out \(Z^{-3/2}\). Repeated integration in \(p\), with an arbitrary-order angular expansion, therefore restricts that frequency to within \(O(R^\epsilon/U)\) of the exact dual surface with the other *three* Fourier coordinates fixed. Nonstationary charts or frequencies outside the enlarged angular domain have arbitrary decay. The true mixed phase's small smooth remainder continues to be an allowed amplitude where \(Z(HA/Q)^2\lesssim1\).

In the signed original coordinates the dual frequencies of \(j\) and \(r\) are \(\ell_1-\ell_0,\ell_1\). Changing just the dual frequency of \(r\) by \(O(R^\epsilon/U)\) thus moves \(\ell_0,\ell_1\) *together* while keeping their gap fixed. With gap \(b=\ell_0-\ell_1\), the function \(D_b(l)=l^{-2}-(l+b)^{-2}\) is strictly decreasing on \(l>0\) and has logarithmic derivative comparable to \(-1/L\) on the retained dyad. Consequently for each fixed \(m\)-pair and each gap \(b\asymp J_0\), the allowed \(\ell_1\)'s form an interval of length \(O(R^\epsilon/U)\) (or boundedly many such intervals if the charts are separated). Equivalently solve \(8N(m_1^{-1/2}-m_0^{-1/2})^2D_b(l)=1\) at its unique positive real \(l\). There are \(O_\epsilon(R^\epsilon J_0)\) candidate \(\ell\)-pairs per fixed \(m\)-pair. This argument is a localization bound; it does not assume that every candidate has an actual critical point in the support.

**Counting small squarefree products.** For integers \(m_i\asymp M,\ 0<m_0-m_1\ll G\), the number of ordered pairs with \(\operatorname{sf}(m_0m_1)\le S\) is
\[
 O_\epsilon(S(1+G)R^\epsilon)
\]
when all variables are polynomial in \(R\). Let \(g=m_0-m_1>0\), and write \(\operatorname{sf}(m_1)=da,\ \operatorname{sf}(m_0)=db\) with \((a,b)=1\), so \(ab=s=\operatorname{sf}(m_0m_1)\). Write \(m_1=da u^2,\ m_0=db v^2\). Necessarily \(d\mid g\), and
\[
 (bv)^2-s u^2=b g/d.
\]
Fix \(s,a,b,g,d\). For \(s>1\) the left side is the norm of the algebraic integer \(bv+u\sqrt s\) in the real quadratic field of discriminant associated to squarefree \(s\). Its ideal divides the rational ideal \((b g/d)\); there are \(O_\epsilon(R^\epsilon)\) possibilities by the divisor bound for ideals in a quadratic field, uniform in the field. For each ideal, two generators having the indicated norm differ by a unit. Under both real embeddings the allowable generators have absolute size at most \(R^{O(1)}\), and at least \(R^{-O(1)}\) because their norm is a nonzero integer. The positive logarithms of units above 1 have a uniform positive gap (e.g. at least \(\log((1+\sqrt5)/2)\) by their integral trace and norm). This gives \(O(\log R)\) possible units, including signs up to a fixed constant. For \(s=1\) use the ordinary difference-of-squares factorization. The divisor choices of \(a,b,d\) cost \(R^\epsilon\). Summing \(s\le S\) and nonzero \(g\ll G\) proves the claim.

At the contact \((\log_R H,\log_R T,\log_R B,\log_R U,\log_R Z)=(7,4,21,8,29)/43\). Thus \(G=R^{22/43},\,J_0=R^{8/43}\). Multiplying the two counts by \(Z^{-3/2}\) bounds the normalized contribution by
\[
 \ll_\epsilon S R^{-27/86+\epsilon}.
\]
For \(S\le R^{11/86}\) this is \(O_\epsilon(R^{-8/43+\epsilon})\), which meets the local requirement. In particular the near-surface frequencies in a common square class are harmless without enforcing exact resonance. The larger squarefree kernels remain unsolved, and the result in this note is local to the indicated parameter block.
