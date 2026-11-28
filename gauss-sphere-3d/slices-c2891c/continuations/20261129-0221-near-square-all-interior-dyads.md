# A positive-power near-square band in each interior dual dyad

This extends the [elementary Wiener norm argument](../56-short-offset-pointwise.md) at smaller \(a\). Let \(R\) be any real physical radius, \(A=R^u\) the length of the dual \(a\) dyad and \(1\le|d|\le D=R^v\). Use the normalization \(P_d\) in that note. Assume Dirichlet GRH. For every fixed \(\eta\in(0,1/2)\), there exists \(v_\eta>0\) such that, uniformly in
\[
 R^\eta\le A\le R^{1-\eta},\qquad
 \sum_{1\le|d|\le R^{v_\eta}}|P_d(R,A)|\ll_{\epsilon,\eta}R^\epsilon .
\]
The \(P_d\) are the *actual* three-square coefficients and this conclusion applies at each \(R\). The width can be small near the lower end. For example \(A=R^{3/10}\) permits \(D=R^{1/65}\).

**Covering the smaller \(A\).** For \(u\le 9/20\), \(F=R|d|/A\) satisfies \(F/A\ge R^{1/10}\). Subtract the integer linear phase \(\lfloor R\rceil a\), and combine its remaining linear part with each additive Fourier character of \(A_q(a^2+d)\), reducing the linear coefficient modulo 1. On scaling \(a=Az\), the phase is of the form
\[
 \frac{Rd}{2A}z^{-1}+O_{C^k}\big(F |d|/A^2 + A\big),
\]
uniformly for each fixed \(k\). If \(D\le A\), this is a small smooth perturbation of a nonzero multiple of the monomial \(z^{-1}\), on a fixed compact positive interval. The ordinary classical exponent pair obtained by \(j\) applications of the \(A\)-process to \((1/2,1/2)\) is
\[
 (\kappa_j,\lambda_j)=
 \left((2^{j+2}-2)^{-1},\;1-(j+1)/(2^{j+2}-2)\right).
\]
For the finite-order derivative formulation and stability of exponent pairs see [the exponent-pair reference](https://teorth.github.io/expdb/blueprint/exponent-pairs-chapter.html). Only a fixed number of classical iterations is used here. The relative scalar exponential sum is
\(O_\epsilon(R^\epsilon g)\), where \(g=(F/A)^{\kappa_j}A^{\lambda_j-1}\). Any standard first-derivative remainder \(1/F\) is absorbed in this range. Inserting the Fourier norm at modulus cutoff \(K\) gives \(O_\epsilon(R^\epsilon(\sqrt K\,g+K^{-1/2}))\). If \(g\le1\), the choice \(K=1/g\le A\) yields \(O_\epsilon(R^\epsilon\sqrt g)\). Hence for the whole range \(1\le|d|\le D\) the sufficient test is
\[
 v\le\frac{(j+3)u-1}{2^{j+3}-3}.
\]
For each fixed \(\eta\le u\le9/20\), choose any fixed integer \(j\ge0\) with \((j+3)\eta>1\). This gives a strictly positive uniform width throughout that range. At \(u=3/10\), \(j=1\) gives the stated numerical example.

**Covering the remainder.** For \(9/20\le u\le1-\eta\), split each offset dyad at \(F=A\). In \(F\ge A\) use the elementary second derivative estimate \((\sqrt F/A)^{1/2}\), whose absolute sum meets the target when \(5v\le3u-1\). In \(F\le A\), the bound \(F^{-1/4}\) suffices when \(3v\le1-u\). Both inequalities hold for all these \(u\) when \(v\le\min(7/100,\eta/3)\). Decrease \(v\) further to satisfy \(F\le A^2\) where required (automatically if \(v\le 3u-1\)), the preceding smaller-\(A\) condition when that interval is nonempty, and \(D\le A\). Summing the smooth dyads costs at most a logarithm. Exact square frequencies \(d=0\), the remaining larger offsets in each dyad, and transition dyads adjacent to the two endpoints in \(u\) are separate. The estimate of this positive-power strip does not settle the pointwise sphere problem.
