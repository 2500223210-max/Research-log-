# Nonzero transverse frequencies and the genus at 2

Write \(e_q(u)=\exp(2\pi i u/q)\), \(\chi_4=\chi_{-4}\), and \(\epsilon_a=1\) for \(a\equiv1\pmod4\) and \(i\) for \(a\equiv3\pmod4\). For every odd \(h\) and \((v,h)=1\), the modulus-\(4h\) completion attached to the two-dimensional Poisson block in `spectral-audit.md` has the exact form
\[
 C_h(N,v)=\sum_{d\bmod4h}^{*}\chi_4(d)\epsilon_d(h/d)
 e_{4h}(N d+\bar d\,v^2)
 =c_{N+v^2}\chi_4(h)\sqrt h\!
 \sum_{b^2\equiv N\bmod h}e_h(v\bar2 b),
\]
where \(c_j=(1-i)\) for \(j\equiv0,3\pmod4\) and \(c_j=-(1-i)\) for \(j\equiv1,2\pmod4\). Jacobi symbols with upper entry \(h\) in the CRT expansion are interpreted by quadratic reciprocity. To check the constant, write \(a=d\bmod4\). The mod-4 factor before the Salié evaluation is
\[
 \sum_{a=1,3}\chi_4(a)\epsilon_a\chi_4(a)^{(h-1)/2}
 e_4\!\left(a(N+v^2)h\right).
\]
The remaining sum modulo \(h\) has additive arguments \(N\bar4,v^2\bar4\); the second is a square unit. The odd-modulus Salié evaluation gives \(\epsilon_h\sqrt h\sum_{b^2=N\bmod h}e_h(v\bar2 b)\). Multiplication of the finite two-term expression by \(\epsilon_h\) yields the displayed \(c_j\chi_4(h)\). The general odd-modulus evaluation here can be checked without primitivity of the Jacobi symbol. With additive arguments \(A,B\) and \((B,h)=1\), take the finite Fourier transform in \(A\). At frequency \(k\) the transform of the root sum is \(\sum_r e_h(r-k\overline{4B}r^2)\). It vanishes for nonunit \(k\) by an additive shift. For unit \(k\) completing the square and the ordinary quadratic Gauss evaluation at an arbitrary odd modulus give \(\epsilon_h\sqrt h(-kB/h)e_h(B\bar k)\). Multiplying by \(\epsilon_h\sqrt h(B/h)\) yields \(h(k/h)e_h(B\bar k)\), exactly the Fourier transform of the Salié sum. Consequently the modulus character cannot be dropped in applying an estimate for roots of quadratic congruences.

There is an exact unconditionally power-saving combination of neighboring scales. Let \(N>0\) be \(3\bmod4\), \(m\ge1\), \(\eta_N=\chi_4((1-N)/2)\), and
\[
 I_b(H)=\sum_{h\ {\rm odd}}\chi_4(h)\,w(h/H)\!
 \sum_{r^2=N\bmod h} e_h(b r),
\]
where an index \(b=m/2\) denotes multiplication by \(m\bar2\bmod h\). For \(w\in C_c^\infty((1,2))\) one has
\[
 |I_m(H)+(-1)^m\eta_N I_{m/2}(H/2)|
 \ll_{w,\varepsilon} H^{1/2}(H^{1/6}+N^{2/9}m^{1/3})(mNH)^\varepsilon .
 \tag{1}
\]
There is no squarefree restriction on the odd moduli in (1) or in the preceding Salié identity.

In fact take the two negative discriminants \(-4,-N\), with \(-4\) fundamental, in the genus-character Weyl sum attached to \(D=4N\). Its modulus is \(c=4h\), its root \(b=2r\), and its binary form \([h,2r,(r^2-N)/h]\). The exponential is \(e_h(mr)\). The summation modulo \(4h\) counts each \(r\bmod h\) twice with equal genus character (the two forms are equivalent under integral translation). If \(h\) is odd the genus character is \(\chi_4(h)\), using the represented value \(h\). For \(h=2h_0\) with \(h_0\) odd, every \(r\) is odd and \((r^2-N)/(2h_0)\) is odd of character \(\eta_N\chi_4(h_0)\), using \(r^2\equiv1\bmod8\). Under reduction modulo \(h_0\) there is one odd lift, and \(e_{2h_0}(mr)=(-1)^m e_{h_0}(m\bar2 r)\). For \(4\mid h\) the congruence has no roots. Thus the combination on the left of (1) is half the genus Weyl sum averaged over all \(4\mid c\) with weight \(w(c/(4H))\). [Andersen–Duke, Theorem 2.2](https://msp.org/ant/2020/14-6/ant-v14-n6-p06-s.pdf) and partial summation give (1). In the range \(H\asymp\sqrt N\) with bounded \(m\), the bound is \(O_\varepsilon(H^{17/18+\varepsilon})\). The estimate applies to the displayed combination; the original transverse completion may select one dyadic term separately and imposes coprimality conditions when the transverse frequency is not a power of two.
