# Sharp secondary term of the entire spatial mean

Write \(\chi=\chi_{-4}\), \(\rho(h)=\prod_{p\mid h}(1-\chi(p)/p)\) for odd \(h\), and \(\Omega(x)=W(x)+2W(2x)\) for the positive Gaussian-direction weight. For \(0<d\le4t\), put
\[
 s_d=(t^2-d)^{1/2},\qquad v_d=t-s_d,\qquad Y_d=(t+s_d)/\sqrt d .
\]
Let \(B(t,J)\) be the complete spatial zero-frequency contribution in the all-height marked partition, including its factor \(2\pi\). For all sufficiently large positive integers \(t\) and all real \(1\le J\le4t\),
\[
\begin{split}
 B(t,J)={}&2\pi\int_0^J s_d\,dd
    -\frac{\pi}{2L(2,\chi)}t\log t\\
 &+2\pi s_J\sum_{h\ \mathrm{odd}}\frac{\rho(h)}h
  \Omega(h/Y_J)B_2(\{h v_J\})+O(t) . \tag{1}
\end{split}
\]
Here \(B_2(u)=u^2-u+1/6\). In particular the signed logarithm is present before summing the nonzero spatial frequencies.

## Exact continuous integral over the marked value

For any real \(0<d<t^2\) we have
\[
 \sum_{h\ \mathrm{odd}}\rho(h)
  \int_{h(t-s_d)}^{h(t+s_d)}\Omega(m/\sqrt d)\,dm=s_d. \tag{2}
\]
Apply spherical averaging to the Gaussian-direction partition \(\sum_{w\ {\rm primitive}/\mathcal O^\times} W(w^*Aw/\sqrt d)=1\) over the matrices of trace \(2t\) and determinant \(d\). For each fixed direction \(w\) of norm \(h\), the value of \(w^*Aw\) is \(h(t+s_d z)\) where \(z\) is uniform in \([-1,1]\). This follows from unitary invariance, or from the Hermitian Pauli-matrix decomposition and rotation invariance of the spherical measure. For odd \(h\) there are \(2h\rho(h)\) directions modulo units. There are \(4h\rho(h)\) at norm \(2h\) and none at norms divisible by four. Indeed the ordinary four-square formula divided by four common units gives \(r_4(h)/4=2\sum_{a\mid h,\,4\nmid a}a\). Division of its Dirichlet series by the Gaussian-ideal series \(\zeta(s)L(s,\chi)\) removes the common Gaussian ideal of both coordinates. The primitive series is
\[
 2(1-4^{1-s})\zeta(s-1)/L(s,\chi)
 =2(1+2^{1-s})\sum_{h\ \mathrm{odd}}h\rho(h)h^{-s}.
\]
Therefore the spherical average of the partition is the left side of (2) divided by \(s_d\). Nonnegativity permits the interchange.

The sharp spatial mean divided by \(2\pi\) is the same expression integrated in \(d\), replacing the continuous \(m\)-integral by the sum over the integers in that interval. The part \(0<d<1\) of both terms is \(O(t)\), since \(h\le(t+s_d)m/d\), \(\sum_{h\ \mathrm{odd},h\le y}\rho(h)\ll y\), and \(\sum_{m\ge1}m\Omega(m/\sqrt d)\) decays exponentially as \(d\downarrow0\). On \(1\le d\le4t\) we may release the upper \(m\)-endpoint at negligible cost, in both the continuous and discrete pieces, since \(m\ge h(t+s_d)\gg ht\). No Bernoulli term is introduced at \(d=0\).

## Uniform Euler correction with the determinant endpoint retained

For a fixed \(h\), write \(a=h v_d\), \(x=h/Y_d=a/\sqrt d\), and \(B_1(u)=u-1/2\). Euler summation to third order for the half-line gives, away from the isolated integral values of \(a\),
\[
 \sum_{m\ge a}\Omega(m/\sqrt d)-\int_a^\infty\Omega(m/\sqrt d)\,dm
 = B_1(\{a\})\Omega(x)-\frac{B_2(\{a\})}{2\sqrt d}\Omega'(x)
   +O_N(d^{-1}(1+x)^{-N}). \tag{3}
\]
The third derivative integral and boundary second derivative have the stated bound by rapid decrease. Using the above mean bound on \(\rho\) and \(Y_d\asymp t/\sqrt d\), the integrated sum of the remainders is \(O(t\int_1^{4t}d^{-3/2}\,dd)=O(t)\).

In the variable \(v=t-s_d\) one has \(dd=2(t-v)\,dv\) and \(x=h\sqrt{v/(2t-v)}\). Write \(f_h(v)=2(t-v)\Omega(x)\). The first term in (3) integrates to
\[
 \left[\frac{f_h(v) B_2(\{hv\})}{2h}\right]_{v_1}^{v_J}
 -\frac1{2h}\int_{v_1}^{v_J} B_2(\{hv\}) f'_h(v)\,dv .
\]
Integrating the latter term once more with the bounded periodic primitive of \(B_2\), its magnitude is bounded by a constant times the supremum plus total variation of
\[
 f'_h(v)/h^2=-2\Omega(x)/h^2 +\tfrac12(1/x-x^3/h^4)\Omega'(x).
\]
The second term in (3) similarly has integral bounded by the supremum plus total variation of
\[
 2(t-v)\Omega'(x)/(h\sqrt d)=(1/x-x/h^2)\Omega'(x).
\]
In both cases these norms on the relevant \(x\) interval are \(O_N((1+h/t)^{-N})\). Indeed \(x\) is increasing from \(h/Y_1\ge h/(2t)\), \(\Omega'\) is flat at zero, and all derivatives decay rapidly at infinity. Summing both bounds against \(\rho(h)\) costs \(O(t)\), including \(h\gg t\).

At the remaining lower boundary \(x=hv_1=h/Y_1\). For \(G(x)=\Omega(x) B_2(\{x\})\), one has \(G(x)=1/2+O(x)\) on \([0,1]\) and rapid decay at infinity. The divisor expansion gives
\[
 \sum_{h\le y,\ h\ \mathrm{odd}}\rho(h)=\frac{y}{2L(2,\chi)}+O(\log(2y)).
\]
Therefore \(s_1\sum_{h\ \mathrm{odd}}\rho(h)G(h/Y_1)/h=t\log t/(4L(2,\chi))+O(t)\). The upper boundary remains explicit, giving (1).

## Rational and irrational displacements

Let \(v\in(0,2]\) be fixed and \(J=2tv-v^2+O(1)\). Then \(v_J=v+O(1/t)\) and \(Y_J\asymp\sqrt t\). Since the periodic \(B_2\) is Lipschitz, changing \(v_J\) to \(v\) in (1) costs \(O(Y_J)\). If \(v=a/q\) is in lowest terms, the mean of \(\rho(h)B_2(\{ha/q\})\) supported on odd integers is
\[
 c_q=\frac{\sigma_2(q)}{12q^2 L(2,\chi)}
       \prod_{\substack{p\mid q\\p>2}}\frac{1-\chi(p)}{1-\chi(p)/p^2},
 \qquad
 \sigma_2(q)=\begin{cases}1&2\nmid q,\\-2&2\mid q.\end{cases}
\]
Indeed expand \(\rho(h)=\sum_{l\mid h}\mu(l)\chi(l)/l\). For odd \(l\) the mean of \(B_2(\{kla/q\})\) over odd \(k\) equals \(1/(6Q^2)\) for odd \(Q=q/(l,q)\), and \(-1/(3Q^2)\) for even \(Q\), by Bernoulli multiplication. The restriction to odd \(k\) supplies its density factor \(1/2\). Periodic summation before summing over \(l\) gives an error \(O_q(\log(2y))\) in the summatory function up to \(y\). The resulting absolutely convergent Euler product is the one above. Partial summation, \(\Omega(0)=3\), and \(\log Y_J=\tfrac12\log t+O_v(1)\) show that the upper boundary in (1) equals \(3\pi c_q t\log t+O_v(t)\). For a fixed irrational \(v\), each odd-multiple sequence \(\{klv\}\) is equidistributed. The divisor tail in the normalized mean has absolute upper bound \(O(\sum_{l>L}l^{-2}+\log(y)/y)\). Thus this upper boundary is \(o_v(t\log t)\).

For example, \(v=1\) yields an upper correction of \(\pi t\log t/(4L(2,\chi))\), half the magnitude of the lower logarithm. If any prime \(p\equiv1\bmod4\) divides \(q\), then \(c_q=0\).

## Signed first moment left in the nonzero spatial frequencies

Let \(C(t,J)=\sum_{0<d\le J}r_3(t^2-d)\). With the same fixed rational \(v=a/q>0\), choose \(J_t=2tv-v^2\) exactly. For any fixed smooth nonnegative \(U\) of integral one supported in \((1,2)\),
\[
 \frac1L\sum_{t\in\mathbb Z}U(t/L)
 \frac{C(t,J_t)-B(t,J_t)}{t}
 =3\pi c_q\log L+O_{v,U}(1). \tag{4}
\]
Indeed the Euclidean shell volume is exactly \(2\pi\int_0^{J_t}s_d\,dd\). The uniform sharp first-moment theorem for \(D(t)-D(t-v)\), where \(D\) denotes the ball discrepancy, gives the coefficient \(-C(1)+C(q)\), with \(C(q)=6\pi c_q\) by the two explicit Euler products. The denominators \(t\) and \(t-v\) can be interchanged at bounded cost by the elementary boundary-cell bound \(|D(r)|\ll r^2\). Translating a smooth summation weight by any fixed integer similarly costs \(O(1)\). The boundary difference between this ball difference and the shell convention in \(C\) involves \(r_3(t^2)\), and also \(r_3((t-v)^2)\) if \(q=1\). Their normalized averages are bounded since \(\sum_{t\le L}r_3(t^2)\ll L^2\). For \(q>1\) the inner squared radius is nonintegral. Formula (1) and the preceding rational calculation give the coefficient \(-C(1)+C(q)/2\) in the spatial mean. Subtracting gives (4). In particular \(v=1\) and \(v=1/2\) exhibit both signs of logarithmic size in the aggregate nonzero spatial frequencies. At this scale each sign occurs in every sufficiently large dyadic interval of integer \(t\).

## A uniform cutoff in the square frequencies

Define
\[
 P_Y(v)=\frac1\pi\sum_{j\le Y}\frac{r_3(j^2)}{j^2}\cos(2\pi jv).
\]
There is a uniform arithmetic version of (1):
\[
 \frac{B(t,J)-2\pi\int_0^J s_d\,dd}{t}
     =-P_t(0)+P_{Y_J}(v_J)+O(1),\qquad 1\le J\le4t . \tag{5}
\]
In fact, uniformly for all real \(v\) and \(Y\ge1\),
\[
 2\pi\sum_{h\ \mathrm{odd}}\frac{\rho(h)}h\Omega(h/Y)B_2(\{hv\})
       = P_Y(v)+O(1).
\]
Insert the absolutely convergent expansion \(B_2(\{x\})=\pi^{-2}\sum_{n\ge1}n^{-2}\cos(2\pi nx)\), and expand \(h=lm\) through the divisor expression for \(\rho\). For each \(l,n\), replacing \(\Omega(lm/Y)\) by \(3\mathbf 1_{lm\le Y}\) in the harmonic sum over odd \(m\) costs \(O(1)\) uniformly, using \(\Omega(0)=3\), the bounded derivative, and rapid decay. Replacing its cutoff by \(nlm\le Y\) costs at most \(O(1+\log n)\). Both errors are summable against \(l^{-2}n^{-2}\). Then the coefficient of a fixed integer \(d=nl\) is proportional to \(g(d)/d^2\), where \(g(d)=\sum_{l\mid d}\mu(l)\chi(l)\); each divisor with even \(l\) has zero coefficient. The remaining odd \(m\)-sum exactly gives \(P_Y(v)\) by \(r_3(j^2)=6\sum_{dm=j,\ m\ \mathrm{odd}}g(d)m\). Finally \(P_t(0)=\pi\log t/(2L(2,\chi))+O(1)\), and replacing \(s_J/t\) by one costs \(O((\log t)/t)\) since \(J\le4t\). This proves (5).
