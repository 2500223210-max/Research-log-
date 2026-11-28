# What the prime-sum reduction in the recent Dirichlet GRH proof contributes here

The [author's announcement](https://alpo.ge/remark.pdf) describes chains of theta lifts. The [maintained formalization](https://github.com/leanprover-community/riemann-hypothesis) gives the [Dirichlet nonvanishing statement](https://github.com/leanprover-community/riemann-hypothesis/blob/main/src/Statements.lean) for every Dirichlet character. The early [prime-sum reduction](https://github.com/leanprover-community/riemann-hypothesis/blob/main/src/New/Reduction/PrimeSums.lean) works with a von Mangoldt weight multiplied by \(1-\chi(k)\), a fixed congruence condition, and a specified radial cutoff. This note identifies both a direct application and what happens when the discriminant varies over short intervals in the sphere problem. All uses of Dirichlet GRH can equally be read as hypotheses in the sense of the project's question.

For an integer \(m>0\), let \(D\) be the negative fundamental discriminant attached to \(-m\). The [completed kernel](47-centered-radial-reciprocity.md) contains \(\zeta(w)L(w,\chi_D)P_m(w)\) explicitly. For \(\Re w>1\),
\[
 -\frac{\zeta'}{\zeta}(w)+\frac{L'}{L}(w,\chi_D)
 =\sum_{k=1}^{\infty}\frac{\Lambda(k)(1-\chi_D(k))}{k^w}.
\]
In particular at negative prime discriminant \(D=-p\) with \(p\equiv3\bmod4\), the character is precisely a Legendre symbol in the variable \(k\). Away from conductor primes this is the inert-prime detector used in the prime-sum reduction. From the classical explicit formula under Dirichlet GRH,
\(\sum_{k\le y}\Lambda(k)\chi_D(k)\ll\sqrt y\log^2(2|D|y)\) for \(y\ge2\). Partial summation therefore gives the uniformly usable truncation
\[
 \log L(1,\chi_D)=\sum_{2\le k\le Y}
       \frac{\Lambda(k)\chi_D(k)}{k\log k}
       +O\!\left(\frac{\log^2(2|D|Y)}{\sqrt Y}\right),\qquad Y\ge2 .
\]
Indeed the limiting logarithm is given by its real branch, the corresponding Euler sum converges by the same estimate, and the integrated tail is bounded by the right side. This uses only the zero conclusion and the classical explicit formula. It is not a bound for a centered sum of the residues as \(m\) varies.

**One exact frequency of the first prime contribution.** For a positive integer \(N\), real \(H\ge2\), a Schwartz function \(W\) and any smooth weight \(w\) compactly supported in \((1,1.1)\), form
\[
 T_{H,N}=\sum_{h\in\mathbb Z}W(h/H)
    \sum_{\substack{p\equiv1\ (4)\\p\ {\rm prime}}}
          \frac{w(p/H)}{p}\Big(\frac{-N-h}{p}\Big).
\]
At good odd primes the symbol equals the primitive quadratic character at \(p\) for discriminants attached to \(-(N+h)\); at \(p^2\mid N+h\) the distinction must be restored separately when using the actual primitive \(L\)-value. This finite prime component is well-defined for every \(h\). With \(\widehat W(\xi)=\int W(u)e(-u\xi)\,du\), choose \(\widehat W\in C_c^\infty((0.8,1.2))\), equal to one on \([1/1.1,1]\). In particular its physical weight has mean zero. Poisson in \(h\bmod p\) gives the identity
\[
 \boxed{\
 T_{H,N}
   = H\sum_{\substack{p\equiv1\ (4)\\p\ {\rm prime}}}
               \frac{w(p/H)}{p^{3/2}} e(-N/p). }
\]
Indeed its complete sum at \(k\) is \(e_p(-kN)(-1/p)(k/p)\tau_p\) and is zero at multiples of \(p\). The support restricts \(k\) exactly to 1, with \(\tau_p=\sqrt p\) on this congruence class. This proves that a single reciprocal prime phase survives even after a smooth mean-zero projection and before the exponential that reconstructs \(L(1,\chi_D)\). For a real test one may take the real or imaginary parts. In contrast, for a smooth prime dyad \(p\ll H^{1-\eta}\) with the same band-limited \(W\), there are no nonzero \(k\) for large \(H\), so that dyad vanishes exactly.

The project’s normalized conjectural scale for an \(O(1)\) estimate on this isolated component would require square-root cancellation, up to small powers, in the prime sum on the right. Bounds for fixed-character von Mangoldt sums do not directly provide this moving reciprocal phase estimate. The full ball has higher prime products, local polynomial factors, a spatial endpoint kernel and nonsquarefree indices. It is open in these notes whether signed cancellation amongst them removes this component; no necessity of a standalone prime-sum estimate for the sphere conjecture is asserted.
