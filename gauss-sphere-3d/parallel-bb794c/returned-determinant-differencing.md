# Weyl differencing the determinant in the returned Kloosterman sum

Use \(Z=\sqrt{ND}\), \(P=\sqrt Z\), \(A=t\sqrt{N/D}\), \(V=QK/A\) and the separated high-return assumptions of the [cross-completion](returned-cross-completion.md). For the finite denominator dyad \(q\asymp Q\), assume first \(QZ\gg N^2\). We prove the additional estimate
\[
          t^{O(\eta)+\epsilon}\, K Z^{2/3}Q^{2/3}/\sqrt N.             \tag{1}
\]
If the right side exceeds the fixed-modulus Weil bound, that previous bound suffices. All rational weights are the original smooth density-denominator weights, and the dyad of \(m=4n\) is smooth on scale \(N\) before the new differencing. The outer Mellin endpoint \(u\) and smoothed trace variable \(s_0\) remain fixed during this argument.

## Correlations of the complete arithmetic coefficients

For odd \(q\), after the three real stationary steps of the preceding calculation the normalized arithmetic coefficient as a function of integer \(m\) is
\[
 T_q(m)=q^{-1/2}\sum_{x\bmod q}^* e_q(mx+ l\bar x),
 \qquad l\equiv\pm k^2\overline4\pmod q ,
\]
up to reflection of \(m\) and a constant of modulus one. For \(4\mid q\) the summand also has factor \(\chi_{-4}(x)\) and \(l=\pm(k/2)^2\), with \(k\) even. For every integer \(h\ne0\) and additive Fourier frequency \(b\), the *unnormalized* complete discrete transform of \(T_q(m+h)\overline{T_q(m)}\) satisfies
\[
  \left|\sum_{m\bmod q}T_q(m+h)\overline{T_q(m)}e_q(bm)\right|
       \ll_\epsilon q^{1/2+\epsilon} q_{\rm pow}^{1/2}(q,h)^{1/2},   \tag{2}
\]
where \(q_{\rm pow}=\prod_{p^e\parallel q,\ e\ge2}p^e\). Indeed summing in \(m\) fixes the second unit to be \(x+b\). The remaining phase on \(x,x+b\) both invertible is, up to a harmless constant and sign,
\[
                 hx+l(1/x-1/(x+b)).
\]
CRT separates this sum. At \(p\parallel q\) with \(p\nmid bl\) the rational phase has distinct simple poles at \(0,-b\); the finite-field rational additive Weil bound is \(O(\sqrt p)\). These poles exclude the Artin–Schreier degeneracy for every odd prime, including small primes by a fixed enlargement. If \(p\mid bl\), only the linear phase survives on at most two deleted residues. Its sum is \(O(1)\) when \(p\nmid h\), and is at most \(p\) otherwise. At prime powers of order at least two use the trivial estimate \(p^e\), including the entire two-adic factor and its possible bounded character. The fixed constants from prime-field factors are absorbed by \(q^\epsilon\). This proves (2) without any averaged hypothesis on \(k\) or \(b\). For the diagonal the ordinary individual Weil bound also gives
\[
    \sum_{m\asymp N}|T_q(m)|^2\ll_\epsilon t^\epsilon N.
\]
Indeed \((m,l,q)\) is bounded by \(\sum_{d\mid(q,l),d\mid m}d\); each contributing \(d\le C N\) is counted \(O(1+N/d)=O_C(N/d)\) times on a fixed positive dyad. This holds for arbitrary relative sizes \(N,q\). The fixed character modulo four can be expanded additively, shifting \(m\) by \(\pm q/4\); alternatively use the usual imprimitive-character Weil bound with conductor four. For the additive proof one may use that when \(4\mid q\), \((m\pm q/4,l,q)\le4(m,l,q)\); the shift can raise the two-adic gcd only at valuation \(v_2(m)=v_2(q)-2\), and does not affect odd primes.

The powerfull factor in (2) loses no power over our denominator blocks after the Weyl square root. In fact \(\sum_{q\le 2Q} q_{\rm pow}^{1/4}\ll Q\), since \(\sum_{s\text{ powerful}}s^{-3/4}\) converges. One elementary bound writes each powerful integer as \(a^2b^3\) with \(b\) squarefree and majorizes its Dirichlet series by \(\zeta(3/2)\zeta(9/4)\).

## The short difference test

The real phase at fixed nonzero \(k\), \(q\) is \(f(m)=c\sqrt{m(q_0u-c's_0k/q)}\), in radians, with nonzero fixed constants as in the cross-completion proof. On the positive \(m\asymp N\) interval it has magnitude of order \(Z\); the remaining amplitude has bounded derivatives on scale \(N\), uniformly in all these parameters. For \(h\le H\le c_1 N\) the difference \(f(m+h)-f(m)\) has first, second and higher scaled derivatives of size \(O_j(hZ/N)\), and the first two have absolute size \(\asymp hZ/N\) on the common support. This follows either from the integral of the next derivative or by differentiating the square root, whose derivatives have constant sign there. After completing the \(m\)-sum modulo \(q\), the real integral is \(O(N/\sqrt{hZ/N})\) by the second derivative test, and only \(O(1+qhZ/N^2)\) additive labels need be retained with the usual rapid tails. If \(QZ\gg N^2\), the latter count is \(O(qhZ/N^2)\), uniformly down to \(h=1\). With (2) and its Poisson factor \(1/q\) this bounds the complete shifted contribution by
\[
  t^\epsilon q_{\rm pow}^{1/2}(q,h)^{1/2}\sqrt{q h Z/N}.
\]
The conjugated pair of original smooth amplitudes is still a bounded differentiable test at scale \(N\); it creates no new coefficient variation. Smooth nonstationary tails can be bounded with the same total label estimate by integration by parts, uniformly also when the lowest derivative scale \(Z/N\) is only bounded below by a fixed constant. Indeed the tail with labels \(j\) beyond a fixed multiple of \(q hZ/N^2\) decays arbitrarily in \(|j|N/q\), starting at \(\gg hZ/N\ge c\); its sum beyond that point is \(O((q/N)(hZ/N)^{1-M})\) before multiplying by the original measure and the completed normalized coefficient. Increasing \(M\) gives the preceding bound.

The elementary van der Corput difference inequality gives
\[
 \left|\sum_{m\asymp N} T_q(m)b_0(m/N)e^{if(m)}\right|
 \ll_\epsilon t^\epsilon
  \left[ N/\sqrt H+
           q_{\rm pow}^{1/4} (qZN H)^{1/4}\right].
\]
Here \(\sum_{h\le H}(q,h)^{1/2}h^{1/2}\ll_\epsilon t^\epsilon H^{3/2}\) by divisor expansion, since only divisors of \(h\le H\) contribute. Choose \(H\asymp N/(QZ)^{1/3}\), decreasing it by a fixed factor to respect the support condition when needed. If this falls below one the former Weil estimate is better; if bounded we use that same estimate with a fixed factor. The resulting ratio to the moduluswise Weil sum over \(m\) is at most \(t^\epsilon q_{\rm pow}^{1/4}(QZ)^{1/6}/\sqrt N\). Inserting it into \(KP\sqrt Q\) is legitimate before summing \(q,k\): the previous bound at this stationary stage is the scalar \(AP/(NQ^2)\) times \(O(\sqrt q)\) from the definition of \(T_q\), times \(N\), for each of \(O(QV)\) pairs. Now use the just-proved summability of \(q_{\rm pow}^{1/4}\). This proves (1).

## Balancing and the longer spectral range

For \(Q\le A\) combine (1) with the decreasing [second denominator Kuznetsov estimate](returned-denominator-kuznetsov.md) \(\sqrt A P K^{3/2}/\sqrt{NQ}\). Their minimum is at most
\[
           t^{2/7}K^{9/7}D^{1/7}N^{-1/14}.
\]
The previous combination of the ordinary Weil and Kuznetsov bounds yields \(t^{1/4}K^{5/4}(ND)^{1/8}\). Taking their minimum, or evaluating at their crossing \(N^{11}=t^2K^2D\), gives
\[
              t^{3/11}K^{14/11}D^{3/22},                              \tag{3}
\]
uniformly in \(N\). If (1) is not used because \(QZ<N^2\), the [denominator cross-completion](returned-cross-completion.md) costs at most \(K\sqrt D\), obtained by evaluating its increasing bound at \(Q=N^2/Z\). If \(H<1\), the moduluswise Weil bound is no larger than (1), so the minimum estimate still follows. The cross-completion and differentiated phase description require \(Z/K,K/P\) large by small powers. On the relevant \(N\le N_*=K^8D/t^4\), the latter is automatic with a fixed gap since \(K/P\gg t/(K\sqrt D)\). When \(Z/K\) is within the fixed-to-small-power transition the independently treated fold bounds apply with the allowed slack. Equivalently, for the cross-completion refinements in the present range it suffices to consider parameters where the older bound \(t^{1/4}K^{5/4}(ND)^{1/8}\) exceeds \(t\); then \(Z\gg t^3/K^5\) and \(Z/K\gg t^3/K^6\) has a fixed power gap for every \(K\le t^{13/28}\).

The sparse fourth-moment cutoff on the large-return dyads remains \(C_0=\max(1,t^{1/2}D^{-1}N K^{3/2})\). If \(Q>A\), use the full square-index spectral large sieve with its actual cost \(O(t^\epsilon(K^2+V^2)V)\). Relative to the earlier decreasing estimate this costs \(O(V/K)=O(Q/A)\). Its maximum up to \(Q=C_0\), when \(C_0>A\), is
\[
   \frac{P K^{3/2}\sqrt{C_0}}{\sqrt{NA}}
       =t^{-1/4}K^{9/4}\ll t .
\]
Thus the earlier auxiliary restriction \(C_0\le A\) is unnecessary. On the low or folded branches the identical observation removes that restriction: near and at the fold the extended estimate is \(K^2\sqrt{C_0}/\sqrt{NA}\), with \(C_0=t^{1/2}N^2 K^{-1/2}\), \(A=tN/K\), also \(t^{-1/4}K^{9/4}\). On the far edge the additional branch weight \(J/K\), the longer shell and its cutoff give at most that value since \(J\le K\).

Finally the low-return estimate in [the edge denominator calculation](low-edge-denominator-kuznetsov.md) extends to \(N\le K\), including \(N>K^{2/3}\). The only omitted central subcase from its squared spectral bound is then \(|\tau|\le K^{2/3}t^\eta\), \(N>K^{2/3}\). Split the spectral parameter into \(O(K^{2/3})\) windows of length \(K^{1/3}\). On each the index lies in a fixed interval of length \(O(t^{O(\eta)}NK^{-2/3})\). At fixed \(\tau\) the \(n^{i\tau}\) phase is common; the remaining exact gamma ratios are independent of \(n\), apart from the already allowed normalized amplitude of bounded variation. The maximal short-window estimate before the final outer Cauchy, followed by Minkowski on the \(\tau\)-length \(K^{2/3}t^\eta\), gives spectral norm
\[
  \ll t^{O(\eta)+\epsilon}\frac{K^{2/3}}{N}
       \sqrt{K^{2/3}(K^{4/3}+N)NK^{-2/3}}
  \ll t^{O(\eta)+\epsilon}K^{3/2}/\sqrt N .
\]
Fixed shifts of the spectral interval by the earlier Fourier mismatch preserve the bound. All other subcases there already allow \(N\le K\). In particular low-side small indices \(N\le N_c=K^5/t^2\) are covered throughout \(K\le t^{1/2}\). Their target bound \(t^{1/4}K^{3/2}\le t\) persists.

For \(K\le t^{13/28}\) and \(D\ll t\), (3) is \(O(t)\). Together with the earlier returned-index spectral estimates on \(N>N_*\) or \(N>N_c\), the sparse rational truncation error, and the proved continuous subtractions, the calculations cover the complete signed smooth real cuspidal spectral block up to \(t^{13/28}\), with arbitrary small-power slack. This improves the bound for a spectral subfamily of the sharp original trace, not the full sphere error.
