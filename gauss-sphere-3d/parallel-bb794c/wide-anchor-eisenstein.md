# Wide time average, continuous poles, and the closed-ball boundary

Let \(R>1\), \(W\in C_c^\infty((2,3))\), \(\int W=1\). Divide the anchor weight \(R^{-1}W(a/R)\) by \(Z_R=R^{-1}\sum_{a\in\mathbb Z}W(a/R)=1+O_{A,W}(R^{-A})\). The anchored positive packets have determinant \(d=a^2-|\mathbf x|^2\), so \(q=d/R^2\) belongs to a fixed compact subinterval of \((3,9)\). Their radial indicator is \(\sqrt d\sinh w\le R\). At every anchor this counts each point of the fixed ball once, irrespective of which integer \(a\) was used. The determinant is positive even at \(\mathbf x=0\).

Set
\[
 H(q,\rho)=\int_{\sqrt q}^{\sqrt{1+q}}W(x)
       \sin\!\bigl(\rho\operatorname{arcosh}(x/\sqrt q)\bigr)\,dx .
\]
The radial spherical multiplier at determinant \(d\) is \(4\pi H(q,\rho)/(Z_R\rho\sqrt d)\). Throughout the proof, use
\[
 H(q,\rho)=\int_0^1
 W(\sqrt{q+y^2})\,{y\over\sqrt{q+y^2}}\,
 \sin\!\bigl(\rho\operatorname{asinh}(y/\sqrt q)\bigr)\,dy .
\]
This displays smooth, compact \(q\)-support even at the origin of the radial kernel, and each scaled \(q\)-derivative costs \(O_j((1+|\rho|)^j)\) on bounded horizontal strips in \(\rho\). The quotient at zero is continuous.

## Spectral multiplicities and the determinant series

The [unscaled Eisenstein packet formula](continuous-spectrum.md) gives \(P_d(E_1(\cdot,1+i\rho))=2^{-i\rho}P_d(E_\infty(\cdot,1+i\rho))\), because the local counts satisfy \(\rho_{2^k}(-d)=2N_{2^{k-1}}(d)\). The degree-one packet is the basepoint with stabilizer four, hence the same relation holds at the basepoint. Their point-packet products on the real line coincide. The infinity cusp has translation lattice \((1+i)\mathbb Z[i]\), area 2, and residual rotation of order 2. Cusp 1 has the full Gaussian translation lattice, area 1, and the same residual rotation order. Thus their quotient cross sections at height one have areas \(A_\infty=1,A_1=1/2\). Replacing height \(y\) by \(y/\sqrt{A_{\mathfrak a}}\) normalizes its cross section to area one and multiplies the unscaled \(E_{\mathfrak a}(z,s)\) by \(A_{\mathfrak a}^{-s/2}\). At \(\Re s=1\) this accounts for the multiplier \(1/A_{\mathfrak a}\) on its point-packet product in the \(d\rho/(4\pi)\) measure. The combined real measure for the common unscaled product is consequently \(3d\rho/(4\pi)\).

Put \(\chi=\chi_{-4}\). The remaining factor depending on \(d=2^v u\), \(u\) odd, after cancellation of \(\sqrt d\), has Dirichlet series
\[
 F_\rho(z)=\zeta(z-i\rho/2)L(z+i\rho/2,\chi)
    -2^{-i\rho}\zeta(z+i\rho/2)L(z-i\rho/2,\chi).
\]
Indeed the first divisor branch has coefficients \(d^{i\rho/2}\sum_{a\mid u}\chi(a)a^{-i\rho}\). The second has the further factor \(-\chi(u)2^{-i\rho(v+1)}\), and \(\chi(u)\chi(a)=\chi(u/a)\). Summing the \(v\) geometric series exactly fills the omitted 2-factor in each zeta series. At each real \(\rho\ne0\) the two possible poles are \(z=1\pm i\rho/2\); they coalesce at zero, where the formula as a whole vanishes. The pre-Mellin scalar factor is
\[
 {3\over Z_R}\,{\zeta(i\rho)\zeta(-i\rho)(1-2^{i\rho})
                 \over \rho L(1+i\rho,\chi)L(1-i\rho,\chi)} .
\]

For \(0<\delta<1\), consider the full interval \(|\rho|\le R^{1-\delta}\). Move the \(z\) Mellin contour of \(H\) to \(-B\). Its horizontal band is \(|\Im z|\ll(1+|\rho|)R^\eta\) by the displayed derivative bounds, for arbitrarily small fixed \(\eta\). The degree-two product on the shifted line costs at most a fixed polynomial times \(((1+|\rho|)^2 R^{2\eta})^B\), by the two degree-one functional equations or fixed-conductor convexity. Multiplication by \(R^{-2B}\) gives arbitrary savings if \(\eta<\delta/2\); the Mellin tail is estimated on that same line, taking its derivative order after \(B\). The prefactor on the real line has polynomial growth, uniformly at zero. The same calculation for each scalar *cuspidal* determinant \(L\)-series crosses no poles and is negligible to every order, even on arbitrary subsets of these spectral parameters. The real Eisenstein argument below needs the complete low interval across the origin.

## Exact pole computation

After taking the positive pole \(1+i\rho/2\), the Mellin integral on its dyad is replaced by the full compact integral
\[
 J(\rho)=\int_0^\infty q^{i\rho/2}H(q,\rho)\,dq
  =\int W(x)\int_0^1 {y\over i}
       \big((x+y)^{i\rho}-(x-y)^{i\rho}\big)\,dy\,dx .
\]
Here \(q=x^2-y^2\), and both \(x\pm y\) stay positive. Integration by parts in \(x\) shows arbitrary rapid decay of \(J\) on each bounded horizontal strip; the same is true of its derivatives. The negative pole contribution, after \(\rho\mapsto-\rho\), equals the positive pole integral. The sign from the sine and the factor \(-2^{i\rho}\) cancel the change from the prefactor. With the tail \(|\rho|>R^{1-\delta}\) restored to both residue integrals at negligible cost, their sum is
\[
 {6 R^2\over Z_R}\int_{\mathbb R} R^{i\rho}J(\rho)
 {\zeta(i\rho)\zeta(-i\rho)(1-2^{i\rho})
        \over \rho L(1-i\rho,\chi)}\,d\rho .
\]
At zero the quotient is regular. Shift upward to any fixed height \(b>1\), keeping \(\Re(1-i\rho)\ge1\); the initially exceptional boundary \(\Re=1\) admits the usual one-line bound for reciprocal Dirichlet \(L\). The only pole crossed is \(\rho=i\), with \(\operatorname{Res}\zeta(-i\rho)=i,\ \zeta(i\rho)=-1/12,\ 1-2^{i\rho}=1/2\). Define
\[
 I_W=\int W(x)\int_0^1 y\big((x-y)^{-1}-(x+y)^{-1}\big)\,dy\,dx .
\]
Since \(J(i)=i I_W\), the full low continuous spectrum contributes
\[
                 {\pi R\over2 Z_R L(2,\chi)} I_W+O_{A,\delta,W}(R^{-A}).
\]
With \(F(q)=\int_{\sqrt q}^{\sqrt{q+1}}W(x)\sqrt{x^2-q}\,dx\), direct substitution gives \(I_W=\int F(q)\,dq/q\). The secondary term cancels its negative counterpart from the constant spectral projection exactly. Incomplete pieces of the bounded real spectrum need not individually enjoy this cancellation.

## Boundary convention and the high spectrum

At any fixed geometric radius squared \(X=R^2\), one can smooth the radial upper bound by averaging \(R'\) over \((R,R+\epsilon)\) contained in the gap before the next strictly larger attained integer squared norm. Leave the time-anchor scale at \(R\). This reproduces the exact *closed* ball, including points on the sphere. As \(\epsilon\downarrow0\), the low spectral transform and the residue integrals tend by dominated convergence to the sharp ones; no radial-derivative dependence enters their low-frequency estimates. This defines the high-spectral remainder with a specified one-sided summation at a jump. Alternatively replace \(X\) at the start by \(\lfloor X\rfloor+1/2\); the count is unchanged, and changing back the continuous volume costs \(O(R)\), acceptable for the conjecture. The all-orders low-spectrum identity with main volume at the *exact* \(R\) uses the first convention.

At high frequency the scalar transform can recover the ordinary Euclidean phase. For the outgoing leading endpoint, the Mellin variable \(\tau\) and the positive squared radius variable \(d\) have leading joint phase
\[
 2r\operatorname{asinh}(R/\sqrt d)+\tau\log(cnd)
       -\sum_{\pm}(\tau\pm r)\log(|\tau\pm r|/e).
\]
Its stationary equations give \(a=\sqrt{R^2+d}=r/\sqrt{cn}\) and \(\tau=R\sqrt{cn}\); in particular \(1/3<\tau/r<1/2\). The stationary value equals \(2\tau\), independent of \(r\), because \(2\operatorname{asinh}(R/\sqrt d)=\log((a+R)/(a-R))\). This calculation identifies the high-frequency carrier but does not estimate its signed sum.

## A linear gap up to the first returned square root

Write \(\alpha=\inf\operatorname{supp} W>2\). For **each fixed** \(0<\kappa<\pi\alpha\), the low-spectrum assertions above, including the all-orders remainder, hold for \(|r|=|\rho|/2\le\kappa R\). It suffices to extend the preceding argument across \(R^{1/2}\le r\le\kappa R\). The Dirichlet series of a scalar cusp is level four. Its gamma quotients have leading Mellin phase
\[
 g(\tau,r)=-\sum_{\pm}(\tau\pm r)\log(|\tau\pm r|/e)
                  +\tau\log(\pi^2)
\]
away from their bounded-argument strips. Indeed the level factor \(4^{(1-2s)/2}\), the two \(\Gamma_{\mathbb R}\)'s and the halves of the ordinary gamma arguments give \(4\pi^2/4=\pi^2\). Each returned zeta/Dirichlet product on the continuous side has the same total conductor four, with shifts \(\pm i r\); its conductor powers depending purely on \(r\) have modulus one on the real line.

After the determinant FE, for \(n\ge1\) take \(y\in[0,1]\) in the exact physical integral above. Set \(p=\log q,\ x=\sqrt{q+y^2}\). The \(p,\tau\) phase apart from lower-order Stirling symbols is
\[
 \Phi=\tau\log(\pi^2 n R^2 q)-\sum_{\pm}(\tau\pm r)\log(|\tau\pm r|/e)
                    \ \pm 2r\operatorname{asinh}(y/\sqrt q).
\]
For \(|\tau|>0.6r\), integration by parts in \(p\) first gives arbitrarily many powers of \(1/(r+|\tau|)\) since \(\Phi_p=\tau\mp r y/x\) and \(0\le y/x<1/2\). This step treats both gamma edges with their exact gamma ratios, which are independent of \(p\) and have polynomial growth there. Insert smooth cutoffs of \(\tau/r\) with overlap in \((0.55,0.6)\). On the remaining compact band the gamma arguments are \(\gg r\), so uniform differentiated Stirling applies. A joint stationary point requires
\[
                   \tau=\pm r y/x,\qquad \pi^2 nR^2q=r^2-\tau^2
       \quad\Longrightarrow\quad r=\pi R x\sqrt n .
\]
For \(r\le\kappa R\) there is a fixed gap. Quantitatively, if \(|\Phi_p|/r\) is below a sufficiently small constant depending only on \(\kappa,W\), then \(1-(\tau/r)^2=q/x^2+O(|\Phi_p|/r)\), hence \(\Phi_\tau=\log(\pi^2 nR^2q/(r^2-\tau^2))\) has a fixed positive lower bound. All derivatives of order at least two of \(\Phi/r\) in \((p,\tau/r)\) are bounded. The only potentially large first derivative, of size \(O(\log(nR))\), causes no difficulty in the nonstationary vector field \(\nabla(\Phi/r)/|\nabla(\Phi/r)|^2\). Thus on this joint integral nonstationary integration by parts gives any power of \(r^{-1}\), uniformly also at \(y=0\) and \(\tau=0\). The parameter \(y\) is never differentiated.

For a direct truncation argument, shift first to the fixed line \(\Re z=-B\). On \(|\tau|\ll(1+r)R^\eta\), every \(n>R^{4\eta}\) gains \((r^2R^{2\eta}/(nR^2))^B\) against the polynomial terms. The remaining frequency tails on the same line follow from integration by parts in \(p\) before joint stationary analysis. Taking \(B\) large relative to the target error, retain \(n\le R^{4\eta}\), on which all amplitudes on the shifted line have polynomial growth in \(R\) and the preceding joint integrations absorb it. Near the gamma edges fixed \(p\)-derivatives of the exact amplitude cost only a polynomial depending on \(B\), with power independent of the derivative order since the gamma quotients do not involve \(p\). The scalar counts and remaining prefactors have polynomial growth. The positive and negative Eisenstein residues retain the previous all-orders evaluation, because their omitted real tails start at a fixed multiple of \(R\). This proves the claimed linear gap.

Taking \(W\) with support inside \((A,A+1)\) for any fixed \(A>2\) moves the first returned stationary frequency to at least \(\pi A R\). The physical inequality remains the same. The set of high spectral parameters and the constants of the gap estimate depend on this choice of time anchor.
