# Completing the offset variable at arbitrary real radii

Here \(R\ge2,\ J\) is a nearest integer to \(R,\ \tau=R-J\), \(a\asymp A,\ |d|\asymp D\le cA\), and \(1\le A\le R\). Only positive \(d\) is written; smooth dyads of negative \(d\) work identically. Give the packet a smooth weight in \((a/A,d/D)\), supported in a fixed positive box, with bounded normalized derivatives. If \(RD^2/A^3\lesssim1\), Taylor’s formula gives
\[
 e(R\sqrt{a^2+d})=e(\tau a)e(Jd/(2a))\,W_{R}(a/A,d/D),
\]
where \(W_R\) has bounded derivatives of every fixed order. The term \(\tau d/(2a)\) also belongs to the symbol. This is an exact factorization with a smooth phase remainder, with no additive Taylor-error estimate.

Insert the smoothed [rational shell expansion](../working/circle-method.md) of \(r_3(a^2+d)/(2\pi\sqrt{a^2+d})\) into the normalized wave \(A^{-1}\sum_{a,d}\). Its coefficients at odd \(q\) or \(4\mid q\) are \(q^{-3}G(b,q)^3 e(-b(a^2+d)/q)\) for reduced \(b\bmod q\). The radial cutoff and the other amplitudes have uniform symbol bounds on any \(q\ll A\) dyad. Poisson in \(d\bmod q\), equivalently Poisson on each scalar exponential, gives integers \(m\equiv b\bmod q\), \((m,q)=1\), with rapid weights on
\[
  \left|\frac{J}{2a}-\frac m q\right|\lesssim D^{-1}.
\]
The normalization of each term is bounded by \(O(D/(Aq^{3/2}))\) times a rapidly decreasing function of \(D|Jq-2am|/(Aq)\). Its phase outside the Fourier transform of the smooth envelope is exactly
\[
 e(\tau a-a^2m/q)
  = e\!\left((\tau-J/2)a+\frac{a k}{2q}\right),\qquad k=Jq-2am .
\]

All exact residues \(k=0\), summed over \(q,a\), contribute \(O_\epsilon(R^\epsilon D/A)\). For \(J>0\), reduction of the fraction \(J/(2a)=m/q\) gives \(2a=qg\) with \(g\mid J\). Hence for each \(q\), at most \(d(J)\) choices of \(a\), each with a unique \(m\), and \(\sum_{q\ge1}q^{-3/2}<\infty\). This includes the trivial modulus. For a fixed nonzero \(|k|\le C A q/D\), \(2am=Jq-k\) again gives at most \(R^\epsilon\) choices in the polynomial ranges at hand, if the right side is nonzero. In the separated part \(k=Jq\) with \(m=0\), only \(q=1\) can occur, by coprimality; treat this zero mode directly as below. On summing all the other residues the cost of a dyad \(q\asymp Q\) is
\[
 \ll_\epsilon R^\epsilon\left(\frac{D}{A\sqrt Q}+\sqrt Q\right).
\]
For the polynomially many dyadic enlargements of the frequency window, choose the decay order larger than the fixed divisor loss. Beyond the polynomial range use the absolute Fourier decay. For \(q=1,m=0\), the original integral is \(O_J(D(1+DR/A)^{-J})\) after summing \(a\) with the normalization, hence \(O(1)\). This justifies the same bound for that block.

For all moduli above a smooth cutoff \(K\le A\), Dirichlet GRH gives \(O_\epsilon(R^\epsilon D/\sqrt K)\) in the normalized packet by the pointwise coefficient truncation, as detailed in [the one-axis calculation](56-short-offset-pointwise.md). Taking \(K=D\) shows that the full signed two-variable small-curvature packet is \(O_\epsilon(R^\epsilon\sqrt D)\). This remains a power loss for growing \(D\). On its nonzero residues the alternative exact representation
\[
 \frac{ak}{2q}=\frac{Jk}{4m}-\frac{k^2}{4mq}\qquad(m\ne0)
\]
displays the extra oscillation lost in the divisor count. For \(m\asymp Rq/A\) and \(|k|\asymp Aq/D\) its last term has size \(A^3/(RD^2)\), reciprocal to the Taylor-curvature parameter. These statements hold also with arbitrary signs between the two dyads of positive and negative offset; independent signs for each \(d\) would destroy the smoothness used by its Poisson formula.
