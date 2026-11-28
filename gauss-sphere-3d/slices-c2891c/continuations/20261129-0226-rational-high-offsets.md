# No stationary rational alias for high frequencies of a rationally shifted radius

Use \(P_d(R,A)\) and its Dirichlet-GRH smooth approximation in [the elementary Fourier proof](../56-short-offset-pointwise.md). Suppose \(R=j+b/k\), with \(j,b,k\) integers, \(k\ge1\). Let \(A\le C_0 R\) and use a fixed positive compact \(a/A\) dyad. For a sufficiently small constant \(c>0\) depending only on this support, every \(D\ge1\) with
\[
                k R D^3\le c A^2
\]
satisfies
\[
       \sum_{D\le |d|\le 2D}|P_d(R,A)|\ll_{\epsilon,C_0}R^\epsilon .
\]
The range and constants are explicit in the denominator \(k\). At integral radii and \(A\asymp R\) this includes all \(|d|\ll R^{1/3}\) after summing dyads. This is an estimate of the actual near-square packet for each permitted radius.

Take a smooth modulus cutoff \(K=D^2\); bounded small \(D\) is also immediate from the divisor bound. The normalized error at each \(d\) is \(O_\epsilon(R^\epsilon/D)\). The required \(K\le A\) follows from the hypothesis and \(A\le C_0 R\), after harmless adjustment for bounded sizes. For each retained \(q\le2D^2\), expand \(A_q(a^2+d)\) in its periodic Fourier series, then apply ordinary Poisson summation to each additive term. Collect all resulting slopes \(m/q\), \(m\in\mathbb Z\), with their normalized Fourier coefficients \(\widehat C_q(\pm m)\). Their signs depend only on convention. On the support in \(a\)
\[
 \left|R\,a/\sqrt{a^2+d}-R\right|\asymp R|d|/A^2,\qquad
 q \left|R\,a/\sqrt{a^2+d}-R\right|<1/(2k).
\]
All distinct rational slopes with \(m\ne qR\) obey \(|qR-m|\ge1/k\). Thus their phase derivative never vanishes, and its lower bound is at least \(|qR-m|/(2q)\). Repeated integration by parts in \(a/A\) gives the normalized integral \(O_L((1+(A/q)|qR-m|)^{-L})\). Indeed every scaled derivative of order two or larger is \(O(RD/A)\), dominated by the scaled lower bound on the first derivative here. For denominator \(k\) fixed or bounded by a fixed small power so that \(A/(qk)\) is a power of \(R\), the nonzero slope gaps give arbitrary power decay. More generally the hypothesis gives
\[
  A/(qk)\gg RD/A\gg_{C_0}D.
\]
In particular \(A/q\) is bounded below by a positive constant and \(A/(qk)\gg D\). Summing the preceding integral bounds over \(m\ne qR\) costs \(O_L((1+D)^{-L+2})\), uniformly, by splitting off the closest integers and using unit spacing for the rest.

If \(m=qR\) is integral, the phase itself is \(R(\sqrt{a^2+d}-a)\) up to a constant. Its derivative has a fixed sign and scaled size \(RD/A\gg D\), so this term likewise costs \(O_L((1+D)^{-L})\). Uniformity of all weights follows from \(q\ll A\) and the smooth shell cutoff. Finally
\[
 \sum_{q\le2D^2}\sup_m|\widehat C_q(m)|
 \le\sum_{q\le2D^2}\sup_a|A_q(a^2+d)|
 \ll_\epsilon R^\epsilon ,
\]
using the elementary \(q=q_1q_2\) bound \(q^\epsilon q_1^{-1}q_2^{-1/2}\) for the squarefree and powerful parts. This controls the sum of all retained modes, including the central one. Summing the truncated coefficient errors over \(O(D)\) offsets proves the displayed result.

In combination with [the exponent-pair strip](20261129-0221-near-square-all-interior-dyads.md), every fixed rational affine grid \(R=j+b/k\) has a positive-power admissible near-square width in all dyads \(R^\eta\le A\le C_0R\) for each fixed \(\eta>0\). For example use the preceding interior result up to \(A=R^{3/4}\) and the present criterion above it. For an arbitrary real shift an \(m\ne qR\) can lie inside the derivative range at any prescribed scale. In that case the stationary phase is governed by \(\sqrt{|d|\cdot|R^2-(m/q)^2|}\), and the above nonstationary argument cannot cover it.
