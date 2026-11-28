# A mean square estimate for all sharp height-one endpoints

Use the notation and assumptions of the height-one main term and sharp interval notes. Let $E(t,J)$ denote the exact marked height-one contribution at the sharp cutoff $0<d\le J$, minus their displayed integral main term. For sufficiently large integral $t$ and $1\le D\le 2t$,
\[
 \left(\frac1D\sum_{\substack{J\in\mathbb Z\\D\le J\le2D}}|E(t,J)|^2\right)^{1/2}
       \ll_\epsilon t^\epsilon\sqrt{tD}.
\]
The corresponding continuous mean square over real $J$ holds as well. Thus the complete family has the desired error scale in mean square through the macroscopic endpoint range, including its sharp boundary. This is compatible with the pointwise bound $t^{1/3+\epsilon}D^{5/6}$.

### The radial mean-square lemma

For an odd modulus $l$ and the periodic lift weight $L_l$ with any fixed right hand side, put
\[
 B_l(r)=\sum_{|y|<r}L_l(y)-\pi r^2\eta(l).
\]
Open disks can be replaced by closed ones for radial Lebesgue means. Let $1\le S,l\le t^{C}$ and let $I\subset[S,2S]$ have length $A\le S$, with $A^{-1}\le t^{C}$ whenever it is used below. Then
\[
 \left(A^{-1}\int_I |B_l(r)|^2dr\right)^{1/2}
 \ll_{C,\epsilon} t^\epsilon
    \left[l+\sqrt{Sl}\left(1+\sqrt{l/A}\right)\right].
\]
Intervals comparable to $[S,2S]$ may be translated by $O(S)$ inside a fixed positive dyadic dilation.

Smooth the disk spatially by a radial unit-mass kernel of radius $t^{-B}$, with $B$ a sufficiently large constant depending on $C$. Except when $r$ lies within $t^{-B}$ of a square root of an integer this leaves the lattice count unchanged. There are only polynomially many such radii here, and both the smoothed count and the original are polynomially bounded, uniformly in the right hand side since $L_l(y)\le l^{1+\epsilon}$. Thus this replacement costs $O(t^{-10})$ in the claimed mean. Its Fourier factor truncates the lattice frequencies at a polynomial cost in $t$, with a negligible tail by taking sufficient decay.

The nonzero Fourier term at $k$ is $\widehat L_l(k)\,r l\,J_1(2\pi r|k|/l)/|k|$ times the mollifier transform. Decompose by $b=(k_1,k_2,l)$, write $k=bj$, and put $n=|j|^2$. Here $|\widehat L_l(k)|\ll_\epsilon l^\epsilon b/l$. For arguments $\ll1$, use the bound $J_1(x)\ll x$ and count $|j|\ll l/(bS)$. For nonempty such ranges their total is $O_\epsilon(t^\epsilon l/b)$ at fixed $b$. For arguments $\gg1$, use the two Bessel symbols $J_1(x)=x^{-1/2}\sum_{\pm}a_\pm(x)\exp(\pm ix)$, with each logarithmic derivative of $a_\pm$ bounded on $x\gg1$. At fixed $b$ the prefactor is $O_\epsilon(t^\epsilon\sqrt{Sl}\,b^{-1/2})$. On $n\asymp N$ the coefficients after grouping $j$ are $O_\epsilon(N^{-3/4+\epsilon})$ since $r_2(n)\ll_\epsilon n^\epsilon$. The frequencies $b\sqrt n/l$ have spacing $\gg b/(l\sqrt N)$. Thus the continuous large sieve bounds the square of the normalized $L^2(I)$ norm on this block, after removing the prefactor, by
\[
 \ll_\epsilon (1+l\sqrt N/(bA))N^{-1/2+\epsilon}.
\]
This large sieve follows by majorizing the interval with a smooth bump: its Gram matrix entries are $O((1+A|\omega_i-\omega_j|)^{-2})$, so every row sum is bounded by $O(1+1/(A\Delta))$ at spacing $\Delta$. Dependence of the remaining Bessel amplitude on $r$ is harmless: freeze at the left endpoint and integrate its derivative, which costs $O(1/S)$ on an interval $A\le S$. Smoothly split the small and large argument ranges. Summing dyadic $N$ and $b\mid l$ proves the lemma.

### Application to every $g,M$

Put $n_0=2tM-M^2$. Define $B(d)=B_l(\sqrt{n_0-d})$ for $d<n_0$ and $B(d)=0$ otherwise. For $d\asymp D$ one has $r\ll R_M=\sqrt{2tM}$ wherever $B(d)$ is nonzero. Divide $r\ge1$ dyadically into $r\asymp S$. The admissible portion is in an interval of length $O(A)$ with $A=\min(S,D/S)$. If the portion is shorter than $A$, enlarge it before applying the positive square integral. The Jacobian of $d=n_0-r^2$ gives a relative mass factor $O(SA/D)$. Since this factor is $O(1)$, the lemma gives, after summing dyadic radii,
\[
 \left(D^{-1}\int_{D}^{2D}|B(d)|^2\,dd\right)^{1/2}
 \ll_\epsilon t^\epsilon
   \left[l+\sqrt{R_M l}+R_M l/\sqrt D\right].
\]
The region $r<1$ is bounded directly by $O_\epsilon(l^{1+\epsilon})$. The same estimates apply to $g=2l$ with weight $2L_l$; for $4\mid g$ all contributions vanish. Domains with $n_0\le0$ are absent.

For $F(d)=W(gM/\sqrt d)$, Stieltjes integration gives the exact individual discrepancy (lattice contribution minus its actual zero spatial frequency)
\[
 -F(J)B(J)+\int_0^J F'(d) B(d)\,dd.
\]
Indeed $B$ uses the **open** disk so is right-continuous as a function of $d$. The boundary term at zero vanishes since $F(0)=0$. The initial inequality $d\le J$ is thereby respected even at an atom. Both $F(d)$ and $|dF'(d)|$ are $O_N((1+gM/\sqrt d)^{-N})$. On a block $d\asymp D$ apply the last mean-square estimate to the boundary term. The integral on this block or any of its initial subintervals has the same bound by Cauchy–Schwarz and the derivative estimate. Sum $g$ using $\sum_{g\ge1}g^e(1+g/G)^{-N}\ll_{e,N}G^{e+1}$ with $G=\sqrt D/M$, also for $G<1$. Large polynomial tails in $g$ are negligible by decay, while $M<2t$. The costs of the three terms above are, respectively,
\[
 \ll_\epsilon t^\epsilon\left(
 D\sum M^{-2}
 + t^{1/4}D^{3/4}\sum M^{-5/4}
 + t^{1/2}D^{1/2}\sum M^{-3/2}\right)
 \ll_\epsilon t^\epsilon\sqrt{tD}
\]
for $D\le 4t+1$. Dyadically sum the bounds for the integral from zero up to $J$. On $d<1$ the derivative decays arbitrarily fast in $gM/\sqrt d$; for instance use the radial estimate for an interval of $d$-length one and Cauchy–Schwarz on $(0,1)$, which gives $O_\epsilon(t^{1/2+\epsilon})$ after the same summations. The Mellin calculation of the height-one main-term note replaces the actual zero frequency by the displayed main term with accumulated error $O_\epsilon(t^\epsilon(D+1))$, acceptable on every such block.

Finally the marked contribution at an integer $J$ is constant as a function of the real cutoff on $[J,J+1)$. The integral main term changes by $O(\sqrt D\log(2t))$ there, including across a jump in its integrand. Integrate over those unit intervals to get the asserted discrete estimate. The preceding real-variable proof allows an upper limit $4t+1$; the Mellin exclusions $M=1,2$ still cover this endpoint for sufficiently large $t$.

### All odd reduced heights

The full periodic bound in the companion all-height Fourier calculation is
$|\widehat F(k)|\ll_\epsilon (2Hg)^\epsilon(k_1,k_2,q)/(Hq)$ with $q=H^2g$, including all common prime powers. The even $g$ case is twice its odd counterpart. Thus the preceding radial lemma at period $q$ comes with an external $1/H$. Here an interval of determinant length $D$ has length $H^2D$ in squared radius, and the radius bound becomes $R_M=\sqrt{2tHM}$. The resulting individual three terms are $Hg,\sqrt{R_Mg},R_Mg/\sqrt D$. With the same unrestricted $g,M$ sums one obtains
\[
 \|\mathcal C_H(t,\cdot)-B_H(t,\cdot)\|_{L^2([D,2D],dJ/D)}
 \ll_\epsilon (Ht)^\epsilon
 [HD+(tH)^{1/4}D^{3/4}+\sqrt{tHD}].
\]
Restricting $(H,M)=1$ when applying upper bounds only decreases the right side. Large $g$ have rapid tails, and $M<2tH$ on the support. This holds for polynomially bounded odd $H$. For discrete $J$ the variation of $B_H$ in a unit interval is $O_\epsilon(t^\epsilon\sqrt D)$, uniformly in $H$, by $H^2\eta_H(g)\ll_\epsilon (Ht)^\epsilon$ on the effective support and $\sum_{g,M}(1+gM/\sqrt D)^{-N}\ll\sqrt D\log(2D)$. The same bound therefore holds on integer endpoints. Minkowski yields $O_\epsilon((Bt)^\epsilon[DB^2+\sqrt{tD}B^{3/2}])$ for the total through $H\le B$. At $D=t^{2/3}$ it allows all $H\le t^{1/9}$ at target scale in mean square.
