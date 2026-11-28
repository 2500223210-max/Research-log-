> 工作笔记，时间使用 UTC。尚在交叉复核；正文分别标明证明、试探及文献陈述。

# Theta-series and character approach to the three-sphere discrepancy
## 2026-11-28 15:17 UTC — normalization
Let F(X)=sum_{1<=n<=X}r_3(n), and A(X)=sum_{1<=n<=X}r_3(n)/sqrt(n). By Abel summation in both directions the conjecture F(X)=(4pi/3)X^(3/2)+O_e(X^(1/2+e)) for every e>0 is equivalent to A(X)=2pi X+O_e(X^e) for every e>0. Indeed the forward formula is X^(-1/2)F(X)+(1/2)int_1^X F(t)t^(-3/2)dt. The inverse is sqrt(X) A(X)-(1/2)int_1^X A(t)t^(-1/2)dt. Lower-end constants are harmless. Thus GRH-sized bounds for individual class numbers only control jumps. Any proof using their averages must deliver a poly-power discrepancy in the unweighted normalized coefficients.

## 2026-11-28 15:18 UTC — exact nonsquare-character criterion
Let R_3(n) count primitive representations and p(n)=R_3(n)/sqrt(n). Then l(n)=sum_{d^2|n} p(n/d^2)/d and p(n)=sum_{d^2|n}mu(d)l(n/d^2)/d. Consequently A(X)=2pi X+O_e(X^e) is equivalent to P(X)=sum_{n<=X}p(n)=2pi X/zeta(3)+O_e(X^e). Under each partial-sum transformation the error is O(X^e sum d^(-1-2e)), and extending the main term costs O(X sum_{d>sqrt X}d^-3)=O(1).
By the primitive class-number formula, pi p(n)=c(n)L(1,chi_{-4n}), with c=0 on 0,4,7 mod 8, c=16 on 3 and c=24 on 1,2,5,6. This L formula also holds at 1,3 by direct evaluation (the class number version requires attention to units). Reference: Chamizo and Iwaniec, On the sphere problem, eqs. (1.1)-(1.2), https://ems.press/content/serial-article-files/37876 .
In the ordered harmonic sum for L(1), the square part is absolutely convergent. For odd b, sum_{n<=X, (n,b)=1}c(n)=14 X phi(b)/b + O(tau(b)), by divisor inversion and periodicity (the average of c(dm), d odd, is 14). Even b contribute zero to chi(b^2). Hence the squares b^2 contribute 14 X sum_{b odd}phi(b)/b^3+O(1)=2pi^2 X/zeta(3)+O(1). The Euler factor at 2 is removed using (1-2^-2)/(1-2^-3)=6/7. All of the conjecture is therefore equivalent to:
 |sum_{n<=X} c(n) sum_{m odd, m nonsquare} ((-4n)/m)/m| <<_e X^e.
Inner sum converges in the order m increasing for each n by periodicity after subtracting its absolutely convergent square part. This criterion is unconditional. Bounding each inner sum absolutely would generally lose a power.

## 2026-11-28 15:22 UTC — matched diagonals in the endpoint functional equation (proved)
For a primitive negative fundamental discriminant D, q=|D|, chi=chi_D (odd, root number +1), any Y>0 gives the absolutely convergent identity
 L(1,chi) = sum_m chi(m)m^-1 exp(-pi m^2/Y^2) + pi/sqrt(q) sum_m chi(m) erfc(sqrt(pi) mY/q).
Proof: K(t)=sum_m m chi(m) exp(-pi m^2 t/q) satisfies K(t)=t^(-3/2)K(1/t) by primitive theta inversion. Integrate K from 0 to infinity, split at t=q/Y^2 and invert the first integral. This formula applies to imprimitive chi_{-4n} after writing -4n=Df^2 and multiplying by prod_{p|f}(1-chi_D(p)/p).

Let S+ be the sum of the squares m=b^2 in the first, and S- the squares in the second. If 1<=Y<=q, then
 S+ + S- = sum_{(b,q)=1}b^-2 + O(tau(q)(Y^-1 + q^-1/2)).
The two potential contributions of size Y^-1/2 match for each individual q. In detail the first diagonal deficit is (phi(q)/q)Y^-1/2 I0 + O(tau(q)/Y), with I0=int_0^infty (1-exp(-pi u^4))u^-2 du = pi^(1/4)Gamma(3/4). The second diagonal is (phi(q)/q)pi Y^-1/2 I1 + O(tau(q)/sqrt(q)), with I1=int_0^infty erfc(sqrt(pi)u^2)du = pi^(-3/4)Gamma(3/4). Thus I0=pi I1. Errors follow by Möbius inversion and the bounded-variation sum-integral estimate on the b-variable. In particular using one absolute dyadic estimate on only the nonsquares omits a genuine paired diagonal of size Y^-1/2 per character. At balanced Y=sqrt(q) the residual bound is q^(-1/2+o(1)) per character, insufficient when summed absolutely to the desired X^e. No AFE proof of the sphere conjecture follows from this alone.

## 2026-11-28 15:23 UTC — imprimitive diagonal pairing (proved)
For -4n=D f^2, q=|D|, write r=rad(qf) and eta_f=prod_{p|f,p∤q}(1-1/p). Apply the primitive identity for each squarefree d|f at Y/d, after the factor mu(d)chi_D(d)/d. The first sum reassembles to the natural harmonic truncated sum over chi_{-4n}. In its d-expanded form the condition that the original index m=d k is square is equivalent to k=d b^2. Impose exactly the same index condition d k=square in the dual sums. Their combined selected contribution then simplifies *exactly* to
 (pi/sqrt(q)) eta_f sum_{(b,q)=1} erfc(sqrt(pi)b^2 Y/q).
Indeed the denominator d in the complementary cutoff cancels the d in k=d b², while chi_D(d)^2 vanishes precisely at primes shared by d and q. The first-diagonal deficit has main (phi(r)/r)I0/sqrt(Y), the second main eta_f (phi(q)/q)pi I1/sqrt(Y); these are identical since eta_f phi(q)/q=phi(r)/r. Thus matched diagonals, for imprimitive characters, equal sum_{(b,r)=1}b^-2+O(tau(r)/Y+eta_f tau(q)/sqrt(q)). Uniform as an upper bound even if Y/d<1 (the Gaussian identity is exact for all positive Y). It is important to select k=d b², not only squares k=b², in the d-dependent dual series.

### Balanced kernel
At the balanced choice Y=sqrt(q) in a primitive character, the difference between the paired diagonals and the complete natural square sum is exactly
 q^(-1/2) sum_{(b,q)=1} K(b/q^(1/4)),
 K(u)=pi erfc(sqrt(pi)u^2) - (1-exp(-pi u^4))/u^2.
The even smooth function K is integrable, K(0)=pi, and
 K(u)=d/du [pi u erfc(sqrt(pi)u^2)+(1-exp(-pi u^4))/u].
Its Mellin transform in 0<Re s<2 is
 Khat(s)=2(1-s) pi^((2-s)/4) Gamma((s+2)/4)/(s(2-s)).
This exposes the cancellation of the pole of zeta(s) explicitly at s=1; the nonzero value K(0) explains the possible q^-1/2 residual from discrete sampling. The exact residual's Mellin representation is q^-1/2 int Khat(s)q^(s/4)zeta(s)prod_{p|q}(1-p^-s) ds/(2pi i) with 1<Re s<2. As a check, for q a large odd prime the omitted multiples of q contribute O(q^-2) and EM gives residual -pi/(2sqrt(q))+O(q^-2) (take arbitrarily many derivatives in the full smooth sum). Thus the per-character error of order q^-1/2 is genuine, and averaging or off-diagonal cancellation is necessary for this choice.

## 2026-11-28 15:26 UTC — exact fixed-field obstruction in the *complete* nonsquare criterion
The signed contribution from n=t², t odd, to the complete nonsquare harmonic criterion is C sqrt(X)+O(log(2X)), with
 C=12 [ pi/(4 L(2,chi_{-4})) - pi²/(7 zeta(3)) ] < 0.
Indeed L(1,chi_{-4t²})=(pi/4) prod_{p|t}(1-chi_{-4}(p)/p), and the complete square harmonic part is (pi²/8) prod_{p|t}(1-p^-2). Average each product over odd t<=T=sqrt(X) by divisor inversion. For the first product the mean (per odd integer) is 1/L(2,chi_{-4}), with total summation error O(log T). For the second product the mean is 8/(7 zeta(3)), with O(1) total error. Weight c(t²)=24. The sign is rigorous without detailed decimal estimates: L(2,chi_{-4})>1-1/9=8/9 and zeta(3)<5/4; hence first term <9pi/32<1, whereas second >4pi²/35>1. The fixed primitive conductor 4 alone therefore contributes order sqrt(X) to a total conjecturally of size X^e. No proof that splits into fundamental discriminants and bounds them separately in absolute value can establish that criterion; cancellation among different fundamental discriminants is essential.
