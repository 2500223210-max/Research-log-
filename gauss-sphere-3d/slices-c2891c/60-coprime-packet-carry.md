# A carry decomposition of the original positive-frequency quadratic correlation

Fix 2≤Q≤√n, 2≤K≤Q, and a smooth dyadic weight W. Work with odd moduli q≈Q. Write γ_q(a)=q⁻³G(−a,q)³ when (a,q)=1 and zero otherwise. Put
$$
 F_K(n)=\sum_qW(q/Q)\sum_{a\ge1}\gamma_q(a)e(na/q)\exp(-Ka/q).
$$
The factor K converts the amplitude of this smooth packet near angular frequency 1/K to that of an integrated endpoint packet. All series in this definition are absolutely convergent.

Consider in the ordinary square F_K² the pairs of relatively prime moduli q,r, temporarily leaving the pairs with common prime factors aside. Their positive-frequency contributions can be grouped by the unwrapped numerator b=ar+a′q, L=qr. Then (b,L)=1 and CRT gives γ_q(a)γ_r(a′)=γ_L(b). Indeed the Gauss sums factor with respective additive coefficients −b times the inverses of r and q. For every b>0 coprime to L, the number of positive representations equals
$$
 \frac bL-B_1\left(\frac{b\bar r}{q}\right)-B_1\left(\frac{b\bar q}{r}\right),
 \qquad B_1(u)=\{u\}-1/2.
$$
To verify, take the unique residues a₀∈[1,q), a₀′∈[1,r). The number is 1+(b−a₀r−a₀′q)/L, including the possible value zero. Thus the above decomposition is exact for all b. Positivity of the two original frequencies and retaining their full exponential tails are both important.

**The volume term under GRH.** The part with b/L has bound Oε(n^ε/(KQ)). In fact the periodization of x·exp(−Kx)·1_{x>0} has Fourier coefficients (K+2πih)⁻²; their absolute sum is O(1/K). Completing b modulo L gives A_q(m)A_r(m) at m=n+h. At fixed nonsquare −m≠0, a squarefree d satisfies
$$
 \sum_{d\mid q}W(q/Q) A_q(m)\ll_\epsilon (|m|Q+2)^\epsilon Q^{-1/2}d_0^{-1/2},
 \qquad d_0=\prod_{p\mid d,\ p\nmid 2m}p .
$$
For p|d₀ the local restriction forces valuation one and extracts exactly χ_{−m}(p)/p. For the other primes of d use the finite root-counting polynomial as in centered-radial-reciprocity.md; on Re(z)=−1/2+ε its absolute value on restricting to positive valuations is bounded by O(v_p(m)+1), by N_j≪p^{j/2}, and the same holds for an unrestricted bad local factor. Good local factors excluded from the L-function have reciprocals with product Oε((|m|d+2)^ε). Mellin inversion and Dirichlet GRH give the stated estimate. For m<0 require −m nonsquare, so that the L-character is still nonprincipal. Expanding 1_{(q,r)=1} by Möbius inversion now costs Oε((|m|Q+2)^ε) after squaring the estimate and summing d≤O(Q). At m=0 or −m a square one uses the elementary local factors or the divisor root bound to give Oε((|m|Q+2)^ε) for each unrestricted dyadic smooth sum of absolute A_q; at m=0 use instead Oε(Q^ε), obtainable directly from the square-divisor root counts. The total Fourier weight of these exceptional indices is O(n^(-3/2+ε)), by summing (n+j²)⁻². This is small enough for the asserted estimate. For the exceptional absolute bound at m=0 one can also use N_j=p^{⌊j/2⌋}, so the odd series of absolute values is supported on squares with factors A_{p^{2j}}=(1−1/p)p^{-j}. At nonzero negative square m=−t², good primes have A_p=1/p and all higher values zero; restricted bad primes again have elementary valuation bounds. All h outside a polynomial range can be summed directly from the coefficient decay. Thus this part alone would contribute at most Oε(n^ε√(K/Q)) after formally taking a square root and restoring the integration amplitude K.

**Carry terms.** Fourier-expanding the centered B₁ in the q-coordinate shifts the completed coefficient of modulus q from A_q(n+h) to A_q(n+h+k) and leaves A_r(n+h) fixed. This follows because r times its inverse modulo q is one at q and zero at r. The absolute sum of the discrete Fourier coefficients on the coordinate away from zero costs O(log Q). The scale prefactor for these terms is the periodization of exp(−Kx) on x>0 rather than x·exp(−Kx). Its coefficients decay as (K+2πih)⁻¹. Smooth approximation away from the unit grid produces a logarithmic Fourier budget, with no 1/K gain from this procedure. A direct GRH bound for the free-modulus sums after lifting the coprimality therefore does not by itself match the extra 1/K in the volume calculation. Repeated-modulus contributions and the two signed carry terms are not controlled at the target here.

For k coprime denominators, write b/L=the unwrapped sum. In the range 0<b<L, the unique canonical residues give an integer J=Σ{b·inverse(L/q_i)/q_i}−b/L in {0,…,k−1}. The positive representation indicator is ∏_{j=1}^{k−1}(1−J/j). This polynomial involves at most k−1 individual Bernoulli coordinates in each expanded monomial. It is an exact higher-order formula, without an accompanying supremum estimate for those coordinates.
