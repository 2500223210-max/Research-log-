# Reflecting the Gaussian cutoff across the critical denominator

Let \(R=\sqrt N\ge2\) with integral \(N\), and \(F(N)=E(N)/R\). Use the \(A_q(n)\) and the endpoint coefficients \(B_q(N)\) of the [exact rational sphere expansion](../working/circle-method.md). The Gaussian parameter in the underlying two-dimensional Poisson identity can vary by a power of \(R\). Its two dilations are linked; bounding them independently would discard this relation.

Define
\[
 K(t)=\frac{6t}{\pi}\sum_{j\ge1}\frac1{\sinh(\pi t j^2)},\qquad
 S_N(L)=\sum_{\substack{q>1\\q\ {\rm odd}\ {\rm or}\ 4\mid q}}
       K\!\left(\frac{q}{\lambda_qL}\right)B_q(N),\qquad
 \lambda_q=\begin{cases}1&q\text{ odd},\\2&4\mid q.\end{cases}
\]
For \(2\le T\le R\), uniformly, with absolute implied constants,
\[
 \frac{F(N)-\pi}{2\pi}
 =\frac{S_N(RT)-T^{-1}S_N(R/T)}{1-T^{-1}}
 + O\big(T^{3/2}R^{-1/2}+T^2/R\big).                         \tag{1}
\]
In particular \(T=R^{1/3}\) for \(R\ge8\) gives
\[
 F(N)=\pi+2\pi(1-R^{-1/3})^{-1} S_N(R^{4/3})+O(\log(2R)).    \tag{2}
\]
Thus, up to the permitted normalized error, one can alternatively use a single nonflat kernel centered at \(q=N^{2/3}\). No GRH or estimate of \(F\) is needed for (2). This alone yields no improvement in the all-endpoint exponent. It gives an explicit, distinct testing family for approaches using the common scale of the two-variable Dirichlet series.

**Gaussian calculation.** In planar Poisson use \(f_T(v)=e^{-\pi T|v|^2}-T^{-1}e^{-\pi |v|^2/T}\). The normalized primitive weight for the planar lattice of a positive binary form is
\[
 W_T(u)=\frac{T^{-1}W_0(u/T)-W_0(Tu)}{1-T^{-1}},\qquad
 W_0(u)=2\sum_{j\ge1}e^{-2\pi uj^2}.
\]
This is the primitive-vector unfolding from the cited exact expansion. The odd shell weight associated by linearity to \(W_0\) is
\((6t/\pi)\sum_{k\ge1}[W_0(kt/2)-W_0(kt)]=K(t)\);
the \(4\mid q\) version has argument \(t/2\). Accounting for the outer factor \(t\), the actual exact weight is
\[
 V_T(t)=[K(t/T)-T^{-1}K(Tt)]/(1-T^{-1}).
\]
Consequently the shell identity is exact **before** summing over \(n\), for every \(T>1\). The range imposed on \(T\) in (1) is used only for a uniform endpoint approximation.

**Uniform endpoint estimates.** The Mellin transform of \(K\) on \(\Re z>0\) equals
\[
 \frac{12}{\pi^{2+z}}\Gamma(1+z)(1-2^{-1-z})\zeta(1+z)\zeta(2+2z).
\]
Moving contours gives \(K(t)=1+c\sqrt t+O_J(t^J)\) as \(t\downarrow0\), with differentiated estimates to every fixed order. The poles left of \(-1/2\) cancel by the elementary factor or the negative even zeta zeros. At infinity \(K\) and its scaled derivatives decay exponentially. In particular if \(w_L(x)=\sqrt x K(L/\sqrt x)=L H(x/L^2)\) for \(x>0\), extended flatly by zero for \(x\le0\), then
\[
 \sup_{0\le x\le N}|w_L'(x)|+\int_0^N|w_L''(x)|\,dx
 \ll_J L^{-1}(1+L/R)^{-J}
\]
uniformly also for \(L<1\). Indeed \(H',H''\) are flat at zero, and are \(O(u^{-1/2}),O(u^{-3/2})\) for \(u\ge1\). Twice discrete summation by parts therefore bounds the error in keeping the endpoint of each nontrivial additive frequency by the right side times \(|1-e(a/q)|^{-2}\). Since \(|G(a,q)|\le\sqrt{2q}\) and \(\sum_{0<a<q}|1-e(a/q)|^{-2}\ll q^2\), the errors for one \(q\ge2\) are bounded by \(O_J(q^{1/2} L^{-1}(1+L/R)^{-J})\). Use \(L=q/(T\lambda_q)\) and \(L=Tq/\lambda_q\) separately with their two coefficients. Summing and dividing by \(R\) gives \(O(T^{3/2}/\sqrt R)\).

For \(q=1\) it is important to combine both dilations before estimating. The \(\sqrt t\) terms cancel identically. If \(1\le n\le T^2\), boundedness of \(K\) and its expansion at small argument give
\[
 |V_T(1/\sqrt n)-1|\ll T^{-1/2} n^{-1/4}+T^{-1}.
\]
If \(n>T^2\), the combined expansion gives \(O_J(T^{J-1} n^{-J/2})\). For \(J>3\) summing the two bounds with factor \(\sqrt n\) costs \(O(T^2)\). The elementary power sum at the trivial frequency, and the origin, now prove (1). Finally \(|B_q(N)|\ll q^{-1/2}\log(2q)\) directly from the finite expression. Thus \(|S_N(L)|\ll\sqrt{L}\log(2L)\) for \(L\ge1\). The reflected \(S_N(R^{2/3})\) term of (1) contributes only \(O(\log(2R))\) at \(T=R^{1/3}\), proving (2).

Even at very large \(T\), the lower cutoff enters with coefficient \(T^{-1}\) while the upper one has coefficient near one. Consequently this exact symmetry does not provide a reduction to small denominators alone. The \(T=2\) special case gives the original cutoff \(V(t)\) after subtracting the dilates, consistent with its published-in-the-notebook formula.
