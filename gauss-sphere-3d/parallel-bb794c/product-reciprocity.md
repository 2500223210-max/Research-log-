# Product cutoff and the complete finite transform of two rational packets

Use $M=R^2$, $1\le T=R/H$, the primitive cubic Gauss factors $\eta_a(q)$, smooth real wave weight $W$, density $b(n)$, and packets $P_a(n)$ from the numerator reciprocity note. Put
\[
 Z_a=\sum_q\frac{\eta_a(q)}{a\sqrt q}W(2Ha/q)e(-Ma/q),\qquad
 \mathcal Z=\sum_{n>0}\frac{b(n)}{\sqrt n}W(\sqrt n/T)e(-R\sqrt n).
\]
The sphere wave is the real part of $\mathcal Z$. For a fixed smooth $V$ equal to one near zero and supported on $[0,2]$,
\[
 |\mathcal Z|^2=\sum_{a,b\ge1}V(ab/T^4)Z_a\overline{Z_b}
                      +O_{\epsilon,W,V}(M^\epsilon).
\]
Every ordered factorization of $c=ab$ is retained.

### Joint truncation

Before taking the imaginary part, the exact common kernel in the numerator reciprocity note has stationary main term $iW(\sqrt n/T)e(-R\sqrt n)/\sqrt n$. Its summed absolute error is $O_W(1/R)$ and the main term has absolute sum $O_W(T)$. The uniform $\sum_{a\le C}|P_a(n)|\ll\log^2(2C)$ also holds for $n\le0$. Replacing both exact kernels under $V(ab/C)$ therefore costs $O_{W,V}((T/R+R^{-2})\log^4(4C))$.

Move the Mellin contour of $V$ in $F_m(s)F_n(s)$ to $\Re s=-1/2+\eta$, using Section 5 of the numerator note. The cutoff pole gives $b(m)b(n)$. The error for a single pair is bounded by
\[
 C^{-1/2+\eta}(mn)^\epsilon
 \int (1+|t|)^{-B}|L(1/2+\eta+it,\chi_{-4m})L(1/2+\eta+it,\chi_{-4n})|\,dt
\]
up to a fixed constant. Summing absolutely over $m,n\asymp T^2$ with weight $(mn)^{-1/2}$ separates the two means. Heath-Brown's fourth-moment theorem for quadratic characters, through its first-moment corollary in the companion note, bounds this cost by $O_\epsilon(T^{2+\epsilon}C^{-1/2+\epsilon})$. Take $C=T^4$. No pointwise bound on individual $L$-values or shifted-window moment is needed.

## Full product decomposition

At $c=ab$, $h=aq'-bq$, put $x=bq$. Thus $x+h=aq'$, $y=x/c=q/a$, and $y'=y+h/c=q'/b$. Define the $4c$-periodic coefficient
\[
 D_{c,h}(x)=\sum_{\substack{ab=c\\b\mid x,\ a\mid x+h}}
       \eta_a(x/b)\overline{\eta_b((x+h)/a)} .
\]
Use the periodic extension when the Gauss second argument is nonpositive. The full contribution at $c,h$, before $V(c/T^4)$, equals
\[
 c^{-3/2}\sum_{m\in\mathbb Z}\mathcal F_{c,h}(m)I_{c,h}(m),\qquad
 \mathcal F_{c,h}(m)=\tfrac14\sum_{x\bmod4c}D_{c,h}(x)e(mx/(4c)),
\]
where
\[
 I_{c,h}(m)=\int
 \frac{W(2H/y)\overline{W(2H/(y+h/c))}}{\sqrt{y(y+h/c)}}
 e\left(-\frac{Mh}{c\,y(y+h/c)}-\frac{my}4\right)dy .
\]
Extend the integrand by zero except where both ratios are positive and the two weights are supported. This is Poisson summation in $x$ on classes modulo $4c$. In particular $|h|\ll cH$. The entire archimedean factor is independent of the divisor split, including when $a,b$ have common primes.

## Prime-power factorization

Write $c=2^w c_0$ with $c_0$ odd. For odd $A$, the values of $\kappa_A(q)$ in classes $q=0,1,2,3\bmod4$ are
\[
 (-2+2i,1,0,-i)\quad(A\equiv1\bmod4),\qquad
 (-2-2i,1,0,i)\quad(A\equiv3\bmod4).
\]
Write $\chi_p$ for the Legendre symbol at odd $p$, and $\chi_8(u)=(2/u)$ for odd $u$, zero for even $u$. Use $\chi^0=1$ including at zero. For odd $p^v\Vert c$ define
\[
 G_{p^v,h}(x)=\sum_{\substack{0\le i\le v\\p^{v-i}\mid x,\;p^i\mid x+h}}
 (-1)^{(p-1)i(v-i)/2}
 \chi_p(-x/p^{v-i})^i\chi_p((x+h)/p^i)^{v-i}.
\]
Its period divides $p^v$. For the factor at 2 put
\[
 L_{w,c_0,h}(x)=\sum_{\substack{0\le i\le w\\2^{w-i}\mid x,\;2^i\mid x+h}}
 \chi_8(Y)^i\chi_8(Z)^{w-i}
 \kappa_1(c_0Y)\overline{\kappa_{c_0}(Z)},\qquad
 Y=x/2^{w-i},\quad Z=(x+h)/2^i .
\]
Its period divides $4\cdot2^w$. Then
\[
 D_{c,h}(x)=L_{w,c_0,h}(x)\prod_{\substack{p^v\Vert c\\p>2}}G_{p^v,h}(x).
\]
Hence the finite transform $\mathcal F$ factors by CRT for every $c$ and signed $h$.

To prove this write $a=2^i A$, $b=2^{w-i}B$ with $A,B$ odd. The usual primitive quadratic Gauss formulas and reciprocity give $\eta_{2^iA}(q)=\kappa_A(q)(q/A)\chi_8(q)^i$, including imprimitive zeros. At $p^v\Vert c_0$ assign $p^j$ to $A$ and $p^{v-j}$ to $B$. Removing the other prime powers from the two Jacobi symbols gives the indicated local divisibilities and Legendre symbols. The reciprocity signs from distinct odd primes amount to
\[
 (-1)^{(A-1)(B-1)/4}\prod_{p^v\Vert c_0}(-1)^{(p-1)j(v-j)/2}.
\]
Putting a minus in the first local Legendre symbol contributes $(-1)^{(A-1)/2}$. The symbols $(2/A)^{w-i}(2/B)^i$ from the odd local units cancel the same factors on reducing $\chi_8(q)^i\chi_8(q')^{w-i}$ to $Y,Z$. The remaining equality is
\[
 (-1)^{(A-1)/2+(A-1)(B-1)/4}
 \kappa_A(BY)\overline{\kappa_B(AZ)}
 =\kappa_1(c_0Y)\overline{\kappa_{c_0}(Z)}.
\]
Check it using the two four-entry rows for $\kappa$ and $A,B,Y,Z\bmod4$. Every factor now depends only on the exponent allocated at its own prime, proving the product identity.

### Unramified determinants and vanishing frequencies

For $p\nmid h$ the only possible allocations at odd $p^v\Vert c_0$ are $i=0,v$. Thus
\[
 G_{p^v,h}(x)=\chi_p(h)^v
  (1_{x=0\bmod p^v}+1_{x=-h\bmod p^v}).
\]
For odd $c$ coprime to $h$ the finite transform is consequently the product of $\chi_c(h)$, a bounded modulo-4 scalar, and
\[
 \sum_{u^2=u\bmod c}e(-\overline4\,mhu/c).
\]
Indeed the choices give $x=-hu\bmod c$. This is the idempotent form associated with a diagonal Salié sum. It includes all odd prime powers. The direct root formula does not require $(m,c)=1$. The modulo-4 scalar is $\frac14\sum_{x\bmod4}\kappa_1(c x)\overline{\kappa_c(x+h)}e(m\bar c x/4)$.

If $p^v\Vert c$ is odd and $\nu=v_p(h)>0$, an unequal allocation $i\ne v-i$ requires $\nu=\min(i,v-i)$ since both remaining character arguments must be units. A balanced allocation requires $\nu\ge i=v/2$. Thus if $v$ is odd and $\nu>\lfloor v/2\rfloor$ the local factor is zero. Otherwise put $\delta=\min(\nu,\lfloor v/2\rfloor)$. Every surviving term lies on one class modulo $p^{v-\delta}$ and depends only on the remaining variable modulo $p$. Therefore its Fourier transform vanishes unless $p^{\delta-1}\mid m$ when $\delta\ge1$. For $d=(h,\prod_{p^v\Vert c_0}p^{\lfloor v/2\rfloor})$, the product vanishes unless $d/\operatorname{rad}(d)\mid m$ for $h\ne0$. The absolute sum of each odd local kernel is at most $(v+1)p^\delta$.

The stationary condition for $h\ne0$ is $m=4M(y^{-2}-(y+h/c)^{-2})$, hence $|m|\asymp T^2|h|/(cH)$ on the support whenever there is a stationary point. At $h=0$ the reduced pairs coincide, giving $O_W(1)$ in total by direct diagonal summation. The arithmetic transform and its zero cases do not bound the remaining stationary sum.
