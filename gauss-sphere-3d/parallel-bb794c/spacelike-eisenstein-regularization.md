# An explicit truncated Eisenstein period over all spacelike determinant planes

Use the two unscaled Bianchi cusps of the [positive Eisenstein packet computation](continuous-spectrum.md), the even-trace determinant lattice \(L\), and its signed primitive or imprimitive vectors of determinant \(-d<0\). Write \(E_{\mathfrak a}(z,s)\) for a cusp Eisenstein series normalized by its incoming constant coefficient one. In cusp \(\mathfrak b\), write its constant term \(\delta_{\mathfrak a\mathfrak b}y^s+\phi_{\mathfrak b\mathfrak a}(s)y^{2-s}\); normalization of all cusp widths and resulting covolume factors is fixed. Let \(\Pi_d\) sum the area integrals over all signed plane orbits as in the [two-sign functional equation](two-sign-packet-functional-equation.md). At height \(Y\gg 1+\sqrt d\), Arthur truncate by subtracting the full constant term in every standard cusp for \(y>Y\), and write the result as \(\Lambda^Y E_{\mathfrak a}\).

For cusp \(\mathfrak b\), let \(V_{\mathfrak b,d}\) be the total Euclidean length of the vertical plane intersections at height one, modulo the cusp stabilizer, counting signed normals with their usual stabilizer weights. This definition uses all planes vertical in that cusp; other planes have top height \(O(\sqrt d)\). In particular \(V_{\mathfrak b,d}=0\) unless \(d\) is a sum of two squares in the cusp coordinates. For integral Gaussian coordinates the general bound is \(V_{\mathfrak b,d}\ll_\epsilon d^{1/2+\epsilon}\): write a horizontal normal as \(k\xi\) with primitive integral \(\xi\). There are \(O(k)\) intercepts modulo cusp translations with length \(O(|\xi|)\) each. Sum over the \(O_\epsilon(d^\epsilon)\) normals of norm \(d\). Fixed index changes alter only constants.

There is a meromorphic identity
\[
 \Pi_d(\Lambda^YE_{\mathfrak a}(s))=
 \frac{4\pi}{s-1}\,Z^-_{\mathfrak a,d}(s)
 +\frac{V_{\mathfrak a,d}Y^{s-1}
       -\sum_{\mathfrak b}\phi_{\mathfrak b\mathfrak a}(s)
         V_{\mathfrak b,d}Y^{1-s}}{s-1},                            \tag{1}
\]
where the first boundary coefficient is simply \(V_{\mathfrak a,d}\) for the normalization above. For \(d=2^v u\), \(u\) odd, \(\chi=\chi_{-4}\),
\[
 Z^-_{\infty,d}(s)=\tfrac12 d^{s/2}
 \frac{\zeta(s-1)}{L(s,\chi)}
 (1-\chi(-u)2^{(1-s)(v+1)})\sum_{a\mid u}\chi(a)a^{1-s},
 \qquad Z^-_{1,d}(s)=2^{1-s}Z^-_{\infty,d}(s).
\]
These formulas are for the signed full lattice; the finite Weil zero row gives the corresponding full packet at \(d=4n\).

To prove (1), first suppose \(\Re s>2\). In the defining sum over translates of the height remove its \(y^s\) summands whenever the translated height exceeds \(Y\). The remaining nonnegative series at real \(s>2\) can be unfolded over the cusp stabilizer; for complex \(s\) in the same half-plane use absolute convergence. A signed normal with diagonal coefficient \(a\ne0\) gives a hemisphere of radius \(R=\sqrt d/|a|\). On that plane \(dA=R\,d\vartheta\,dy/y^2\). Thus its seed integral is \(2\pi R^s/(s-1)\), since \(R<Y\). Both signs of \(a\) contribute equally and the horizontal rotation quotient has order two. The count of off-diagonal residues modulo the horizontal translation lattice is precisely that used in the positive calculation with \(d\) replaced by \(-d\) in the norm congruences. Its absolute discriminant power remains \(d^{s/2}\). Odd local factors are unchanged since in the split case the unit part makes no difference and in the inert case the norm is onto the units. The two-adic unit condition changes \(u\) to \(-u\). This gives the first term with factor \(4\pi\), in comparison with the signed-diagonal-positive calculation for a timelike packet. For vertical planes in this unfolding the truncated seed integrates to \(V_{\mathfrak a,d}Y^{s-1}/(s-1)\).

To obtain the full Arthur truncation, additionally subtract the outgoing constants. For \(y>Y\) every remaining plane in cusp \(\mathfrak b\) is vertical. Their combined height measure is \(V_{\mathfrak b,d}\,dy/y^2\), and the absolute outgoing height integral at \(\Re s>2\) equals the last term with its displayed minus sign by \(\int_Y^\infty y^{-s}dy=Y^{1-s}/(s-1)\). The truncated Eisenstein function has rapidly decreasing nonconstant tails in each cusp; integrating these tails and the compact portion continues meromorphically in \(s\). This proves (1) on the unitary line away from its isolated poles or the removable limits. If one directly cuts the *whole* plane period off above height \(Y\), the difference from (1) is the integral of those nonconstant tails. For \(|\Im s|\ll t^{C_0}\), \(d\ll t^{C_0}\), choose \(Y\gg t^{C_0+3}\). Then the difference is \(O_B(t^{-B})\) on the unitary line with \(|\Im s|\ge1\). Indeed the cusp Fourier expansion has fixed-level arithmetic coefficients of polynomial frequency and spectral growth up to a factor \(e^{O(|\Im s|)}\), and \(|K_{i\rho}(x)|\le K_0(x)\ll e^{-x}/\sqrt{x}\) for real \(\rho\) and \(x\ge1\). Here \(x\gg |m|Y\) at any nonzero cusp Fourier index. The same uniform error holds for a polynomially high but sharp transition; a smooth height cutoff supported between \(Y\) and \(2Y\) can be obtained by mixing (1) in the cutoff height with bounded total variation.

For \(|\rho|\asymp K\gg1\), scattering unitarity bounds the finitely many \(\phi_{\mathfrak b\mathfrak a}(1+i\rho)\) by constants after fixed cusp scalings. The zeta functional equation and fixed-character one-line bounds give
\[
 |\Pi_d(\Lambda^Y E_{\mathfrak a}(1+i\rho))|
 \ll_\epsilon d^{1/2+\epsilon}K^{-1/2}\log^{O(1)}(2K),
 \qquad |E_{\mathfrak a}(o,1+i\rho)|\ll K^{1/2}\log^{O(1)}(2K). 
\]
The two boundary terms in (1) separately cost \(O(d^{1/2+\epsilon}/K)\). Thus an absolute spacelike continuous subtraction against the basepoint on a smooth dyad is at most its scalar spectral sup norm times \(O_\epsilon(d^{1/2+\epsilon}K^{1+\epsilon})\). This is the natural counterpart of the positive returned pretrace after accounting for the extra \(\rho^{-1}\) in the timelike coefficient. Formula (1) addresses the common cusps without asserting convergence of the untruncated Eisenstein surface period.
