# A smooth time test cancelling the zeta denominator in a homogeneous off-time sum

In the broad multi-trace construction the physical time is \(a+j\), with \(a\asymp A\), original squared spatial radius \(h\), and \(j\ne0\). Summing over \(a\) fixes the spatial congruence \(|v|^2\equiv h+j^2\bmod 2j\). The zero spatial Fourier mode in this arithmetic progression uses \(\rho_{2j}(h+j^2)/(2j)^2\), where \(\rho_q(n)\) is the number of triples with squared norm \(n\bmod q\). On odd denominators \(j\), the dependence of the odd local factors reduces to \(h\bmod j\). The homogeneous leading term in an off-time dyad has weight \(\sqrt{A j}\,\phi(c\sqrt{j/L})\), where \(L=A/T^2\) and \(c\) depends smoothly on \(a/A\). This note treats the choice of \(\phi\) in this leading model, including its finitely many shifted versions. Estimates for the inhomogeneous error or the full cuspidal sum do not follow solely from this choice.

With \(S_q(h)=q^{-3}\sum_{b(q)}^*G_q(b)^3e_q(-bh)\), elementary additive orthogonality gives \(\rho_j(h)/j^2=\sum_{q\mid j}S_q(h)\). Away from the prime two and the primes dividing \(h\), the Dirichlet series in \(j^{-s}\) of these coefficients is
\[
  \zeta(s)L(s+1,\chi_{-4h})/\zeta(2s+2).
\]
Here an imprimitive quadratic character can be used with the appropriate finite factors restored. At a good odd prime this follows from \(S_p(h)=\chi_{-4h}(p)/p\) and \(S_{p^k}(h)=0\) for \(k\ge2\). Thus the usual principal analytic difficulty in shifting left past \(s=-3/4\) on RH comes from zeros of the zeta denominator. The constant at order \(\sqrt A\) suggested by the value \(s=-1/2\) of the leading homogeneous nonzero-shift sum has a zero from \(1/\zeta(1)\), subject to checking the finite factors in any full application.

Here is an exact choice of radial time test. Fix \(g\in C_c^\infty((b,B))\) for \(0<b<B\), with \(\int g(x)\,dx/x=1\), and set
\[
             \Phi(x)=\sum_{n\ge1} n^{-1} g(nx)\quad(x>0).
\]
This is locally finite, supported in \(x\le B\), and its even extension with \(\Phi(0)=1\) is smooth and flat at zero after subtracting one. Indeed Poisson summation of \(x\sum_n (nx)^{-1}g(nx)\) leaves its integral plus remainders smaller than every power of \(x\), including after any fixed number of derivatives. Mellin transformation gives the exact identity
\[
       \widehat\Phi(u)=\zeta(1+u)\widehat g(u)
\]
on its original half-plane and then meromorphically. In the \(j\)-sum one uses \(u=2s+1\) because of the factor \(\sqrt j\) and the square-root argument. This supplies precisely \(\zeta(2s+2)\); the infinite dilation does not produce a nonsmooth logarithm at \(x=0\). The regularity here uses that the original \(g\) vanishes on a whole interval at zero.

The same construction removes a **fixed finite collection of integer translates** of the zeta denominator. For integers \(-m\le k\le m\), choose
\[
       \widehat\Phi_m(u)=\widehat g_m(u)
                            \prod_{k=-m}^m\zeta(1+u+2k).
\]
It can be realized for \(x>0\) by locally finite dilations of \(g_m\), the \(k\)-th dilation carrying weight \(n^{-1-2k}\). Choose \(\widehat g_m(-2k)=0\) for every \(k\ne0\) in this list, and normalize
\(\widehat g_m(0)\prod_{k\ne0}\zeta(1+2k)=1\).
The zeta values in this normalization are nonzero even for negative \(k\), since the arguments there are negative odd integers. For instance apply a polynomial in \(-x\,d/dx\) to any fixed interior bump with nonzero Mellin value at zero, using the roots \(-2k,\ k\ne0\), and normalize the result. The product then has only a simple pole at \(u=0\) with residue one. Integration on arbitrarily far left fixed lines, with rapid Mellin decay from the bump, proves \(\Phi_m(x)=1+O_{m,N}(x^N)\) with differentiated versions for every \(N\). It is still compactly supported. Extra finitely many Mellin zeros may be imposed away from zero in the same way. Smooth integration in \(a/A\) preserves the cancellation of the common zeta factor.

This elementary filter addresses one identifiable analytic difficulty in the broadened trace. The original arithmetic progression at two, the exact dependence on \(h/(Aj)\) and \(j/A\), and the growth of the scalar spectral transform in \(A/T^2\) still require their own estimates. In particular removal of the zeta denominator from the homogeneous symbol does not give the sharp sphere error.
