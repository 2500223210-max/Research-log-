# Signed offset summation after the exact archimedean Legendre transform

Let \(R\ge2\) be an arbitrary real radius, \(\sqrt R\le A\le R\), and \(1\le D\le cA\). Take fixed positive compact dyadic supports for \(a/A, |d|/D\), and a smooth joint weight \(w\) with uniform scaled derivatives. Write \(m_a=a^2+d\asymp A^2\). Define the actual normalized near-square packet, for either sign of \(d\), by
\[
 P(R;A,D)=\frac1A\sum_{a,\ |d|\asymp D}w(a/A,d/D)
             \frac{r_3(m_a)}{2\pi\sqrt{m_a}}e(R\sqrt{m_a}).
\]
Only the indicated sign and support are summed. Under Dirichlet GRH, uniformly,
\[
 |P(R;A,D)|\ll_\epsilon R^\epsilon
       \big[1+D(R/A^2)^{1/3}\big].                                \tag{1}
\]
In particular \(D\le(A^2/R)^{1/3}\) attains the conjectural scale on this packet at **every** real radius. For instance \(A=R^{3/4}\) permits \(D\le R^{1/6}\), and \(A=R^{9/10}\) permits \(D\le R^{4/15}\). No arithmetic condition on the fractional part of \(R\) is used. The sign of the sum over \(d\) is retained.

Use the GRH truncation in [the one-axis packet estimate](../56-short-offset-pointwise.md) at a smooth \(1\le K\le A\). Discarded moduli cost \(O_\epsilon(R^\epsilon D/\sqrt K)\). On \(q\le2K\), the actual \(V_g(q/\sqrt{m_a})\) is a smooth symbol with the required uniform joint derivatives in \(a/A,d/D\). For \(A_q\) as in [the exact shell expansion](../../working/circle-method.md), put
\[
 C_q(a;d)=A_q(a^2+d),\qquad
 \widehat C_q(m;d)=q^{-1}\sum_{a\bmod q} C_q(a;d)e_q(-ma).
\]
The variable \(m\) here is a Fourier index and is distinct from \(m_a\). With the convention \(G(b,t;q)=\sum_{u\bmod q}e_q(bu^2+tu)\),
\[
 \widehat C_q(m;d)=q^{-4}\sum_{b\bmod q}^{*}
 G(b,0;q)^3 G(-b,-m;q)e_q(-bd).                                  \tag{2}
\]
Each coefficient in this \(d\)-Fourier series has magnitude at most \(4q^{-2}\), by the elementary bound \(|G(b,t;q)|\le\sqrt{2q}\) for \((b,q)=1\). Thus for each \(m\) its total absolute coefficient sum over \(b\) is \(O(1/q)\), uniformly in every modulus. This bound is stronger for our purpose than a separate completion in each variable with no use of the Gauss structure.

Poisson summation in \(a\bmod q\) gives the geometric integrals, up to a harmless reversal of \(m\),
\[
 I_m(d)=A^{-1}\int w_q(a,d)e(R\sqrt{a^2+d}-(m/q)a)\,da
\]
with \(\widehat C_q(\pm m;d)\). Set \(F=RD/A\); here \(F\ge D\). The significant slopes obey \(|R-m/q|\ll RD/A^2\), so there are \(O(1+qRD/A^2)\) of them per \(q\). For slopes outside a fixed larger interval, integrations by parts give \(O_J((1+A|R-m/q|)^{-J})\) for every \(J\). Indeed that first derivative dominates all higher scaled derivatives, which are \(O(F)\). Summing this bound over \(m\) outside the interval costs \(O_J((1+q/A)(1+F)^{-J+1})\) per \(d\), by lattice spacing; use (2) and sum over \(d\) to absorb the tails in \(O_\epsilon(R^\epsilon)\). For potentially significant slopes with \(|R-m/q|\) much smaller than the derivative shift, or of the wrong sign, the same first derivative bound at parameter \(F\) applies. Their contribution is also within the stated bound since \(D\le F\).

On a compact enlargement of the genuine stationary range \(c=m/q\) is positive and \(|R-c|\asymp RD/A^2\), with \(d(R^2-c^2)>0\). The stationary point and its phase are exactly
\[
 a_*=c\sqrt{\frac d{R^2-c^2}},\qquad
 R\sqrt{a_*^2+d}-c a_*=\operatorname{sgn}(d)\sqrt{|d|\,|R^2-c^2|}.
\]
After scaling the large linear terms cancel, leaving a phase of size \(F\) whose second derivative in \(a/A\) is uniformly comparable to \(F\). Stationary phase gives finite symbol terms \(O(F^{-1/2})\) times this exponential, with bounded derivatives of the symbol on the \(d/D\) scale after extracting \(F^{-1/2}\). A finite partition in the parameters covers near-boundary critical points by smooth extension of the amplitude; outside that enlargement integrate by parts. Remainders \(O_J(F^{-J})\) are sufficient because \(D\le F\) and each \(q\) has only the indicated number of slopes. When \(F\) is bounded, \(D=O(1)\) and the elementary normalized coefficient bound suffices.

For each sign of \(d\) and each linear twist \(e_q(-bd)\) in (2), the new square-root phase has size \(\asymp F\) and second derivative of magnitude \(\asymp F/D^2\). The second derivative test on the integer \(d\) sum and partial summation for its smooth weight cost \(O(\sqrt F+D/\sqrt F)\). Multiplying by the stationary amplitude \(F^{-1/2}\) gives \(O(1+D/F)=O(1)\), independently of the additive twist. Thus for each retained \(m\), summing \(d\) and then the Fourier coefficients in (2) costs \(O(1/q)\). Summing the slopes and moduli, then adding the omitted-modulus bound, gives
\[
 |P(R;A,D)|\ll_\epsilon R^\epsilon
      \left[1+\frac{KRD}{A^2}+\frac{D}{\sqrt K}\right].
\]
Taking \(K=(A^2/R)^{2/3}\), which lies in \([1,A]\), proves (1). Sharp spatial radius is allowed because no average over \(R\) occurs; the smooth weight is on the frequency packet. This argument does not estimate a sum with arbitrary independent coefficients on the offsets and does not cover all frequency packets of the sphere.
