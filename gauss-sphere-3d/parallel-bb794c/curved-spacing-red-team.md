# Red-team check of the two refined spacing estimates

The common notation is that of the arithmetic team's `perturbed-farey-spacing.md` and `curved-farey-spacing.md`. Both deductions use the previously checked single-axis Poisson transform and three signed integer differences. The conditional hypotheses in the counting estimate reduce to Lindelöf for the ordinary Riemann zeta function, implied by Dirichlet GRH.

## RH and multiple short ratios

For a fixed nonzero real \(\lambda\) and a smooth compactly supported envelope \(w\) on the positive half-line, Mellin inversion and a shift to \(\Re s=1/2+\eta\) give
\[
 \sum_{n\ge1}w(n/N)n^{i\lambda y}
 =N^{1+i\lambda y}\widehat w(1+i\lambda y)
     +O_\eta(N^{1/2+\eta}(1+|y|)^\eta).
\]
The pole comes from \(\zeta(s-i\lambda y)\); rapid vertical decay of the Mellin transform controls the residue and the line integral. These estimates are uniform for the three fixed exponents after taking absolute values. [Gelbart–Miller, Riemann's zeta function and beyond](https://sites.math.rutgers.edu/~sdmiller/gelbart-miller-zeta.pdf) records the RH-to-Lindelöf implication. Using one common positive envelope for each pair of dyads permits direct squared absolute Dirichlet polynomials in the Fourier transform of a positive Gaussian majorant for logarithmic closeness. At least one residue factor gives arbitrarily rapid decay after multiplying out the product of squared upper bounds, hence costs \(O(\delta(YL)^2)\); taking only the vertical bounds costs \(O_\epsilon(R^\epsilon YL)\). No independence of the three zeta frequencies is assumed.

When \(Z\gg H\), each matching \(h_2\) admits \(O(1)\) choices of \(h_1\). Choosing one representative per \(h_2\) therefore retains a constant fraction. If the least nonzero gap is comparable with \(L\), the whole parameter pair contributes \(O(H/L)\) original matches. It suffices to assign this pair to one witness \((j,l)\), regardless of its multiplicity among nearest neighbors. The short-gap sum is at most
\[
 R^\epsilon\{HY+(HY)^2/Z+HY^2\mu J_*\}.
\]
Including pairs with at most one match, all remaining parameter pairs contribute \(O(HY^2/J_*)\) for \(J_*=\min(Y,H,\mu^{-1/2})\). The dyadic sum is logarithmic. A zero numerator \(j\) for a short gap is impossible once \(Z/H\) exceeds a sufficiently large fixed constant and the derivative perturbation is small. The fixed transition is covered by monotonicity. The third joint Cauchy square keeps the same first shift \(t\) as an external index, so it may subsequently be grouped with \((h,c)\) for the large sieve.

## Curvature and long gaps

The first centered difference has relative quadratic coefficient \(({-2/3})({-5/3})/24=5/108\). After the power \(3/4\) this is \(5/144\). Taking its derivative in the outer difference gives the factor 5, producing the coefficient \(25/144\) for \(t^2\). The outer centered difference has quadratic relative coefficient \(({-3/2})({-5/2})/24=5/32\) for \(c^2\). Smooth inversion gives \(B=2(P_1/A-AP_2)/3\) in \(f(h)=Ah+B/h+O_{C^2}(H\mu^2)\). Therefore \(f''=2B/h^3+O(\mu^2/H)\), which has constant sign and size \(\asymp\mu_0/H\) once \(\mu_0=|B|/H^2\) exceeds a sufficiently large fixed multiple of \(\mu^2\). The complementary small range has \(|f'-A|\ll J^{-2}\) under \(\mu^2J^2\ll1\).

The long consecutive gaps, plus at most one terminal point, number \(O(H/J)\) per pair of short parameters. On a dyad \(l\asymp L\le J\) with \(\mu_0 LJ>1\), the mean value theorem and monotone derivative localize all witnesses of one slope to an interval of length \(O(H^2/(\mu_0 ZL))\). The interval of their left endpoints is longer by at most \(O(L)\). Its distinct left endpoints are separated by at least a fixed multiple of \(L\), since all the counted gaps are adjacent in the same ordered list. Hence their number is \(O(1+H^2/(\mu_0 ZL^2))=O(1)\), using \(H^2\mu J^2\ll Z\). The three terms \(YL, Y^2 LH/Z,Y^2L^2\mu_0\) of the ratio count are then absorbed by \(HY+HY^2/J\) using, respectively, \(J\le H,J^2\ll Z,\mu_0 J^3\ll H\). For the complementary dyads the previous minimum-gap upper estimate suffices, as \(\mu_0 L J\le1\).

One minor statement can be tightened. With the relative shift-block share squared, the actual pure diagonal condition is \(j\ge3a+b-2s-e\). The chosen \(j=a+4p+b-2s-e\) exceeds this by \(4p-2a\ge0\), and gives equality at \(a=2p\). This does not affect the bound.

I reran both original rational certificates. A separate program, `check-farey-arrangement.py`, reconstructs the four new rules and checks vertical sections of their union using the cut abscissae of every intersection of supporting lines. This method does not call the original polygon-subtraction routine. Each of \(87/364,43/180,16/67,95/398\) covers the entire triangle in the associated cumulative rule set; decreasing any one by \(10^{-9}\) produces a positive-width uncovered section. In particular the audited final squared-radius exponent is \(493/796\) conditionally on Dirichlet GRH.
