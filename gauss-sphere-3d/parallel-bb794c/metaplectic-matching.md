# Exact metaplectic finite matching for the product packets

Use the definitions of the product reciprocity note. This calculation concerns $mh\ne0$. Write $c=bd$ where $b$ is the product of the entire prime powers of $c$ above $2mh$. Thus $(d,2bmh)=1$. Put $b=2^w b_0$ with $b_0$ odd. All inverses below are taken modulo the subscript of the associated additive character. A symbol or exponential modulo 1 has value 1.

## All local factors

Define the explicitly finite quantity
\[
 B_{b,d}(h,m)=\frac14\sum_{x\bmod 4b} L_{w,b_0d,h}(x)
 \prod_{p^v\Vert b_0}G_{p^v,h}(x)\ e_{4b}(m\bar d x)
\]
using the local factors of the product reciprocity note. Define
\[
 S(A,B;d)=\sum_{t\bmod d}^*(t/d)e_d(At+B\bar t),\quad
 F_{b,d}=B_{b,d}(h,m)\,(b/d)\epsilon_d^{-1}e_{8b}(mh\bar d),
 \qquad \epsilon_d=\begin{cases}1&d\equiv1\pmod4\\i&d\equiv3\pmod4.\end{cases}
\]
The complete finite coefficient satisfies
\[
 \boxed{\mathcal F_{c,h}(m)=F_{b,d}\ d^{-1/2}e(-mh/(8c))\
 S(h\overline{16b},m^2h\overline{16b};d).}
\]
The statement includes even $c$, odd prime powers dividing both $c$ and $mh$, imprimitive Jacobi symbols, and signed $m,h$.

Indeed CRT gives the bad factor $B$ times $(h/d)\sum_{u^2=u\bmod d}e_d(ku)$ with $k=-mh\overline{4b}$. For odd $d$ and $(B,d)=1$ the Salié evaluation reads
\[
 S(A,B;d)=\epsilon_d\sqrt d\,(B/d)\sum_{z^2=4AB\bmod d}e_d(z).
\]
For the proof Fourier transform both sides in $A$ with character $e_d(-At)$. The left side gives $d(t/d)e_d(B\bar t)$ at units and zero elsewhere. The quadratic Gauss sum on the right with argument $z-tz^2/(4B)$ vanishes for nonunits $t$. At units it agrees with the left side by completing the square and $g(1,d)^2=(-1/d)d$. This proof uses the geometric quadratic Gauss sum $g(1,d)$, valid for nonsquarefree $d$ as well. The substitution $z=(k/2)(2u-1)$ identifies the roots at $A=B=k/4$ and contributes the factor $e_d(k/2)$. Now change the original Salié variable to $-\bar m t$. The character multiplier from this substitution and the preceding formulas reduces to $(b/d)$. Finally additive reciprocity gives $e_d(-mh\overline{8b})=e(-mh/(8c))e_{8b}(mh\bar d)$.

## Finite-index theta Kloosterman sums

Set $L=16b$. For odd integers $r$ prime to the modulus, define $\epsilon_r$ as above. At $C=Ld$ the two geometric theta sums conventionally use $(C/r)\epsilon_r^j$ for $j=1,3$. Their exponential is $e_C(hr+m^2h\bar r)$. Select the units $r=1\bmod L$ initially. Since $r=1\bmod 16b$, quadratic reciprocity gives $(C/r)=(r/d)$ and $\epsilon_r=1$. Here $r$ can be represented by a positive unit. Therefore the CRT identity is
\[
 \sum_{\substack{r\bmod C\\(r,C)=1\\r=1\bmod L}}
 (C/r)\epsilon_r^j e_C(hr+m^2h\bar r)
 = e_L(\bar d h(1+m^2)) S(h\bar L,m^2h\bar L;d).
\]
This gives the indices $h,m^2h$, total modulus $16c$, and Bessel argument $4\pi\sqrt{|h\,m^2h|}/(16c)=\pi |mh|/(4c)$.

The residue weight on the right of the first boxed identity after inserting the theta sum is
$F_{b,d} e_L(-\bar d h(1+m^2))$, periodic as a function of $d$ modulo $L$ on units. For fixed $b,h,m$, if the coprimality restrictions of the decomposition are also to be built into the group, use $J=\operatorname{lcm}(L,\operatorname{rad}(|mh|))$ and $Q=LJ$. For each unit $s\bmod J$ representing allowed $d$, define on $\Gamma_0(L)$ the indicator of the following unordered pair, with $\gamma_{21}=C$ and $\gamma_{22}=r$:
\[
 (C/L\bmod J,\ r\bmod L)=(s,1)\quad\hbox{or}\quad(-s,-1).
\]
This is a function on the image of $\Gamma_0(L)$ modulo $Q$, is invariant under $-\gamma$, and is unchanged by left and right integral translations. Each such function is a matrix coefficient of the finite unitary regular representation of this quotient modulo its central sign, between translation-invariant vectors. Indeed take one vector supported on the finite translation subgroup and one equal to the bi-invariant function, adjusting conjugation and a constant normalization. This realizes the finite indicator within the standard geometric Kloosterman definition for a theta multiplier tensored with a unitary finite representation. Its positive-modulus sum for the exponent $j=1$ plus that for $j=3$, divided by two, kills the $r=-1\bmod L$ branch since $\epsilon_{-1}^1=-\epsilon_{-1}^3$, and retains the desired branch with coefficient 1. Multiplying by the residue weight and summing the allowed $s$ proves an exact finite-index realization. On the automorphic side the two weights have different transforms. No identification of their individual spectra is implied.

The geometric normalization for the original product weight is particularly simple:
$c^{-3/2}d^{-1/2}=\sqrt b\,c^{-2}$. One factor $1/c$ gives the Kuznetsov measure up to 16; the other gives a test amplitude $1/c$. The principal congruence level sufficient for the matrix coefficient above is $Q$. It grows with the bad part and, in this direct construction, with $\operatorname{rad}(|mh|)$. One can keep $(d,mh)=1$ outside the formula and use Möbius inversion instead. Neither implementation gives a uniform spectral estimate for free.

## Removing the dependence of the congruence level on the determinant

There is a better decomposition for averaging over $h$. Choose $b$ to contain the entire $2$-part of $c$ and every odd prime power $p^v\Vert c$ with $v\ge2$. Then $d=c/b$ is odd squarefree. All definitions of $B,F,S$ above still apply. For arbitrary nonzero $m,h$, the boxed identity holds **with the extra scalar**
\[
 2^{\omega((d,m))}=\sum_{a\mid(d,m)}\mu^2(a).
\]
There is no coprimality restriction involving $h$.

For the proof, if $p\mid(d,h)$ then $G_{p,h}$ is identically zero. On the Salié side the two additive indices vanish modulo $p$, and $\sum_{t\bmod p}^*(t/p)=0$. Otherwise fix $p\mid d$ and set $U=(16b(d/p))^{-1}\bmod p$. The local odd sum is $S(hU,m^2hU;p)$. Apply the unit-index Salié formula with the two indices exchanged, which gives the Gauss factor $g(1,p)(hU/p)$ times the sum of $e_p(z)$ over the distinct roots $z=\pm2hmU$. For $p\mid m$ the two roots coalesce into one, whereas the original idempotents are still distinct and both give phase 1. This yields the claimed factor of two at exactly those primes. In multiplying, use $g(1,d)=\prod_{p\mid d}g(1,p)((d/p)/p)$; the product of the extra quadratic factors leaves $(h/d)(b/d)$, giving the displayed normalization. The cases $d=1$ use empty products.

If a full modulus sum is to be transformed, open the squarefree condition as $\sum_{k^2\mid d}\mu(k)$ and the multiplicity by summing $a\mid m$ as above. The coefficient $F_{b,d}e_L(-\bar d h(1+m^2))$ depends on $d\bmod L$ and on $(h,m)\bmod L$, since $B$ is periodic in $h,m$ with period $4b$. For fixed $b,a,k$ the condition on $d$ is $(d,L)=1$, $a\mid d$, $k^2\mid d$ and a residue modulo $L$. Thus the construction of the preceding section applies with $J=\operatorname{lcm}(L,a,k^2)$ and allowed residues, which need not be units modulo $J$ but are units modulo $L$. After also sorting $h,m\bmod L$, the entire determinant sum uses a common finite congruence group, independent of $h$. The sums over growing $b,a,k$ carry real spectral costs.
