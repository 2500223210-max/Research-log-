# Mirrored rational densities on both low-gamma edges

Use Dirichlet GRH and the [density Euler estimate and two finite inverse Fourier transforms](mirrored-density-return.md). This note treats the low Mellin side \(ND\ll K^2,\ L=ND/K\), including its constant-factor turning point. Use the [geometric team's two returned shell locations and plane truncation](edge-returned-packets.md). We need only \(N\le N_c=K^5/t^2\) (up to constants), since the [folded scalar large sieve](folded-dual-spectral-bound.md) gives the \(O(t^{1+\epsilon})\) target above this index. Throughout \(K\le\sqrt t,\ D\ll t\), so \(N\ll K\). Small-power slack is allowed in these inequalities. Original endpoints use a smooth width-one transition and a bounded-mass derivative measure. The finite denominator dyad after the first physical time Poisson has nonzero \(k\) with \(|k|\asymp V=QK/A\gtrsim1\). The denominator-zero labels are nonstationary on these smooth nonzero spectral blocks. Original rational truncation errors are bounded with Dirichlet GRH and a sufficiently large polynomial cutoff as in the earlier notes.

## Two large light coordinates

For \(L\gg t^{c\eta}\), both \(p=\tau+\rho/2\), \(v=\tau-\rho/2\) have magnitude at least a constant times \(L\) in the separated region (and both are \(\asymp K\) in the turning region). On the surviving timelike channel these coordinates have the same sign; on the surviving spacelike channel they have opposite signs. Their other channels are exponentially small where both are large. In the full phase these coordinates occur as
\[
 p\{1+\log(P_a/|p|)\}+v\{1+\log(Q_a/|v|)\},\quad
 P_a=\pi\sqrt{mu}\,e^{\ell-w},\quad Q_a=\pi\sqrt{mu}\,e^{-\ell+w},
\]
with \(m=4n,\ \ell=\operatorname{arcosh}(s_0/\sqrt u)\), \(s_0=t+O(1)\). Reflected signs have the same estimates. For the point packet \(a=\sqrt m\cosh w\); for the plane \(a=\sqrt m\sinh w\), considering positive \(a\) after reflection. The near shell has \(A\asymp tN/K,\ P_a\asymp K\), and the far shell has \(A\asymp tK/D=tN/L,\ P_a\asymp L\). There is bounded overlap, and at \(L\asymp K\) use the near description. The physical \(a\) support is in a fixed log-window centered at this \(A\); one may use a smooth center depending on the normalized \(m/N\) where necessary.

At each fixed \(w,m\), stationary integration in the two separate light coordinates, scaled by their respective sizes, yields phase \(\sigma_1P_a+\sigma_2Q_a\), and multiplies the two-dimensional measure by \(O(\sqrt{P_aQ_a})\) after normalized stationary integration. The leading amplitude from the gamma functions and the single endpoint denominator is \(O(\sqrt{P_aQ_a}/(N|v|))\), up to a constant and harmless powers from a small left line. Thus the full resulting weight, before integrating \(a\), has size \(O(T/N)\), where \(T=P_a\asymp K\) on the near shell and \(T\asymp L\) on the far shell. Its symbol derivatives are bounded in the fixed \(w\)-window and logarithmic \(m\), since \(p,v\) vary on their respective scales and the remaining \(\rho/K\) cut has bounded derivatives there. Integration by parts or differentiated stationary expansion gives any powers outside these stationary patches. In the turning region no one-dimensional \(\tau\) saddle at zero is required: both light-coordinate Hessians are nondegenerate.

Combining this wave with \(e(-ka/q)\), the \(w\) phase in radians is exactly \(C_1 e^w+C_2 e^{-w}\), with the coefficients given by the preceding expressions for \(P_a,Q_a,a\). The \(C_2e^{-w}\) term has magnitude \(\asymp T\) on the physical shell: its main term is \(\sigma_1 P_a\), and the added small exponential of \(ka/q\) costs \(O(KN/A^2)\ll1\). Therefore a stationary \(w\) requires \(C_1e^w\) of the same order and sign and gives Hessian of magnitude \(\asymp T\). In the near and central regimes both coefficients on this scale have bounded derivatives after dividing by \(T\). On the far shell \(C_1\) is the difference of two larger terms, and is proportional to
\[
             \sqrt m\bigl(\sigma_2\sqrt u\,e^{-\ell}- k/q\bigr).
\]
Write \(k/q_*=\sigma_2\sqrt u\,e^{-\ell}\), so \(q_*=\beta k\) for a real constant \(\beta\asymp t/D\) in absolute value, independent of \(b,k,q\). The contributing \(q\)'s are in a window of relative width \(\lambda=L/K\) about \(q_*\). Use the centered variable \((q/q_*-1)/\lambda\) there. The two exponential coefficients now have uniformly bounded normalized derivatives on their \(T\)-scale in \(w,\log m,\log k\) and this centered variable. Outside an enlarged window repeated \(w\)-integration gains powers of \(L\), since the \(e^w\) coefficient dominates there. A smooth slightly enlarged window suffices. On the near shell take \(\lambda=1\) and perform no translation of \(q\).

The critical value of the \(w\)-phase is \(\pm 2\pi\sqrt{m\,|H(q)|}\), by \(2\sqrt{|C_1C_2|}\). The signed quadratic is of the form \(\varepsilon H(q)=\varepsilon[u\mp2s_0 k/q+k^2/q^2]\), where \(\varepsilon=+1\) for the timelike case and \(-1\) for the spacelike case, and the surviving absolute value has \(|H(q)|\asymp T^2/N\). For the plane this follows by writing its wave as the difference of the two light exponentials and \(a=\sqrt m\sinh w\); the product \(4C_1C_2/(4\pi^2m)\) is \(k\)-quadratic with both constant and quadratic terms equal to \(-u,-k^2/q^2\) after reversal to the timelike convention. More directly, with signs \((\sigma_1,\sigma_2)\),
\[
 \frac{C_1C_2}{\pi^2m}=
 \bigl(\sigma_2\sqrt u\,e^{-\ell}-k/q\bigr)
 \bigl(\sigma_1\sqrt u\,e^\ell-\varepsilon k/q\bigr),
 \qquad \sigma_1=\varepsilon\sigma_2 .
\]
This fixes every relative sign, including the inverse index at the next completion. The \(w\) stationary integration costs \(O(T^{-1/2})\) with Jacobian \(\asymp A\).

Open the exact Kloosterman and Poisson-sum integer \(m\) as in the [timelike crossed calculation](third-completion-at-the-return.md). The phase gets \(-2\pi bm/q\), and \(|b|\asymp B=QT/N\); \(b=0\) is nonstationary. If this is below the first possible integer there is no stationary contribution. The \(\log m\) Hessian at this saddle is of size \(T\), so the \(m\) integral supplies \(N/\sqrt T\). The total normalized real integral has size \(A\) and smooth symbol in \(b/B,k/V\) and \(q/Q\) (near) or \((q/q_*-1)/\lambda\) (far). Parameter-dependent stationary phase on the two normalized regions proves these statements to arbitrary precision, since both large parameters are \(\gg t^{c\eta}\). Its exact real phase in cycles is
\[
 \frac{\varepsilon u q}{4b}
       -\frac{\sigma_1 s_0 k}{2b}
       +\frac{\varepsilon k^2}{4bq}.
\]
At odd \(q\) the Kloosterman first index is \(-\varepsilon m\), so the surviving unit is \(\varepsilon b\bmod q\); the remaining inverse phase is \(-\varepsilon k^2\overline{4b}/q\), giving exact reciprocity cancellation of the last term above. Even \(q\) works identically with \(k=2k_0\). An inverse index of negative sign is flipped together with the first index before using the finite density identity. This only changes the sign of \(U+h\) below, never the positivity of the final large discriminant magnitude.

## Narrow denominator windows on the far side

On the near side the previous two finite Fourier steps apply with \(T=K,\ B=QK/N,\ H=B/Q=K/N,\ J=B/V=t/K\). The total GRH envelope is \(K(1+H)(1+J)/\sqrt B\ll t^{1+\epsilon}(K/N)/\sqrt B\). Combine with the original finite Weil envelope \(K^{3/2}\sqrt Q\) to obtain
\[
                          O_\epsilon(t^{1/2+\epsilon} K N^{-1/4}).
                                                                    \tag{1}
\]
This is within the target even at the first index \(N=1/4\).

On the far side set \(U\) to the nearest integer to \(\varepsilon u\). Perform denominator Poisson on \(q=q_*(1+\lambda v)\). The physical Jacobian in the normalized \(q\)-measure is now \(O(Q\lambda)\). The added linear frequency \(h\) has length \(H'=B/(Q\lambda)=K/N\), which is at least a constant. Keeping the dropped fractional part \(\theta=\varepsilon u-U\), this integration leaves
\[
     e\bigl((\theta-h)\beta k/(4b)\bigr)
\]
times a smooth Fourier symbol in \((\theta-h)Q\lambda/(4b)\), up to reversing \(h\). This separation is essential when \(Q>B\). The uncentered factor \(e(\theta q/(4b))\) need not have bounded scaled derivatives in the wide \(q/Q\) coordinate. The remaining linear term \(-\sigma_1 s_0 k/(2b)\) combines with the preceding one. Thus the second Fourier transform in \(k\) is centered at a physical trace \(t_h\) equal up to sign to \(s_0+O(|\beta|(|h|+1))\). For \(|h|\le H't^\eta\) we have \(|\beta|(|h|+1)\ll t^{1+\eta}/L\). Taking the large-\(L\) threshold above a sufficiently large power of \(t^\eta\) makes \(t_h\asymp t\). Round \(t_h\) to its nearest integer. The residual \(k/b\) factor has normalized derivatives \(O(V/B)=O(K/t)\). In the \(q=4q_0\) class the center is translated in \(q_0\) by \(q_*/4\) and the linear frequency uses \(k_0=k/2\); these rescalings change the Fourier arguments by fixed constants only and produce the same original centered trace size. Both target classes are again precisely the density rows in the mirrored-return note.

We recover \(K\lambda\) times densities \(S_{c(b)}((t_h+j)^2-l_h)\), with \(l_h=\pm(U+h)\), \(|j|\ll Jt^\eta\), \(J=B/V=t/K\). The Schwartz tail estimates allow each \(h\) to have its own integer center; no averaging over a common \(t_h\) is used. Since \(\Delta\asymp t^2>0\), the GRH cost is
\[
                 t^\epsilon K\lambda H'J/\sqrt B
                     = t^{1+\epsilon}(L/N)/\sqrt B.
\]
Combining with the earlier far finite Weil cost \(K\sqrt L\sqrt Q\) gives \(t^\epsilon(t K L/\sqrt N)^{1/2}\), which is within (1) up to constants because \(L\ll K\). The original different near and far shell sizes are essential to the identity \(B/V=t/K\) on both branches.

## Bounded short gamma component

When \(L\le t^{C\eta}\), retain the second functional-equation row as well. On the far branch use the earlier GRH truncation with \(C_0=\max(1,N^2)\). The known truncation error \(O_\epsilon(t^{1+\epsilon}N/\sqrt{C_0})\) is at target. The finite Weil cost there is at most \(t^{O(\eta)+\epsilon}K\sqrt{C_0}\), including \(L<1\) where the far finite cost improves. Since \(N\ll K\), this is at target for \(K\le\sqrt t\). No stationary approximation at the bounded gamma factor or gain from its absence is used.

It remains to check the near branch. Write the bounded light variable as \(v=\tau-\rho/2\), apart from the reflected case. Restrict \(|v|\ll t^{O(\eta)}\); outside the small strip the existing two-edge integrations by parts on this range are negligible. Retain the exact small gamma quotient at \(v\) and integrate it absolutely at the end. Its scaled polynomial cost is \(t^{O(\eta)}\) on a small negative Mellin line; homogeneous powers in \(1/L\) cost at most \(t^{O(\epsilon)}\) since \(L\gg t^{-O(1)}\). For either geometric row the large-coordinate stationary integration supplies amplitude \(O(t^{O(\eta)+\epsilon}K/N)\) and phase \(\sigma P_a\). More explicitly the large gamma coordinate \(p\asymp K\) has integrand size \(O(\sqrt K/N)\), including the endpoint denominator with real part fixed away from zero up to an epsilon-dependent constant. Its nondegenerate stationary integration contributes a further \(\sqrt K\); the small coordinate \(Q_a^{iv}\) is smooth with normalized derivatives \(O_j(t^{O(j\eta)})\). A precise way to retain insertions depending on the bounded gamma coordinate is to use the exact two individual gamma ratios for the two signed rows. At fixed \(v\), the large quotient has the usual Stirling expansion and the small one is independent of the integration coordinate \(p\). No argument about exponential dominance of one row is needed.

On \(a\asymp A=tN/K\), for either the plane or point,
\[
 \sigma P_a=
 {\sigma\pi m(s_0+\sqrt{s_0^2-u})\over a+\sqrt{a^2-\varepsilon m}}
   =2\pi \sigma T_0 m/a+O(KN/A^2),\quad
 T_0=(s_0+\sqrt{s_0^2-u})/4 .
\]
Fixed normalized derivatives of the error obey the same bound, and \(KN/A^2=K^3/(t^2N)\ll1\). Completing \(a,m\) as before, the remaining real phase in cycles is
\[
                         \sigma T_0 m/a-ka/q-bm/q .
\]
On normalized scales \(a/A,m/N\) its Hessian divided by \(K\) has zero \(mm\) entry and a mixed entry bounded away from zero. The unique stationary point \(a=\sigma T_0q/b,\ m=-\sigma k a^2/(qT_0)\) has critical value \(-\sigma T_0 k/b\). It requires \(|k|\asymp V,\ |b|\asymp QK/N\). The normalized two-dimensional stationary integral costs \(K^{-1}\), hence the full symbol is \(O(A t^{O(\eta)+\epsilon})\), smooth in \(q/Q,b/B,k/V\) at the same small-power allowances for every fixed derivative. If derivatives of \(Q_a^{iv}\) cost a factor \(t^{C\eta}\) at each order, stationary expansions to arbitrary order still save powers since \(K\gg t^{C'\eta}\) with \(C'\) taken sufficiently large; smaller \(K\) was already covered by the original elementary low-spectral range. Only a bounded fixed number of final derivatives is needed for the Fourier and Mellin summations.

After reciprocity the remaining \(k^2/(4bq)\) term, present since the small gamma phase was treated as a smooth symbol, is \(O(K^3/(t^2N))\) on this new dyad. In the denominator Poisson take \(U=0\), and in the square-label inverse Fourier step take the nearest integer to \(2\sigma T_0\asymp t\). This returns positive \(\Delta=(t'+j)^2\pm h\) with precisely the near-shell lengths above. Thus (1) holds on the near shell at bounded gamma as well. The original GRH density cutoff can here be taken as any sufficiently large polynomial, since the inversion proof itself has no \(Q\le A\) restriction.

## Scope

The earlier archimedean cutoff, packet normalization, compact pretrace and continuous subtraction remain necessary inputs. At the joint turning point their fixed-\(n\) absolute subtraction remains within \(O(t^{1+\epsilon})\): the central Mellin interval contributes \(O(K^{2/3}/N)\) on an \(O(K^{1/3})\) spectral window for that \(n\), the two separated fold roots on \(|\tau|\asymp W\) cost \(O(K/(N\sqrt W))\) on a window of width \(O(W^2/K)\), and away from the fold the per-index bound is \(O(\sqrt K/N)\) on a window of length \(O(K)\). Both normalized Bianchi point and regularized plane Eisenstein products have at most a small-power factor on real \(K\)-dyads once the point's extra \(1/\rho\) is included. Summing \(n\asymp N\) therefore costs \(O_\epsilon(t^\epsilon K^{3/2})\), within the target. The error of width-one smoothing on the original determinant side is \(O_\epsilon(t^\epsilon K\sqrt{D+K^2})\), also within the target. Together with the independent high-\(ND\) mirrored return and the scalar sieve for \(N>N_c\), these estimates give the signed sharp-determinant, smoothly cut real cuspidal subrange \(K\le t^{1/2-\delta}\) for every fixed \(\delta>0\), on Dirichlet GRH. None of these estimates includes the original spectrum \(\rho\asymp t\) needed to resolve the underlying sphere question.
