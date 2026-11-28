# All integral signed cuspidal packets from two initial periods

Take the weight \(-1\) scalar theta lift at the zero discriminant class and use the point and plane periods of [the signed functional equation](two-sign-packet-functional-equation.md). Let \(u\) be a joint eigenfunction of the odd split-prime Hecke operators on the Bianchi quotient with real parameter \(\rho=2r\ne0\). Use the split-prime correspondence
\[
 P_{pn}(u)=P_n(H_\pi u),\qquad p=\pi\bar\pi\equiv1\pmod4,\quad p\nmid n,
                                                                    \tag{1}
\]
for the unnormalized degree \(p+1\) double coset. The two initial signed coefficients are
\[
 A_1=\frac{\sqrt\pi}{2ir}P_1(u),\qquad
 B_1=\frac{1}{4\sqrt\pi}\Pi_1^-(u).
\]
For all \(n\ge1\) let \(A_n=\sqrt\pi P_n(u)/(2ir\sqrt n)\) and \(B_n=\Pi_n^-(u)/(4\sqrt{\pi n})\). If the scalar lift is nonzero, there exists one normalized Hecke system \(\lambda\) of conductor four and central character \(\chi=\chi_{-4}\) such that for every odd \(n\)
\[
 A_n+B_n=(A_1+B_1)\lambda(n),\qquad
 B_n-A_n=(B_1-A_1)\chi(n)\lambda(n).                               \tag{2}
\]
If the lift vanishes then all the periods in this assertion vanish. In particular \(\chi(n)=1\) implies
\[
 P_n(u)=\sqrt n\,\lambda(n)P_1(u),\qquad
 \Pi_n^-(u)=\sqrt n\,\lambda(n)\Pi_1^-(u).
\]
When \(\chi(n)=-1\), the two seeds are exchanged:
\[
 P_n(u)=\frac{ir}{2\pi}\sqrt n\,\lambda(n)\Pi_1^-(u),\qquad
 \Pi_n^-(u)=\frac{2\pi}{ir}\sqrt n\,\lambda(n)P_1(u).
\]
No condition on the number or size of inert prime squares in \(n\) is required. The initial point period is \(P_1(u)=u(I)/4\) under the projective stabilizer convention. The initial signed plane period is finite for cusp forms. The statement concerns the discrete cuspidal lift; Eisenstein plane periods with rational ends are a separate regularization problem.

### The scalar level and the two reflection eigenvalues

The discriminant group for \(t^2-x^2-y^2-z^2\) is \((\mathbb Z/2)^4\), of level four, with even signature \(-2\). On \(\Gamma_0(4)\) its zero Weil basis vector transforms by a real character modulo four. That character is odd: at \(-I\) the Weil action on the zero component is minus one by the signature. Hence its character is exactly the primitive \(\chi_{-4}\); the dual Weil convention gives the same answer. For the general formula see the section on the Weil representation in [Müller and Scheithauer, The invariants of the Weil representation of SL₂(ℤ), §3](https://www.mathematik.tu-darmstadt.de/media/algebra/homepages/scheithauer/publications/invariants.pdf). The scalar lift is cuspidal as in the signed-functional-equation note, since the nonzero isotropic terms unfold against the ambient cuspidal horospherical average and the zero vector integrates against the constant. Its archimedean eigenvalue \(1/4+r^2\) and its scalar weight are fixed throughout. Primitivity of its central character forces the full space at this level to be new. The unramified Hecke algebra therefore has one-dimensional simultaneous eigenspaces at fixed weight and parameter, by newvector multiplicity and strong multiplicity one.

Let \(\mathcal R f(z)=f(-\bar z)\). The complex-linear endomorphism \(J=(ir)^{-1}\mathcal R R_{-1}\), with \(R_{-1}\) the Maass raising operator, preserves this space and commutes with its Hecke operators at odd primes. This also follows directly from the real-matrix representatives \(pz,(z+j)/p\), since reflection replaces \(j\) by \(-j\) and the character is real. The two Whittaker raising factors are \(-1,r^2\), so on the signed Fourier data
\[
                    (A_n,B_n)(Jf)=(-B_n,-A_n)(f).
\]
A simultaneous eigenfunction therefore has precisely one of the signs \(B_n=\pm A_n\) for every \(n\), since \(J^2=1\) on both rows. Also \(A_1\ne0\) for each such eigenfunction, by the newform normalization. One can see this last fact directly from the positive and negative Hecke recurrences (including \(U_2\)) and the reflection identity: vanishing of the first positive coefficient would kill both rows at every index.

The antilinear operation \(C f(z)=\overline{f(-\bar z)}\) also preserves scalar weight, level and character. For real \(r\) the two Whittaker functions on the positive argument are real. Hence
\[
 (A_n,B_n)(Cf)=(-\overline{A_n},\overline{B_n})(f).
\]
It follows that \(f\) and \(Cf\) have opposite reflection signs. Their unramified normalized eigenvalues are \(\lambda_f(n)\) and \(\overline{\lambda_f(n)}=\chi(n)\lambda_f(n)\) for odd \(n\); the equality follows from unitarity and the \(GL_2\) contragredient relation with the central character. Thus \(Cf\) realizes the quadratic-twist partner. In particular these two newvector lines are distinct even if neither has a conveniently chosen nonzero eigenvalue at a specified inert prime.

### Separating the split-prime spectrum

Expand the scalar lift in its finite-dimensional newspace at the given parameter. Write \(c_f\) for the coefficient of each contributing form, normalized by \(A_1(f)=1\). The usual odd Hecke recurrence gives \(A_n(f)=\lambda_f(n)\), also from the Fourier coefficient at one of \(T_nf\). If \(p\equiv1\bmod4\), let \(\beta_p\) be the eigenvalue of \(p^{-1/2}H_\pi\) on \(u\). Equation (1), with the factor \(p^{-1/2}\) coming from the normalization of \(A_n\), gives
\[
 \sum_f c_f(\lambda_f(p)-\beta_p)\lambda_f(n)=0
              \qquad ((n,2p)=1).
\]
Distinct newform Hecke characters are linearly independent on the algebra away from \(2p\). In detail, strong multiplicity one distinguishes every pair at an allowed prime, so products of linear polynomials in those Hecke operators separate any one of this finite list. They expand in the \(T_n\) with \((n,2p)=1\). Applying that linear combination to the last identity proves \(\lambda_f(p)=\beta_p\) for every contributing form. This step never divides by \(\beta_p\) or by a column of packet values.

For two contributing normalized systems \(f,g\), consider the incomplete Rankin–Selberg products (omitting 2)
\[
 Z_{fg}(s)=L^{(2)}(s,f\times\widetilde g)
                  L^{(2)}(s,f\times(\widetilde g\otimes\chi)).
\]
At split primes \(Z_{ff},Z_{fg}\) have the same Euler factors, since the trace and determinant of their respective Satake parameters agree. At each inert prime the two local linear factors for the same pair of Satake roots combine into \((1-(\alpha\beta)^2p^{-2s})^{-1}\). The quotient of the products over all such inert primes converges absolutely and has no zeros in a neighborhood of \(s=1\), by the bound \(|\alpha|,|\beta|\le p^{7/64}\), since \(4(7/64)<1\). Consequently \(Z_{fg}\) has a pole at one, just as \(Z_{ff}\) does. Here the second factor of \(Z_{ff}\) is nonzero at one by Rankin–Selberg nonvanishing on the unit line, and omission of the local factor at 2 does not alter a pole there. The Rankin–Selberg pole criterion implies that \(g\) is \(f\) or its \(\chi\)-twist. The pole and nonvanishing method is the one in [Arthur and Clozel, Chapter 3 §3](https://www.claymath.org/library/cw/arthur/pdf/30.pdf), and the bound toward Ramanujan is given by [Blomer and Brumley](https://annals.math.princeton.edu/wp-content/uploads/annals-v174-n1-p18-p.pdf).

Choose the member of this pair with \(A=B\) to define \(\lambda\); its partner has \(A=-B\). The member chosen this way need not occur in the original expansion if that expansion contains just its partner. Taking the sum and difference of the two coefficient rows now gives (2). At the ramified prime the normalized newform operator \(U_2\) takes \(\sqrt n c(\pm n)\) to \(\sqrt{2n}c(\pm2n)\) on both rows. Thus at \(n=2^a n_0\) with \(n_0\) odd, the right sides of (2) computed at \(n_0\) acquire respectively the factors \(\lambda(2)^a\) and \(\overline{\lambda(2)}^{\,a}\), with zeroth powers interpreted as one.

For a returned determinant \(n=|X-t^2|\), this reduces the two odd residue classes to the two fixed periods and normalized \(GL_2/\mathbb Q\) Hecke coefficients. It keeps the actual value and sign of that coefficient. In particular a small or vanishing coefficient at a specified determinant gives no inverse estimate for the basepoint. At the scalar basepoint the full local Weyl mass remains of order the cube of the spectral scale, so concentration of its contributing spectrum on a smaller set does not by itself supply cancellation in the remaining spectral sum.

### Resolving the other cusp in the functional equation

For the unitary scalar slash action let \(S=\left(\begin{smallmatrix}0&-1\\1&0\end{smallmatrix}\right)\) and \(W_4=\left(\begin{smallmatrix}0&-1\\4&0\end{smallmatrix}\right)\). Directly
\[
                    (F_0|S)(z)=(F_0|W_4)(z/4).
\]
Hence the rational-frequency coefficient at \(j/4\) or \(-j/4\) of the zero source row after its \(S\)-transformation is the corresponding integral \(j\) or \(-j\) coefficient of the Fricke transform. Its unitary \(A,B\) normalizations acquire \(1/2\) from the positive square root, so the transformed Dirichlet series is \(4^s L^{W_4}(s)/2\). Here the archimedean weight slash factor is already included in \(F_0|S\); the finite Weil row is read with the convention of the functional-equation note. The Fricke operator conjugates the odd \(T_p\) to \(\chi(p)T_p\), taking each of the two newvector lines to its partner by strong multiplicity one. It is unitary with a unit-modulus pseudo-eigenvalue when the forms are normed equally. Thus the scalar FE needs the same two Hecke systems at the other cusp. No bound for each individual nonzero discriminant component is required after combining the exact \(S\)-row.

### Exclusion of the Bianchi level-new subspace at the basepoint

Write \(\lambda=1+i\), \(G=\mathrm{PSL}_2(\mathbb Z[i])\), \(L=\mathbb Z[i]^2\), and let \(\Lambda\) be the inverse image of the special line spanned by \((1,1)\) in \(L/\lambda L\). The group \(\Gamma^+\) fixes the adjacent homothety classes of \(L,\Lambda\). Put
\[
 B=\begin{pmatrix}1&0\\1&\lambda\end{pmatrix},\qquad
 w=\begin{pmatrix}1&1\\1&1+\lambda\end{pmatrix}.
\]
Then \(B^{-1}w\in\mathrm{SL}_2(\mathbb Z[i])\), \(wL=\Lambda\), and \(w^2/\lambda=\left(\begin{smallmatrix}1-i&2-i\\2-i&4\end{smallmatrix}\right)\in\Gamma^+\). It follows that \(w\) normalizes \(\Gamma^+\) by exchanging the two lattice classes. For an even-trace integral Hermitian \(A=\left(\begin{smallmatrix}a&z\\\bar z&c\end{smallmatrix}\right)\) with determinant \(2m\), \(a\equiv c\pmod2\) and \(z\equiv a\pmod\lambda\) because the Gaussian norm reduced modulo two is reduction modulo \(\lambda\). Thus \(B^{-1}A(B^*)^{-1}\) is integral with diagonal entries \(a,(a+c-2\Re z)/2\). Conversely \(BCB^*\) has even trace for every integral Hermitian \(C\). Conjugation by \(w\) therefore bijects all positive integral Hermitian \(C\) of determinant \(m\) with the positive even-trace forms of determinant \(2m\), on hyperbolic points and stabilizers for \(\Gamma^+\). Unfolding the finite index from \(\Gamma^+\) to \(G\) gives
\[
 P_{2m}(u)=P_m^{G,\mathrm{all}}\big(\operatorname{Tr}_{\Gamma^+}^{G}(u\circ w)\big).
\]
In particular if \(u\) is orthogonal to the oldforms and their \(w\)-translate, all its even positive periods vanish.

There is a direct local argument implying all periods of this discrete cuspidal eigenfunction then vanish, independently of the split-prime calculation. The operator \(U_2f=2^{-1/2}\{f(z/2)+f((z+1)/2)\}\) has zero kernel on the full scalar level-four, character-\(\chi\) space. If it killed \(f\), then \(f|T=-f\) for \(T:z\mapsto z+1/2\). The matrix \(\gamma=\left(\begin{smallmatrix}1&0\\4&1\end{smallmatrix}\right)\) acts on \(f\) by \(+1\), but \(T\gamma T^{-1}=\left(\begin{smallmatrix}3&-1\\4&-1\end{smallmatrix}\right)\) would have to act both by \(+1\) from conjugation and by \(\chi(-1)=-1\) from automorphy. Thus \(f=0\). As established above, on the fixed tempered cuspidal eigenspace the positive Fourier coefficients alone determine the form, by reflection and the linear independence of its newform characters. The positive coefficients of \(U_2F_0\) are all zero by \(P_{2m}(u)=0\), so \(U_2F_0=0\), hence \(F_0=0\). In particular \(u(I)=4P_1(u)=0\) on this entire level-new subspace. This argument is for real \(r\ne0\); the endpoint \(r=0\) and any exceptional spectrum are distinct cases.

In fact normalized \(U_2\) preserves the scalar Petersson norm. Write \(G_0=\Gamma_0(4),H_0=\Gamma_0(8),a=\mathrm{diag}(1/2,1)\), and \(G'=aG_0a^{-1}\). Then \(G'\cap G_0=H_0\) has index two in each. The half translation \(T\) normalizes \(G_0,H_0\), and \(f|T\) agrees with the character of \(f\) on \(H_0\) but changes sign relative to it for the indicated \(\gamma\in G_0\). Thus \(f,f|T\) have equal \(H_0\)-norms and zero \(H_0\)-inner product, by the change of variables \(\gamma\) on that quotient. With \(h=(f+f|T)/\sqrt2\) we have \(U_2f=h|a\), giving
\[
 \|U_2 f\|_{G_0}^2=\tfrac12\|h\|_{H_0}^2
     =\tfrac12\|f\|_{H_0}^2=\|f\|_{G_0}^2 .
\]
Consequently the two ramified eigenvalue factors in the formula for \(2^a n_0\) have absolute value exactly one.

For a cusp eigenfunction at \(r=0\), the weight \(-1\) raising norm identity gives \(R_{-1}F_0=0\). Hence \(F_0=y^{1/2}\overline{g(z)}\) with \(g\) holomorphic of weight one and character \(\chi\), cuspidal at every cusp. This space vanishes: the square of any nonzero such form would be a trivial-character level-four holomorphic form of weight two, vanishing at least twice at infinity, while its valence total is \(2[\mathrm{SL}_2(\mathbb Z):\Gamma_0(4)]/12=1\). At a nonzero complementary parameter the transferred eigenvalue is strictly below the lower bound \(1/4\) for this weight, so the lift also vanishes. The conclusion about invisibility of the level-new cuspidal spectrum at the basepoint covers these endpoint cases as well.

There is a stronger elementary description covering the full theta kernel. If \(L_E\) denotes the entire even-trace Hermitian lattice, then
\[
 wL_Ew^*=\mathrm{Herm}_2(\mathbb Z[i])\cap\lambda M_2(\mathbb Z[i]).
\]
Indeed reduction of \(w\) modulo \(\lambda\) is the all-ones matrix, so each entry of the transformed form is zero modulo \(\lambda\). For diagonal integers this is evenness. Both lattices have index eight in the full integral Hermitian lattice: the real determinant of \(H\mapsto wHw^*\) is \(|\det w|^4=4\), and \(L_E\) originally has index two. Since the right-hand lattice is stable under the full Picard group, \(w^{-1}Gw\) stabilizes the original Lorentz lattice and contains \(\Gamma^+\) with index three. Every signed lattice packet, also with its natural normal differentiation when kept equivariant, can therefore be formed on this single conjugate full-level quotient. The orbit measures on the smaller group push down by the finite group trace, retaining the stabilizer weights. This statement uses no spectral decomposition or convergence of unregularized Eisenstein plane periods.

The basepoint trace factor can be checked directly even for an arbitrary smooth function on the smaller quotient. Let \(p=wI w^*/\sqrt2\). Before normalization its Hermitian matrix is \(\left(\begin{smallmatrix}2&3-i\\3+i&6\end{smallmatrix}\right)\). The row operation \(g=\left(\begin{smallmatrix}1&0\\-1&1\end{smallmatrix}\right)\) sends it to \(A'=\left(\begin{smallmatrix}2&1-i\\1+i&2\end{smallmatrix}\right)\). The matrix \(M=\left(\begin{smallmatrix}0&1\\-1&1\end{smallmatrix}\right)\) fixes \(A'\) and acts as a three-cycle on the projective lines over \(\mathbb F_2\). Thus the stabilizer of \(p\) in \(G\) meets all three left cosets of \(\Gamma^+\), and \(\operatorname{Tr}_{\Gamma^+}^G(U\circ w)(p)=3U(I)\). This works for the full spectral resolution; separately evaluated Eisenstein plane periods still require their proper definition.
