# Divisor-supported near resonances in the full reciprocal wave

For an integer trace endpoint $x=t^2-d$ with $t$ sufficiently large and $0\le d\le4t+1$, take the reciprocal packets of the numerator-reciprocity note. On a denominator interval $q\asymp Q$, the numerator support is $a\asymp Q/H$ with $a\ge1$, $1\le H\le t$. The complete unsigned numerator weight for each $q$ is $O(Q^{-1/2})$, since the Gauss factor is bounded and $\sum_{a\asymp Q/H}a^{-1}=O(1)$. Smooth numerator or product cutoffs bounded by a fixed constant preserve this estimate. Assume $Q$ is polynomial in $t$, with $\sqrt Q=o(x)$, as throughout the ordinary reciprocal truncation.

The entire union of denominators with
\[
 \exists b\mid q,\quad b\le\sqrt Q,\qquad
      \|b x/q\|\le C/\sqrt Q
\]
costs $O_{\epsilon,C}(t^\epsilon)$ per $Q$ dyad, including every numerator. Indeed write $q=bq'$ and $e=x-rq'$ at the nearest integer $r$ to $x/q'$. Then $|e|\ll_C\sqrt Q/b$. For every $b,e$ there are at most $\tau(x-e)\ll_\epsilon t^\epsilon$ possible $q'$. The integer $x-e$ is nonzero by hypothesis. The complete number of denominators, even counted with repetitions, is
\[
 \ll_\epsilon t^\epsilon\sum_{b\le\sqrt Q}(1+C\sqrt Q/b)
 \ll_{\epsilon,C}t^\epsilon\sqrt Q .
\]
The same argument allows $b$ with $b/(b,q)\le B$ at cost $O_{\epsilon,C}(Bt^\epsilon)$: write $b=g b'$, $q=gq'$, $g=(b,q)$, and use divisors of $b'x-e$ with $|e|\ll \sqrt Q/g$, summing $b'\le B$, $g\le\sqrt Q/b'$.

The square endpoint has a second removable family. Allow all $q=bq'$ with
\[
 b\le C\sqrt{Q/H},\qquad |t-r'q'|\le C\sqrt H
\]
for some integer $r'$. For $u=t-r'q'$ one has
\[
 \frac{t^2}{q}=\frac{q'(r')^2+2r'u}{b}+\frac{u^2}{q}.
\]
The first term is rational with denominator dividing $b$, and the residual phase $au^2/q$ is bounded on the numerator block. The cases $u=0$ are included. For each of $O(\sqrt{Q/H})$ possible $b$ there are $O(\sqrt H)$ residuals; for each one, $q'\mid t-u$ gives $O_\epsilon(t^\epsilon)$ choices since $H\le t$. Thus their whole union also costs $O_{\epsilon,C}(t^\epsilon)$ without cancellation. The extra phase involving the actual sharp endpoint $d$ has absolute value one.

These arguments remove polynomially many rational subfamilies simultaneously. They leave the broad part where the short approximation denominator has a large component coprime to $q$, and do not establish cancellation for the full radial wave.
