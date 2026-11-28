# Three growing angular sectors at conjectural scale

Use the notation of the [full sharp angular integral](all-fixed-angular-frequencies.md). On dyads \(h\asymp A,\ j\asymp V,\ |k|\le P\), the contribution for one solution of \(w^2+N(k)=jh^2\), before multiplicity, is \(O_\epsilon(t^{1+\epsilon}/V)\). All sizes here are bounded by fixed powers of \(t\); beyond polynomial \(j\) the direct tail in the companion proof is available. The following are joint estimates at a fixed physical trace, including all marked values \(m\).

1. With every multiplicity and all common divisors, \(P\le\min(V^{1/4},\sqrt{V/A})\) is admissible, as proved in the companion note.
2. For \((w,h)=1\), the whole \(P\le V^{1/4}\) is admissible independently of \(A\). The retained norm conic implies \((w,h)=(k_1,k_2,h)\), so this is the intrinsic primitive part. This follows by Farey spacing of \(|w|/h\) around \(\sqrt j\).
3. For **all perfect-square \(j\)** the larger range \(P\le\sqrt V\) is admissible, with every common divisor and every height. In fact this sector costs \(O_{\epsilon,C}(t^{1+\epsilon} P^2/V)\). Put \(j=z^2,\ b=hz-|w|\). Since \(k\ne0\), \(1\le b\le hz\), and
\[
  N(k)=b(2hz-b)\ge bhz,\qquad (w,h)=(b,h).
\]
Thus \(h\le P^2/z,\ b\le P^2/(hz)\). For fixed \(h,b,z\) the two signs of \(w\) and \(r_2(N(k))\ll_{\epsilon,C}t^\epsilon\) possibilities for \(k\) suffice. For each, the conic lift multiplicity is \(O_{\epsilon,C}(t^\epsilon(b,h))\). Since \(\sum_{b\le L}(b,h)\le L\tau(h)\) for \(L\ge1\), all trajectories at a fixed \(z\) number \(O_{\epsilon,C}(t^\epsilon P^2/z)\) with multiplicity. Multiply by \(t/z^2\) and sum \(z\asymp\sqrt V\).

There is a stronger multiplicity bound for an individual root in the imprimitive part. Write \(h=gH,\ w=gM,\ k=g y\) with \((H,M)=1\). The two conditions specifying \(c\bmod h\) at this actual lifted frequency are precisely the Gaussian norm lift conditions of the [all-gcd calculation](gcd-euler-factors.md) at formal trace zero and determinant \(-j\) (a sign of \(M\) may be reversed). This statement is local algebra, independent of the sign of the determinant. Indeed \(k=wC+h b'\) for some \(b'\), with \(C\cdot b'=0\bmod h\), where \(N(C)=-1\bmod h^2\); compare the ordinary basis parametrization with \(t=0\), with the same condition on the norm of \(y\). For \(w\ne0\), the local root formulas give the bound
\[
 O_{\epsilon,C}\left(t^\epsilon (g,s(j))\right),\qquad
 s(j)=\prod_p p^{\lfloor v_p(j)/2\rfloor}.
\]
At \(p\mid H\) use the unit-norm formula and the elementary root bound \(2p^{\lfloor v_p(j)/2\rfloor}\). At \(p\nmid H\) a singular content \(p^a\) contributing to the local count satisfies \(p^a\mid M,\ p^a\mid y\), hence \(p^{2a}\mid j\). The remaining root count is bounded by \(2p^{\lfloor(v_p(j)-2a)/2\rfloor}\) times the lift factor \(p^a\). The split-prime and unrestricted-conic cases of the same formula also satisfy the bound. Combine this with the trivial local bound \(O(p^{v_p(g)})\). In particular every individual root on a squarefree \(j\) has subpower multiplicity even when the common divisor is large.

For \(g\asymp G,\ w\ne0\), all heights and lifted frequencies with the same \(H,M,y\) have the same \(j\), and
\(\sum_{g\asymp G}(g,s(j))\ll G\tau(s(j))\) by a divisor split. On this reduced layer Farey spacing as in item 2 gives \(O_\epsilon(t^\epsilon(V+P^2\sqrt V/G^2))\) triples before the multiplicity. Counting instead first by \(H\asymp A/G,\ y\ll P/G\) and the \(O_\epsilon(t^\epsilon)\) unit roots for \(M\bmod H^2\) gives \(O_\epsilon(t^\epsilon(P/G)^2(A/G+\sqrt V))\): at a fixed \(H,y\), there are \(O(1+\sqrt V/H)\) integer lifts. The congruence \(M^2+N(y)=0\bmod H^2\) has only unit roots in this primitive layer. Multiply the smaller count by \(G\) and \(t/V\). Summing the resulting dyadic estimates yields
\[
 O_{\epsilon,C}\left(t^{1+\epsilon}\left[
 \frac{P^2}{\sqrt V}+
 \min\left(P,\left(\frac{P^2 A}V\right)^{1/3},\frac{P^2 A}V\right)\right]\right).
\]
Here \(P\) bounds \(G\) and \(\min(G,P^2A/(VG^2))\) is maximized at \((P^2A/V)^{1/3}\), subject to \(1\le G\le P\). The \(w=0\) terms may be estimated separately; for the displayed primitive sector \(P\le V^{1/4}\) such terms occur only at bounded \(V\).

The radial phase for nonsquare \(j\) is still \(e(\pm\sqrt{(t^2-d)j})\). Large angular sectors cannot in general be estimated after removing the sign between different \(j\)'s. The complete spherical partition sums back to the original radial Fourier transform. For example one can take the difference between the two sharp endpoints \(J_1=2t-1,\ J_2=4t-4\); the corresponding shell has radii \(t-2,t-1\), and the marked value is already at least one on its real support. Thus even an auxiliary smooth interpolation equal to one for \(m\ge1\) leaves this check unchanged. In particular restrictions on growing angular frequencies removed above should be kept when continuing a signed analysis.
