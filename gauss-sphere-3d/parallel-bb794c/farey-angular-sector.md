# A full-height angular sector by spacing reduced slopes

Use the ordinary-height transform, spherical integral, and $O(t/j)$ cost per occurrence from the all-fixed-angular-frequencies calculation. On dyadic ranges $h\asymp A,\ j\asymp V,\ 0<|k|\le P$ with $A,V,P$ polynomial in $t$, consider first every occurrence with $(k_1,k_2,h)=1$.

The retained conic relation $k=wc\bmod h,\ N(c)=-1\bmod h$ implies $(w,h)=1$ and fixes $c\bmod h$. The lift obeys $w^2+|k|^2=jh^2$. Thus
\[
 0<\sqrt j-\frac{|w|}{h}
   =\frac{|k|^2}{h^2(\sqrt j+|w|/h)}
   \ll \frac{P^2}{A^2\sqrt V}.
\]
Distinct reduced slopes $|w|/h$ with denominators in $[A,2A]$ are separated by at least $1/(4A^2)$. Per $j$ there are only $O(1+P^2/\sqrt V)$ possible signed pairs $(h,w)$. The zero numerator can occur only with $h=1$ here. At each pair there are at most $r_2(jh^2-w^2)\ll_\epsilon t^\epsilon$ vectors $k$, since their norm is positive. Hence the whole block in this unit layer costs
\[
 O_\epsilon(t^{1+\epsilon}[1+P^2/\sqrt V]).
\]
In particular all $|k|\le V^{1/4}$ are covered simultaneously for every height block. The restriction $P^2 A\le V$ from the elementary unrestricted-class count is unnecessary here. The same statement with $t^{O(\epsilon)}$ loss includes all $(k_1,k_2,h)\le t^\epsilon$: fixing this gcd recovers a reduced positive fraction with denominator $h/(k_1,k_2,h)$, and the multiplicity at most $t^\epsilon(k_1,k_2,h)$ is harmless. For a large gcd the same reduced slope can appear at many ordinary heights. The spacing argument does not discard these repetitions.

## Quadratic phase in a macroscopic cap

At a sharp radial boundary $r=\sqrt{t^2-J}$, in the range $h\asymp\sqrt t$, $V\le t^2$, $P^2\ll V$, and $|w|\asymp h\sqrt V$, the stationary spherical phase has the form
\[
 e(r\sqrt j)=e\!\left(r|w|/h+\frac{t|k|^2}{2h|w|}\right)\,a(k,w,h).
\]
Here $a$ and all of its scaled derivatives in $k/P,w/(h\sqrt V)$ and $h/\sqrt t$ are bounded. Taylor's remainder is $O(tP^4/(h^4V^{3/2}))=O(\sqrt V/t)$, and replacing $r$ by $t$ in the quadratic coefficient costs $O(P^2/(h^2\sqrt V))=O(\sqrt V/t)$. The rational coefficient of $|k|^2$ exposes a quadratic summation problem. For a fixed retained conic class $C$, the $k$'s lie in the affine system $k=wC\bmod h$, $k\cdot C=-w\bmod h^2$, of index $h^3$ when nonempty. These restrictions cannot be discarded in a quadratic exponential-sum bound.

## Why full aggregation at fixed nonsquare radial norm returns the original wave

The positive Gaussian line partition holds pointwise for every real positive definite Hermitian matrix. Apply it to a compact radial shell in the original three real coordinates on which the auxiliary smooth cutoff in the real marked value is identically one. This qualification matters because the cutoff used to apply Poisson in positive integer marked values need not be one at real $m<1$. By linearity of continuous Fourier transformation (or by Fubini, using positivity in the original variables), the sum of the marked transforms at a fixed original dual vector $\ell\in\mathbb Z^3$ equals the ordinary radial transform there. The ordinary-height lattices are rotated cubic lattices after division by $h$; the angular Fourier label $k=0$ corresponds to a vector whose length is $|w|/h$. An integer squared norm $j$ with rational square root is a square. Hence, at every nonsquare $j$, summing the *entire* marked contribution at that radial norm gives the full unmarked term of multiplicity $r_3(j)$. The positive-marked identity here uses each primitive Gaussian line; collecting finite unit orbits and the odd-height parity reduction preserves those grouped coefficients.

This gives a quantitative obstruction to separate absolute values in $j$. Take the difference of the two legal endpoint prefixes $J_1=2t-1$ and $J_2=4t-4$. The difference shell has radii $t-2$ and $t-1$. For every real point there and every Gaussian direction one has $m\ge h(t-|x|)\ge h\ge1$, so the auxiliary smooth cutoff is identically one. For $1\ll V\le cT^2$ and integral $T\le t\le 2T$, consider $j\asymp V$ satisfying $\{\sqrt j\}\in[1/4,3/4]$. On this set the mean over these $t$ of the absolute individual continuous Fourier transform of the unmarked shell at length $\sqrt j$ is $\gg T/j$. Indeed its leading term is
\[
 -\frac {t-1}{\pi j}\{\cos(2\pi(t-1)\sqrt j)-\cos(2\pi(t-2)\sqrt j)\},
\]
with error $O(1/j)$. The difference of cosines has mean square $\gg1$ by the finite geometric sum at $2\sqrt j$ and $\|2\sqrt j\|\gg1/\sqrt V$ (take $c$ sufficiently small). Since it is bounded, its absolute first mean is also $\gg1$. The classical $O(R^{3/2})$ sphere remainder shows that any interval of radii $[a+1/4,a+3/4]$ for sufficiently large integral $a$ contains $\gg a^2$ lattice points. Summing such complete intervals in the good dyadic range gives $\sum r_3(j)\gg V^{3/2}$. Thus the mean in $t$ of the sum of the absolute grouped nonsquare-$j$ terms is $\gg T\sqrt V$. The triangle inequality between the two prefixes shows that at least one of their sums of absolute grouped coefficients has this lower bound for some $t$. Cross-$j$ cancellation, or an angular subdivision which couples different $j$ before absolute values, is indispensable for controlling all growing angular frequencies.

## Dual multiplicity and large common divisors

For an occurrence set $g=(h,w)=(k_1,k_2,h)$, and write $h=gH,\ w=gM,\ k=gy$. Then $(H,M)=1$, $jH^2=M^2+N(y)$. In the ordinary-height dual cubic lattice formulation the exact multiplicity at this individual $w$ is, when $M\ne0$, the same local lift number as in the marked formula at trace zero and determinant $-j$:
\[
 \#\{c\bmod h:Mc=y\bmod H,\ N(c)=-1\bmod h,\
          N((y-Mc)/H)=j\bmod |w|\}.
\]
Indeed the dual lattice is the scaled primal lattice; equivalently choose a conic lift $C$ modulo $h^2$ with $N(C)=-1\bmod h^2$. Then the two exact tests for the occurrence are $k-wC=h b'$ and $C\cdot b'=0\bmod h$. These are the original trace-zero tests with signed marked value $w$. The original two-conic proof is algebraic and holds at negative determinant and at either sign of $M$.

Put $s(j)=\prod_p p^{\lfloor v_p(j)/2\rfloor}$. The multiplicity is
\[
 \ll_\epsilon h^\epsilon (g,s(j)).
\]
At $p^v\Vert g$ when $p\mid H$ the local count is the roots of $z^2=-j\bmod p^v$ and obeys $2p^{\min(v,\lfloor v_p(j)/2\rfloor)}$. At $p\nmid H$ put $p^e=(\Re y,\Im y,p^v)$. A nonzero count requires $p^e\mid M$, so $p^{2e}\mid j$. For $e=v$ the remaining conic has at most $2p^e$ points. For $e<v$ the count is either at most $p^e$ (split isotropic primitive case) or $p^e$ times a unit-rescaled root count of $-H^2j/p^{2e}\bmod p^{v-e}$, again at most $2p^{\min(v,\lfloor v_p(j)/2\rfloor)}$. This includes $w=0$ directly without the signed division by $M$: in this case $H=1$, $h=g$, and the tests are $N(c)=-1\bmod g$, $y\cdot c=0\bmod g$, to which the same local argument applies with $M=0$. In particular squarefree $j$ has only $O_\epsilon(h^\epsilon)$ multiplicity at every individual root, uniformly in $g$.

In a dyadic gcd block $g\asymp G$ one has $G\le P$. Fixing the reduced data $(H,M,y)$ fixes $j$, and the sum of multiplicities over all such $g$ is $\ll_\epsilon t^\epsilon G$ by divisor expansion of $(g,s(j))$. The reduced fractions $|M|/H$ at fixed $j$ are within $O(P^2/(A^2\sqrt V))$ of $\sqrt j$, and their spacing is $\gg G^2/A^2$. There are at most $O_\epsilon(t^\epsilon[1+P^2/(G^2\sqrt V)])$ reduced triples per $j$ since $N(y)=jH^2-M^2>0$ fixes a sum of two squares. Alternatively count $0<|y|\ll P/G$, $H\asymp A/G$. The admissible $M$ lie in $O_\epsilon(t^\epsilon)$ residue classes modulo $H^2$ since $(H,M)=1$ and $M^2=-N(y)\bmod H^2$, and each class contributes $O(1+\sqrt V/H)$ lifts. Thus the number of all occurrences in this gcd block, including multiplicity, is
\[
 \ll_\epsilon t^\epsilon\left[\min(VG,P^2A/G^2)+P^2\sqrt V/G\right].
\]
The entire angular contribution over all gcds follows by summing these positive counts times $t/V$:
\[
 \ll_\epsilon t^{1+\epsilon}\left[
 \frac{P^2}{\sqrt V}+\min\left(P,\frac{P^2A}{V},\left(\frac{P^2A}{V}\right)^{1/3}\right)\right].
\]
This improves the cost of a small radial norm relative to the ordinary height. It leaves a power-sized loss in the intermediate gcd regime when $P^2 A/V$ is appreciably larger than one.

## Subtracting the full repeated-gcd main term before the radial sum

A smooth $g$ block has a computable residue. Keep a fixed reduced triple $H,M,y$ with $M\ne0$ and put $h=gH,w=gM,k=gy$. The spherical direction $(y_1,y_2,-M)/(H\sqrt j)$ is independent of $g$. The coefficients $L(g)$ at that triple are the multiplicative trace-zero lifts above. The local Euler product of the all-gcd note applies directly with $n=j$:
\[
 Z(s)=\sum_{\substack{g\ge1\\g\ {\rm odd}}} L(g)g^{-s}
   =\frac{\zeta(s)L(s,\chi_{-j})}{\zeta(2s)}P(s).
\]
The deletion of the $2$-factor is absorbed in $P$. On $\Re s\ge1/2+\eta$, this finite correction is $O_{\eta,\epsilon}(t^\epsilon b_*^{1/2})$ for polynomial parameters, where $b_*=(y_1,y_2,M)$ has $b_*^2\mid j$, since $(H,M)=1$. Write $\chi_{-j}$ for the primitive character for $\mathbb Q(\sqrt{-j})$. All angular, height and $g$ cutoffs in this paragraph are smooth dyadic symbols; the original determinant endpoint stays sharp.

Before taking any absolute value, introduce the Mellin transform in $x=g/G$ of the full smooth $g$ weight. This includes the physical weight $\mathcal W(xGH(t+\sqrt{t^2-d}\,\sigma_3)/\sqrt d)$ and the physical marked-value localizer. Shifting to $\Re s=1/2+\eta$ subtracts the explicit angular main amplitude
\[
 G\,\operatorname{Res}_{s=1} Z(s)\int_0^\infty
       [\hbox{full smooth }g\hbox{ weight at }g=Gx]\,dx .
\]
On the remaining line the archimedean angular/determinant integral for each reduced tuple is $O_N((t/V)(1+|\Im s|)^{-N})$ uniformly, before multiplication by $G^s Z(s)$. Indeed the Mellin amplitude has the original cap and determinant derivative bounds uniformly for $x$ on fixed compact support, and repeated integration by parts in $\log x$ preserves those bounds. Thus the same spherical stationary estimate applies. At large real moments the finite local corrections and the zeta ratio have at worst polynomial vertical growth.

For fixed $\Re s=1/2+\eta$ the real quadratic mean value estimate gives
\[
 \sum_{j\asymp V}s(j)|L(s,\chi_{-j})|^2
        \ll_\epsilon (1+|\Im s|)^C V^{1+\epsilon}.
\]
To see this write $j=Dq^2$ with $D$ squarefree, so $s(j)=q$. The primitive character depends on $D$ only, with conductor $D$ or $4D$. The standard quadratic-family second moment in $D\ll V/q^2$ costs $O_\epsilon((1+|\Im s|)^C(V/q^2)^{1+\epsilon})$, and $\sum q^{-1}$ is harmless. One can use the quadratic large sieve and the smooth functional equation for this second moment, or the quadratic fourth-moment estimate of Heath-Brown by Cauchy–Schwarz.

For $P^2\le\sqrt V$ the number $n_j$ of reduced tuples in the gcd dyad is $\ll_\epsilon t^\epsilon$ for each $j$, by Farey spacing. The earlier count also gives
\[
 \sum_j n_j \ll_\epsilon t^\epsilon
 \min(V,\ P^2 A/G^3+P^2\sqrt V/G^2).
\]
Apply Cauchy–Schwarz to the reduced $j$ sum on the shifted contour, using the displayed quadratic second moment and $b_*\le s(j)$. The total remainder after subtracting all the explicit residues, with $X=P^2 A/V$, is at most
\[
 t^{1+\epsilon}\min(\sqrt G,\sqrt X/G+G^{-1/2})
\]
in this gcd dyad. On summing $G\le P$, it is at most $t^{1+\epsilon}[1+\min(\sqrt P,X^{1/6})]$. This estimate concerns the residue-subtracted block with nonzero $w$ and smooth angular cutoffs; the residues are part of the original problem. It compares with the unseparated loss $1+\min(P,X^{1/3})$ for $P^2\le\sqrt V$.
