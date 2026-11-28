# A uniform real-shift conditional exponent of 1/18

For $0\le\tau\le1$, uniformly even if the common shift varies with the sample scale $R$, under Dirichlet GRH we have
\[
 \left(\frac1R\sum_{R\le j\le2R}|D(j+\tau)/(j+\tau)|^2\right)^{1/2}
 \ll_\epsilon R^{1/18+\epsilon}.
\]
This proof uses the unrestricted quadratic completion estimate from integer-radius-rms.md, rather than rational approximation of the shift. The low-frequency half of the proof is unconditional.

Write $H=R/M$ for $\sqrt R\le M\le R$ and use the unconditional rational truncation at a freely chosen $1\le Y\le M$ before scalar Poisson. Formula (4) of integer-radius-rms-unconditional.md, the mean-square error $O(1/Y)$, and the $O(R^\epsilon)$ supremum imply
\[
 \|\text{residual}\|_R\ll_\epsilon R^\epsilon(1+M/\sqrt{RY})
\]
uniformly in real $\tau$. Each dyadic original denominator block $q\asymp P\ll Y$ of the retained part becomes, by the exact scalar transform in integer-radius-rms-target.md, a quadratic polynomial at $s=j+\tau$, with reduced frequencies $h/d$ (bounded multiplicity), $d\asymp N=HP$, $h\asymp P$, and smooth amplitude $O(HN^{-3/2})$. Its total absolute coefficient size per denominator is therefore $O(N^{-1/2})$. Smooth temporal separation as in the target note makes these coefficients fixed, with the separating Fourier amplitudes integrable. In the square, the reduced denominator $d_*$ of the frequency difference for two denominators $d,e\asymp N$ obeys $de/(d,e)^2\le d_*\le de$. Complete quadratic averaging has size $O(d_*^{-1/2}(1+d_*/R))$ uniformly in the accompanying real linear modulation; here it is $2\tau$ times the difference. Thus its dyadic squared norm is 
\[
 \ll_\epsilon R^\epsilon(1+N^2/R)
\]
by $\sum_{d,e\asymp N}(d,e)/(de)\ll\log^3(2N)$. No denominator restriction on $\tau$ is needed. The resulting original-band estimate is
\[
 \|F_M\|_R\ll_\epsilon R^\epsilon(1+HY/\sqrt R+M/\sqrt{RY})
 \ll_\epsilon R^\epsilon\left(1+(M^2/R)^{1/6}\right),
\]
on taking $Y=(M^2/R)^{2/3}$. This estimate is unconditional and covers every real shift.

On the other side of the transform, the GRH pointwise singular-series truncation on $n\asymp R^2$ gives the earlier uniform bound $R^\epsilon(1+R^{1/2}M^{-2/3})$, by (6) of integer-radius-rms.md. The two powers agree at $M=R^{2/3}$, where each is $R^{1/18}$. Low bands $M\le\sqrt R$, the rapidly decaying bands beyond $R$, and the two sharp-ball inequalities are unchanged.
