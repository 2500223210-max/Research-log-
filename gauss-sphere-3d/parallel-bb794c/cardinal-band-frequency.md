# Strict separation of the nonzero top frequencies by trace interpolation

Choose \(1/2<\theta_0<\theta_1<1\) and a nonnegative smooth even bump \(\Phi\) supported in \((-\theta_0,\theta_0)\), positive on \([-1/2,1/2]\). Set
\[
 \widehat W(\xi)=\frac{\Phi(\xi)}{\sum_{j\in\mathbb Z}\Phi(\xi+j)} .
\]
It is smooth, compactly supported, even and real. Its inverse transform is Schwartz. The periodization in frequency is identically one, which by Fourier series implies \(W(m)=\mathbf1_{m=0}\) on the integers. Thus this \(W(s-t)\) exactly isolates the desired trace. Its signed tail can be truncated to \(|s-t|\le t^\delta\) against polynomially bounded quantities at arbitrary power cost, with any fixed \(\delta>0\). Applications to an infinite sum must justify tail domination before interchanging operations.

For \(Q=gc\), put \(s_0=Q/4+d/Q\), \(v=t-s_0\), and \(f(s)=\pm (2\sqrt{nQ}/c)\sqrt{s-s_0}\). This is the exact oscillatory phase of the true \(J_0\) kernel on the cone \(s>s_0\). Suppose \(t^\eta\le v\ll t\), \(t^\eta\le Q\ll t\) for fixed \(\eta>0\); these ensure that both variables are polynomially admissible. On such blocks, all positive \(n\) for which
\[
 |f_s(t)|=\frac{\sqrt{nQ}}{c\sqrt v}>\theta_1
\]
have arbitrarily small total contribution given any fixed polynomial bounds and number of outside variables. For \(|f_s(t)|>t^{\eta/10}\) this follows by repeated integration by parts, since in the effective support all higher \(s\)-derivatives cost inverse powers of \(v\). The result has arbitrarily decreasing powers of \(n\) once beyond any prescribed polynomial in \(t\).

For \(\theta_1<|f_s(t)|\le t^{\eta/10}\), restrict to \(|s-t|\le t^{\eta/10}\) at negligible cost. Then \(|f_{ss}|\ll t^{-9\eta/10}\) and \(f(t+w)-f(t)-f_s(t)w=O(t^{-7\eta/10})\). Expand the smooth Bessel symbol and this residual exponential in powers of \(w\) to any required fixed accuracy. The Bessel argument at \(t\) is \(2v|f_s(t)|\gg t^\eta\), and its usual fixed-order symbol derivatives cost \(v^{-1}\); all remainders can be made smaller than \(t^{-A}\) by taking the fixed order sufficiently large in terms of \(A,\eta\). Every polynomial term integrated against \(W(w)e(f_s(t)w)\) vanishes because \(\widehat W\) and every derivative vanish at \(-f_s(t)\). This proves the assertion and also permits termwise \(d\)-derivatives with a fixed polynomial loss.

For the complementary frequencies the exact identity \(f_d=-f_s/Q\) gives \(|c f_d|<\theta_1/g+o(1)\) throughout the effective \(s\)-interval. On a continuous \(d\) range one may use a smooth cutoff in \(|f_s(t)|\), identically one up to a smaller constant and vanishing before \(\theta_1\); the discarded band is already rapidly small by the same argument. The resulting cutoff has bounded total variation and preserves the corresponding rescaled symbol derivatives. Therefore for every genuine nonzero top frequency \(\alpha\), \(\|\alpha\|\ge1/c\), and the denominator \(1-e(\alpha+\Delta_d f)\) is bounded below by a constant times \(\|\alpha\|\), uniformly also in the formerly delicate \(g=1\) case. The only genuine top frequency zero is \(c=2\) at the width-four cusp with its normalized scaling. This is a property of the chosen trace interpolator and the exact archimedean derivative relation. The short wavefront strip \(v<t^\eta\) is excluded from this interior statement.
