# The ramified angle of the basepoint distribution

Fix positive real spectral parameter \(r\), weight \(-1\), central character \(\chi_{-4}\), and an odd split-prime packet. Write \(C f(z)=\overline{f(-\bar z)}\). Its two classical newvector lines have representatives \(f,Cf\) of unit norm and \(c_f(1)>0\), where \(c\) is the unscaled Whittaker coefficient. Write \(z=\lambda_f(2)=e^{i\vartheta}\), and \(b_f=c_f(1)G_f(I)/r\). Take one representative of each pair, keeping all Bianchi multiplicities on that packet. These statements use the full split-Hecke projection, justified in [the two-seed calculation](two-seed-hecke-packets.md) and [the projection calculation](theta-projection-and-half-cusp.md).

## An exact positive measure

The integral Gaussian at the basepoint satisfies \(\Theta(-\bar z,I)=\overline{\Theta(z,I)}\), and reflection preserves the classical measure and quotient. Consequently \(b_{Cf}=\overline{b_f}\). The positive-first-coefficient Fricke identity gives \(f|W_4=-i z^{-2}Cf\). Its complete form follows by matching odd Hecke systems, then its scalar by matching the coefficient at one. On the other hand \(\Theta_I|W_4=i\Theta_I\). The Petersson inner product is linear in its first variable, hence
\[
 b_f=-z^2\overline{b_f},\qquad b_f=i z\,c,\quad c\in\mathbb R .
\]
By adjunction at determinant one,
\[
 \mu_{\mathcal P}:=b_f+b_{Cf}
   =\frac{\sqrt\pi}{8r}\sum_{u\in\mathcal P}|u(I)|^2\ \ge0 .
\]
In particular each individual \(\operatorname{Re} b_f\ge0\). Define \(U_a(\cos\theta)=\sin((a+1)\theta)/\sin\theta\) by continuity at the two endpoints. For every \(a\ge0\),
\[
 b_f\lambda_f(2)^a+b_{Cf}\lambda_{Cf}(2)^a
                  =\mu_{\mathcal P} U_a(\cos\vartheta).             \tag{1}
\]
This is polynomial and holds even if \(\sin\vartheta=0\). The factor \(\lambda_f(n)\) is common to both rows whenever \(n\) is odd and \(\chi(n)=1\). In particular the weighted Gram matrix of any combination of odd square indices has a nonnegative measure once the two lines are collected.

Combining (1) with the [weighted first moment](basepoint-weighted-hecke-law.md) at \(d=2^a\) determines the limiting ramified-angle marginal. For nonzero smooth \(W\ge0\) supported in \((1,2)\), normalize the measure \(\sum_{\mathcal P}\mu_{\mathcal P}W(r/K)\) by its own total mass, and take \(\theta=\arccos(\operatorname{Re}z)\in[0,\pi]\). Its weak limit has density
\[
 \frac2\pi\sin^2\theta\,\frac{6}{9-8\cos^2\theta}\,d\theta.          \tag{2}
\]
Indeed the moment of \(U_a\) is \(0\) for odd \(a\) and \(2^{-a/2}\) for even \(a\). The \(U_a\) are orthonormal for the sine-squared measure. Their generating function \((1-2s\cos\theta+s^2)^{-1}\), averaged at \(s=\pm 2^{-1/2}\), gives (2). Polynomial approximation on the compact interval proves uniqueness and weak convergence.

One consequence valid on a slowly shrinking interval is
\[
 \sum_{\substack{\mathcal P\\ |\sin\theta|\le c/\log K}}
          \mu_{\mathcal P}W(r/K)\ll_{c,W} K^2(\log K)^{-3}.
\]
At the endpoint \(0\) use the positive test \(|\sum_{j=0}^L(j+1)U_j(\cos\theta)|^2/L^6\), with \(L\) a sufficiently small constant times \(\log K\). Its lower bound is an absolute positive constant on \(0\le\theta\le 2c/\log K\) and its integral against (2) is \(O(L^{-3})\) by orthogonality and boundedness of the density quotient. Its coefficients in the \(U_a\) basis have polynomial \(\ell^1\)-norm by the product formula. In the weighted first moment choose \(2^{2L}\le K\), so all errors divided by \(K^2\) cost \(O(K^{-1+\epsilon}\operatorname{polylog} K)\). Use \((-1)^jU_j\) at the other endpoint.

## The plane seed controls division by the sine

Every \(F_u\) from this packet lies on the Fricke \(i\) line spanned by \(f-z^{-2}Cf\). The positive first Fourier coefficient of this line is \(c_f(1)(1-z^{-2})\). On this normalization \(c_f(-1)=\pm c_f(1)/(ir)\), and its conjugate has the opposite sign, by Maass reflection. Thus the negative first coefficient of the same line is \(c_f(-1)(1+z^{-2})\). Using the positive and negative seed coefficient formulas of the projection calculation gives, when \(\sin\vartheta\ne0\),
\[
 |\Pi^-_1(u)|=\frac{2\pi}{r}|\cot\vartheta|\ |P_1(u)|
             =\frac{\pi}{2r}|\cot\vartheta|\ |u(I)|.
\]
Here \(\Pi^-_1\) is the unnormalized integral over the full signed packet of planes, and \(P_1(u)=u(I)/4\). Consequently
\[
 \mu_{\mathcal P}\cot^2\vartheta
     =\frac r{2\pi^{3/2}}\sum_{u\in\mathcal P}|\Pi^-_1(u)|^2 .
\]
At an exact endpoint, the positive coefficient of the entire image line vanishes. Every affected \(u\) has \(u(I)=0\). The reverse projection of either newform expands in this same Bianchi packet, so \(G_f(I)=0\) and \(b_f=0\). The plane seed need not vanish there.

The [truncated plane large sieve](truncated-spacelike-offset.md) at the fixed determinant one gives \(\sum_{r\asymp K}|\Pi^-_1(u)|^2\ll K^{1+\epsilon}\) for the untruncated cusp periods. One can take the ambient height cutoff at \(Y=K^{10}\). In each cusp horosphere every cusp form has only nonzero two-dimensional torus frequencies. At \(y\ge Y\) the decaying \(K_{2ir}(c|\nu|y)\) solutions decrease exponentially. Their values beyond \(Y\), relative to the \(L^2\) masses on \(Y/2<y<3Y/4\), and their fixed derivatives are \(O(e^{-c|\nu|Y})\) times polynomial factors for \(r\ll K\). This follows uniformly by the decaying large-argument Bessel expansion since \(Y\gg K^2\). Cauchy in \(\nu\) makes the bound uniform in the horizontal coordinate without requiring individual Fourier coefficient bounds. The number of cusp forms on the dyad grows polynomially and the total area of the fixed plane packet is finite. Thus replacing the height-cutoff periods by the full cusp periods costs arbitrary negative powers.

Adding the point estimate \(\sum\mu_{\mathcal P}\ll K^2\) shows \(\sum_{\sin\vartheta\ne0}\mu_{\mathcal P}/\sin^2\vartheta\ll K^{2+\epsilon}\) on the dyad. Since \(|b_f|=\mu_{\mathcal P}/(2|\sin\vartheta|)\) away from the endpoints and is zero at them, it follows for every \(0<\delta\le1\) that
\[
       \sum_{\substack{r_f\asymp K\\
                   |\operatorname{Im}\lambda_f(2)|\le\delta}} |b_f|
                  \ll_\epsilon \delta K^{2+\epsilon}.               \tag{3}
\]
This estimate does not require a local equidistribution assertion at polynomially shrinking scales. It concerns the ramified newvector weight. A bound of the size conjectured for the original integral sphere does not follow from (1)–(3) alone.
