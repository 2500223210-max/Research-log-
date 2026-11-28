# Exact rationally shifted radii on short intervals

Fix a reduced \(s=a/q\in[0,1)\), \(q\ge1\). Let \(D(r)=N(r^2)-4\pi r^3/3\), and let \(W\in C_c^\infty((0,1))\) have integral one. For every \(\varepsilon>0\), uniformly in \(T^{2/3+\varepsilon}\le H\le T\),
\[
 \frac1H\sum_{k\in\mathbb Z} W((k+s-T)/H)\frac{D(k+s)}{k+s}
     =-C(q)\log T+O_{\varepsilon,q,W}(1).                    \tag{1}
\]
All radii in this assertion are the indicated exact translates of integers. Writing \(\chi=\chi_{-4}\), \(C(1)=\pi/(2L(2,\chi))\), and \(q=2^e b\) with \(b\) odd, the coefficient is
\[
 C(q)=C(1)\,t_e\prod_{p^\nu\parallel b}
       \frac{(1-\chi(p))p^{-2\nu}}{1-\chi(p)p^{-2}},
 \qquad t_0=1,\quad t_e=-2\cdot4^{-e}\quad(e>0).
\]
In every such interval there is both an exact integer radius exhibiting a negative error of normalized size at least \(C(1)\log T-O(1)\), and an exact half-integer exhibiting a positive error of normalized size at least \(C(1)\log T/2-O(1)\). A prescribed single radius can still deviate from these signed means. This note extends the [sharp integer short mean](short-integer-radius-mean.md) using a fixed level. No uniformity in \(q\) is claimed.

## The boundary layer at fixed congruence level

The inwardly mollified average with radius decrement \(y/H\) and \(y\) weighted by a smooth nonnegative probability density \(\phi\) supported in \((1,2)\) is \(-C(q)\log H+O(1)\). The proof of the integer case carries over unchanged in the nonsquare estimate, because the extra phase \(e(s\sqrt j)\) has modulus one. The square terms are weighted by \(\cos(2\pi as'/q)\) at integer frequency \(s'\); their harmonic sum is computed in the [rational-shift note](rational-shifts.md). A one-sided smoothing can be used since replacing its transform by the sharp cutoff costs a bounded amount on the square terms.

Set \(z=qk+a\), \(y'=q x\), and \(d=z^2-|y'|^2\). In terms of integral Lorentz coordinates the constraints are
\[
 z\equiv a\pmod q,\qquad y'\equiv0\pmod q .
\]
The physical radius is \(r=z/q\). For \(q>1\) no point with \(d=0\) can satisfy these constraints. Use the bound in the integer note when \(q=1\). Only \(0<d\ll_q K\), \(K=T/H\), occur in the layer. Its averaging test in the positive hyperboloid uses
\[
 f_d(z)=\frac{q}{Hz} W((z/q-T)/H)
           \Phi\big((H/q)(z-\sqrt{z^2-d})\big),
 \qquad\Phi(v)=\int_v^\infty\phi(y)\,dy .
\]
Pass to a fixed principal congruence subgroup of the Picard group deep enough to preserve the Lorentz residue classes (identity modulo \(2q\) on Gaussian columns suffices). The restricted integral Hermitian forms form a finite weighted packet on that quotient, with stabilizers taken in that group. Its quotient volume and constants can depend on \(q\). Its mass is \(O_q(d^{1+\eta})\) by the mass bound on the whole packet and the fixed index. Its distinct lifts in hyperbolic space still have separation \(\gg d^{-1/2}\). Consequently every step of the single-\(d\) spectral estimate in the [integer case](short-integer-radius-mean.md) applies: replacing \(T,H\) by quantities comparable with \(qT,qH\) costs only constants depending on \(q\). The base point has a discrete orbit, and its fixed congruence quotient has the same Vignéras spectral gap. The nonconstant part is bounded by
\[
 O_{q,\eta}\left(T^{-1+\eta}(1+K)^3
                  +T^{-1/2+\eta}(1+K)^{3/2}\right).
\]
It suffices to compute the restricted invariant volume.

## Local densities

Write \(\mathfrak S(d)\) for the unrestricted singular series. The packet mass divided by quotient volume is \(d\,\mathfrak S_{q,a}(d)/2\), where \(\mathfrak S_{q,a}\) is the same product of local densities with the indicated congruences imposed. For fixed \(d>0\), compare the hyperbolic orbit main term on the congruence quotient with the strongly Hardy–Littlewood count on the positive real sheet with these exact finite local neighborhoods. Then let the height cutoff tend to infinity. This identification is used for fixed \(d\) only, exactly as in the [unrestricted mass computation](thin-determinant-criterion.md). When local conditions have no solutions both sides vanish. For the four-variable strong Hardy–Littlewood input see [Borovoi–Rudnick, Theorem 0.3](https://doi.org/10.1007/BF01245174) or [Cao–Huang, §1.2.2](https://archive.mpim-bonn.mpg.de/id/eprint/4585/1/mpim-preprint_2021-27.pdf).

Put \(m=q\) for odd \(q\), \(m=2q\) for even \(q\). With the product below over the odd primes dividing \(q\), the restricted density is
\[
 \mathfrak S_{q,a}(d)=c_q\,1_{d\equiv a^2\bmod m}\mathfrak S(d),
 \qquad c_q=q^{-3}\big(1+3\,1_{2\mid q}\big)
       \prod_{p\mid b}(1-\chi(p)p^{-2})^{-1}.                    \tag{2}
\]
At odd \(p^v\parallel q\), \(a\) is a unit. For each permitted \(y'\), Hensel gives a unique root \(z\equiv a\bmod p^v\) at high levels if \(d\equiv a^2\bmod p^v\), whence the restricted factor \(p^{-3v}\). The old factor for unit \(d\) was \(1-\chi(p)p^{-2}\). At \(2^e\parallel q\), \(e\ge2\), the squares of \(z\equiv a\bmod 2^e\) fill \(a^2\bmod2^{e+1}\) with two lifts at each sufficiently high level. The spatial part is divisible by \(2^{2e}\). For \(e=1\), odd \(z\) has four roots for each square residue \(1\bmod 8\), and exactly half the choices \(y'=2y''\) give the required parity of \(|y''|^2\) when \(d\equiv1\bmod4\). In both cases the restricted density is \(2^{1-3e}\) on the permitted residue. The unrestricted dyadic density for \(d\equiv1\bmod4\) is \(1/2\). These calculations give (2).

## Two residues that determine the signed mean

For each Dirichlet character \(\psi\bmod m\), complete multiplicativity applied to the convolution in the [integer case](short-integer-radius-mean.md) gives the exact meromorphic identity
\[
 \sum_{d\ge1}\mathfrak S(d)\psi(d)d^{-w}
 =\frac{ L(w,\psi)L(w+1,\chi\psi)
              -\tfrac12 L(w,\chi\psi)L(w+1,\psi)}{L(2,\chi)} .
\]
Multiply by \(c_q\overline{\psi(a^2)}/\varphi(m)\) and sum. At \(w=1\) the residue of the restricted series is \(q^{-4}\). To check it, the principal \(\psi\) contributes \(c_q m^{-1}\prod_{p\mid b}(1-\chi(p)p^{-2})\). For even \(q\) the character induced by \(\chi\) also contributes minus half this value. At \(w=0\) the restricted residue is
\[
 R_0=\begin{cases}
 -c_q(4mL(2,\chi))^{-1}\displaystyle\prod_{p\mid b}(1-\chi(p)),& q\ {\rm odd},\\
 +c_q(4mL(2,\chi))^{-1}\displaystyle\prod_{p\mid b}(1-\chi(p)),& q\ {\rm even}.
 \end{cases}
\]
Indeed \(L(0,\chi\psi_0)=\frac12\prod_{p\mid b}(1-\chi(p))\). The principal character occurs with coefficient \(-1/2\) in the pole at zero. The character induced by \(\chi\) occurs in the other term only for even \(q\), and adds coefficient 1. Both characters take value 1 at \(a^2\). This proves **\(2\pi q^2 R_0=-C(q)\)**, including every vanishing case.

Mellin inversion of \(\Phi(d/K')\), with \(K'=2q^2r/H\), therefore gives \(q^{-4}K'\int\Phi+R_0\log K'+O_{q,\phi}(1)\). The pole of \(\widehat\Phi\) at zero has residue one; the contour can be moved to \(\Re w=-1/2\) by rapid decay and fixed-level Dirichlet bounds. In the averaged spectrum the real density is \(2\pi\sqrt{z^2-d}\,dz\). After substituting \(z=qr\), the constant term is
\[
 \frac{2\pi q^2}{H}\int W((r-T)/H)
   \sum_{d\ge1}\mathfrak S_{q,a}(d)
         \frac{\sqrt{q^2r^2-d}}{qr}
         \Phi\big((H/q)(qr-\sqrt{q^2r^2-d})\big)\,dr .
\]
Uniformly for fixed \(q\), replacing the square-root ratio by one and the argument by \(d/K'\) costs \(O_q(1)\) after summation; the contributing \(d\) are \(O_q(K)\) and \(\sum_{d\le Y}\mathfrak S_{q,a}(d)\ll_q Y\). The linear term gives the missing Euclidean volume \(4\pi(r/H)\int y\phi(y)\,dy\) after normalizing the average. Comparing its smooth integral with its sample over \(k+s\) costs \(O(1)\) by Poisson on length \(H\). The log term is \(-C(q)\log(T/H)+O_q(1)\). Adding back the inwardly smoothed mean proves (1).

## Improvement to \(T^{3/5+\varepsilon}\) at every fixed rational shift

The [cross-determinant wave estimate](cross-determinant-short-mean.md) extends (1) to **\(H\ge T^{3/5+\varepsilon}\)** for each fixed \(a/q\). Work on a principal Gaussian congruence subgroup of fixed level \(L=2q\) (or a fixed multiple). In the two-point unfolded kernel, the restricted packet only discards some integral pairs. All geometric upper bounds use absolute values after the support condition forces the difference to be rank at most one. The count of outer orbits on this fixed cover costs at most its index, so the same packet quadratic bound holds with a \(q\)-dependent constant. In the radial transform one now has \(z\asymp qT,\ d\ll_q K\), \(K=T/H\). Separating the phase \(\log(2z)-\tfrac12\log d\) works verbatim. The real spectral error is consequently \(O_{q,\eta}(T^{-1+\eta}(1+K)^{5/2})\), with the same admissible Taylor-replacement errors as in the integer argument. The finitely many exceptional cusp forms are bounded on this fixed quotient and have parameter \(\sigma\le1/2\). Their contribution is \(O_{q,\eta}(T^{-1/2+\eta}(1+K)^{5/4})\).

For completeness residual eigenfunctions with \(1<s<2\) give zero at the base point \(o\) on any of these principal quotients. The following direct argument avoids a transfer between levels. The Gaussian ring is a PID, so a rational cusp has a representative \(g\in\mathrm{SL}_2(\mathbb Z[i])\). Its Eisenstein series at \(o\), up to a fixed normalization entire and nonvanishing in \(s\), is a sum over primitive bottom rows \(c,d'\) in a prescribed unimodular class modulo \(L\) of \((|c|^2+|d'|^2)^{-s}\), or a finite sum of these series after dividing by the units. Indeed a primitive bottom row with the desired residue extends to a determinant-one matrix with the desired top row modulo \(L\). The difference between any initial top row and the prescribed top row is a multiple of the same unimodular bottom row modulo \(L\), so adjust the top by a lift of that multiple. Remaining choices differ by cusp translations. This proves the series identity for \(\Re s>2\).

Insert Gaussian ideal Möbius inversion for row primitivity. Every possible common divisor \(\lambda\) is coprime to \(L\), with one chosen generator per ideal. The inner series for the divided row is an unrestricted four-dimensional Epstein series on a fixed residue coset modulo \(L\), now in the class \(\lambda^{-1}(c_0,d_0)\). It is multiplied by \(\mu((\lambda))|\lambda|^{-2s}\). These inner series range over a finite collection at this fixed level. Poisson summation of their Gaussian kernels gives meromorphic continuation with only a possible pole at \(s=2\) in \(\Re s>1\). The sum of \(|\lambda|^{-2\Re s}\) over Gaussian ideals converges locally uniformly there. This proves holomorphy of every cusp series at \(o\) on \(1<s<2\), hence vanishing at \(o\) for the residual span. The eigenvalue-zero eigenspace is the constants on this connected quotient. This gives the missing residual assertion and proves the claimed strengthened range with all congruence coefficients and both signs as before.

Under Dirichlet GRH the [periodic character estimate for the nonsquare waves](short-mean-character-wave.md) further gives (1) for **\(H\ge T^{7/13+\varepsilon}\)**, still with fixed \(q\). In its notation the extra factor on \(j=m^2+b\) is \(e(am/q)e((a/q)(\sqrt{m^2+b}-m))\). The first is incorporated into the periodic coefficient of \(m\), increasing its period by a divisor of \(q\); the second replaces the large real phase parameter by its translate \(a/q\). Indeed one can always use the nonminimal period \(8d^2\ell q\). After writing \(m=m_0+d^2y\), summing the \(q\) lifts of each \(y\bmod 8\ell\) imposes a congruence on the dual label; if it holds the full sum is \(q\) times one of the original complete frequency sums up to a constant phase. Thus the Weil estimate required there has at most fixed \(q\) losses. The two different physical and spectral bandwidths in the cross-determinant proof stay within the same fixed \(q\) factors. The square terms give \(-C(q)\log L\), and the restricted packet invariant volume gives \(-C(q)\log(T/L)\). Neither term changes the stated constant.
