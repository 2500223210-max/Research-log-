# The genuine inert weight for a factorable squarefree trace modulus

Let $0<\delta\le1/100$, let $k=uv$ be odd and squarefree and suppose $k^\delta\le u\le k^{0.44}$. At each $p\mid k$ take arbitrary $a_p$ and nonzero $d_p$ modulo $p$, and write
$$
 K(b)=\prod_{p\mid k} e_p(a_pb)\operatorname{Kl}_2(d_pb^2;p).
$$
For $k^{1-\delta/20}\le B\le k^{1+\delta/20}$, the coefficient $c(b)$ calculated in [the exact Euler factorization](30-inert-coefficients.md) satisfies
$$
 \sum_b c(b)K(b)W(b/B)\ll_{\delta,W} Bk^{-\eta(\delta)}
$$
for some $\eta(\delta)>0$. The estimate is unconditional for this finite sum. A periodic auxiliary weight of coprime modulus $D$ costs at most a fixed power of $D$. Constants are uniform in $a_p,d_p$. The argument combines short shifts by a factor of the modulus and translated local correlations. The modulus can have arbitrarily many small prime factors.

## The local complete correlation

Write $K_p(x)=e_p(a_px)\operatorname{Kl}_2(d_px^2;p)$ and $G_p(x)=K_p(r x)\overline{K_p(s x)}$. Suppose $p\nmid rs(r-s)(r+s)h$. For each nonzero shift $\Delta\bmod p$ (in our application $\Delta=uh$ at $p\mid v$), and every additive character,
$$
 \left|\sum_{x\bmod p}G_p(x+\Delta)\overline{G_p(x)}e_p(jx)\right|\le C\sqrt p .
$$
Here are the geometric hypotheses. The pullback of the rank-two Kloosterman sheaf by $x\mapsto d_px^2$ retains connected monodromy $\mathrm{SL}_2$. Up to a tame common twist its wild characters at infinity have slopes represented by $+2\sqrt{d_p}\,x$ and $-2\sqrt{d_p}\,x$ over the algebraic closure. Its tame unipotent local monodromy at zero is nontrivial. See [Katz, Chapters 10–11](https://web.math.princeton.edu/~nmk/Katz-GKM.pdf) and [Fu–Wan, Theorem 1.1](https://arxiv.org/abs/0812.4994). The unordered differences of the wild characters are invariant under an arbitrary rank-one twist. Consequently the two dilates at $r,s$ cannot be projectively isomorphic unless $r=\pm s\bmod p$. The Goursat criterion for the two connected $\mathrm{SL}_2$ factors gives independent projective monodromy and hence geometric irreducibility of the rank-four tensor giving $G_p$. The unipotent monodromy of that tensor at 0 is non-scalar: the tensor of two nontrivial unipotent Jordan blocks is non-scalar. The sole finite singularity is 0. Translation by $\Delta$ changes that singularity to $-\Delta$. By irreducibility the translated and original sheaves admit no isomorphism after an additive twist, which is lisse at finite points. The complete correlation therefore has no invariant factor. Deligne's bound and uniform conductor bounds give the displayed estimate. The multiplicative dilation and linear additive twists used here preserve bounded complexity; values at the finitely many singular points affect the estimate by $O(1)$. At the other primes the trivial estimate is $Cp$.

## Differencing and the exceptional tuples

Let $MN$ lie between $k^{1-\delta/8}$ and $k^{1+\delta/8}$, with $M,N\ge k^{0.16}$, $N\ge M$. Take divisor-bounded coefficients on dyadic intervals. Cauchy in $n$ eliminates the $n$ coefficients and produces the correlations in $n$ of $K(rn)\overline{K(sn)}$ for $r,s\asymp M$. Their $u$-parts are bounded by $k^\epsilon$ and periodic mod $u$. Average the original sum over shifts $uh$, $1\le h\le H=\lfloor k^{\delta/8}\rfloor$, translating the support along with the summand. Then $uH<N/2$ for large $k$. Cauchy removes the common periodic factor before the square is expanded. Dividing by $N^2$, the squared normalized correlation is bounded up to $k^\epsilon$ by
$$
 H^{-1}+\frac1H\sum_{1\le h\le H}\frac1N
 \left|\sum_{n\in I_h}G_v(n+uh)\overline{G_v(n)}\right| ,
$$
where $G_v=\prod_{p\mid v}G_p$ and the intervals have length at most $O(N)$. This familiar shift inequality also follows by writing the sum as $H^{-1}\sum_n G_u(n)\sum_{h=1}^H G_v(n+uh)1_I(n+uh)$. The factor $|G_u|^2$ was discarded before expanding the absolute square. The support of the outer sum has length $O(N)$.

For a tuple $(r,s,h)$ let $g=(v,r s(r-s)(r+s)h)$. CRT and the local estimate, followed by interval completion at modulus $v$, bound the inner sum by
$$
 k^\epsilon(1+N/v)\sqrt{vg}.
$$
For a generic tuple $g\le k^{\delta/4}$ this is $O_\epsilon(N k^{-\delta/4+\epsilon})$: indeed $v\le k^{1-\delta}$, $N\ge k^{1/2-\delta/16}$ and $v\ge k^{0.56}$. The relative proportion of exceptional tuples is
$$
 \ll k^\epsilon(k^{-\delta/20}+M^{-1}+H^{-1}).
$$
To see it, assign each prime of $g$ to one of $r,s,r-s,r+s,h$ that it divides. One of the five divisors exceeds $k^{\delta/20}$. For each fixed divisor of $v$, its incidence proportion for one linear form in question is $O(1/d+1/M+1/H)$. The divisor bound sums over the choices; it covers $r=s$ as well. Apply the trivial correlation estimate on these tuples. Two Cauchy inequalities or the concavity of the square root after averaging now give a fixed power saving for the normalized bilinear sum. Smooth product envelopes can be separated by Mellin inversion.

## Recovering the actual coefficients

Use $c={\bf1}_{\rm odd}*(\mu\chi_{-4})*g_0$ from note 30. Cut the $g_0$ variable at $k^{\delta/20}$; the weighted absolute tail is $O(B^{1+\epsilon}k^{-\delta/40})$ by $\sum |g_0(a)|a^{-1/2}<\infty$. For the other terms use the finite Heath–Brown identity for $1/L(s,\chi_{-4})$ with ten factors, as in [the prime-modulus proof](32-prime-critical-weight.md). No Möbius variable has length above $k^{0.11}$. If a free variable has length $L>k^{0.55}$, fix the rest, whose product is $m$. Put $d=(m,k)$. At $p\mid d$ the trace is the constant $-p^{-1/2}$. At the other primes the complete additive Fourier transforms are $O(\sqrt p)$ by geometric irreducibility. Completion on an interval, including the fixed mod-4 weights, costs
$$
 \ll k^\epsilon d^{-1/2}(1+L/(k/d))\sqrt{k/d}
 \ll k^\epsilon(\sqrt k+L/\sqrt k).
$$
This saves a fixed power in this long range. Otherwise assemble factors up to the first product of length at least $k^{0.17}$. Its length is at most $k^{0.73}$ with room for dyadic constants; the complement exceeds $k^{0.16}$. Their combined length belongs to the required $k^{1\pm\delta/8}$ range. After separating smooth weights the bilinear bound applies. A fixed multiplier from the $g_0$ variable can be nonunit: its prime factors in $k$ cost no increase in the exceptional-tuple argument if they divide $v$. Indeed that multiplier is $\le k^{\delta/20}$ and can be inserted into the bad gcd test by reducing the generic cutoff for the five forms from $\delta/4$ to $\delta/5$. The same inequality $g\le k^{\delta/4}$ then holds outside an exceptional fraction with a slightly smaller positive saving. This proves the assertion.

The elementary local identity in note 30 extends to $b=0\bmod p$ at nonzero Fourier frequency: both sides equal $-p^{-1/2}$. Frequencies divisible by $p$, prime powers in the modulus, and non-coprime supplementary periods need their own reduction before applying this result to a full class-number packet. This is a finite coefficient estimate; it does not by itself bound the sharp sphere discrepancy.
