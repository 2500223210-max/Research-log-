# Working at the ordinary height removes all primitive gcd restrictions

Fix an odd ordinary height \(h\) and an arbitrary positive integer marked value \(m\); no relation between \(h,m\) is imposed. In the [Gaussian basis parametrization](short-hermitian-vector.md) put \(u=hb+mc\). For fixed trace \(2t\), the number of lifts at any \(u\in\mathbb Z[i]\) is the periodic weight on \((\mathbb Z/h^2)^2\)
\[
 L_{h,m,t}(u)=\sum_{\substack{c\bmod h\\N(c)=-1\bmod h}}\ 
 \sum_{\substack{b\bmod h\\
 2c\cdot b=2t-m(1+N(c))/h\bmod h}}
 {\bf1}_{u=hb+mc\bmod h^2}.
\]
A representative of each \(c\bmod h\) is chosen when forming this formula; changing it translates \(b\) and leaves the weight invariant. It follows directly by requiring the remaining diagonal entry \((2t-2c\cdot b-m(1+N(c))/h)/h\) to be integral. The determinant is \(d=(2thm-m^2-N(u))/h^2\). Integral \(d\) is automatic on every contributing congruence class.

For each \(c\) choose a lift \(C\bmod h^2\) with \(N(C)=-1\bmod h^2\). Such lifts exist by smoothness of the conic at every odd prime dividing \(h\). If \(k\in\mathbb Z^2\) is an integer dual vector, retain the classes for which there is a \(v\bmod h\) with \(k=vc\bmod h\), and define \(w=-k\cdot C\bmod h^2\). Then \(w=v\bmod h,\ w^2=-N(k)\bmod h^2\), and \(w\) does not depend on the chosen conic lift. The entire positive-sign Fourier coefficient is
\[
 \widehat L_{h,m,t}(k)=h^{-3}\sum_{c\ {\rm retained}}e_{h^2}((th-m)w).
 \tag{1}
\]
Indeed summing over \(b\) first gives zero outside these classes, and \(h\,e_h(vt)\) on them. The identity for \(w^2\) follows from
\((k\cdot C)^2+\det(k,C)^2=N(k)N(C)\) and \(h\mid\det(k,C)\). Two lifts differ by \(h z\) with \(c\cdot z=0\bmod h\), so their \(w\)'s agree. The set and the multiplicities on the right of (1) are independent of both \(t\) and \(m\). For \(k=0\) it gives the spatial density \(h^{-2}\rho(h)\). For \((N(k),h)=1\), each root of \(-N(k)\bmod h^2\) occurs exactly once, by putting \(c=k/w\bmod h\) and taking \(C=k/w\bmod h^2\). Thus the unit-frequency formula now holds for *all* \(m\) simultaneously even when \(g=(h,m)\) and \(H=h/g\) have large common factors.

After Poisson in \(u\), polar integration contributes a factor \(h^2\). For example at the sharp determinant interval the contribution per \(2\pi\,dd\), for odd \(h\), has Fourier terms
\[
 \frac1h\sum_{m:2thm-m^2\ge h^2 d}
 W(m/\sqrt d)\sum_{k\in\mathbb Z^2}
 J_0\!\left(\frac{2\pi |k|}{h^2}\sqrt{2thm-m^2-h^2d}\right)
 \sum_{c\ {\rm retained}}e_{h^2}((th-m)w).
\]
This identity may first be used with smooth weights in the two spatial coordinates, then by radial smoothing of the sharp shell. It permits a genuinely unrestricted \(m\)-summation. Retaining the paired angular frequencies \(k\) and the root \(w\) keeps explicit the relation \(N(k)+w^2=0\bmod h^2\); completing all variables immediately can return to radial frequencies \(\sqrt n\). The even ordinary heights require the finite congruence at 2 and have been included in the sharp mean and in the bounds of the all-height paper.

### All dyadic parity and an ordinary three-dimensional lattice

The even ordinary heights reduce to the same odd weights on every mode. For \(h=2l,\ l\) odd, the relation \(2c\cdot b=2t-m(1+N(c))/h\bmod h\) forces \(m\) even, since \(N(c)\equiv1\bmod4\). Put \(m=2m',\ u=2u'\). For each \(c\bmod l\) of norm \(-1\) there are two lifts modulo \(2l\) of odd norm. In each case \(u'=lb+m'c\), and the trace congruence becomes \(2c\cdot b=2t-m'(1+N(c))/l\bmod l\). Changing the lift translates \(b\) compatibly. Thus the even contribution at these coordinates is exactly twice the odd one. Equivalently this follows from the factor \(L(2)=2\) in the all-gcd multiplicities. The determinants coincide. Ordinary heights divisible by 4 do not occur. The entire partition can therefore be written using odd \(h\) only, with the single weight \(\mathcal W(m/\sqrt d)=W(m/\sqrt d)+2W(2m/\sqrt d)\), as in the [all-height main term](full-spatial-mean.md).

For each conic class choose \(C\bmod h^2\) as above and set \(z=m-th\). The contributing triples \((u_1,u_2,z)\) form the lattice
\[
 \Lambda_C=\{(u,z)\in\mathbb Z^2\times\mathbb Z:\ 
 u-zC=h b',\quad C\cdot b'=0\bmod h\}.
\]
Indeed \(b'=b+tC\), and the trace equation is \(C\cdot b=t\bmod h\) for a norm \(-1\) lift. The lattice has index \(h^3\): the first congruence costs \(h^2\), the second costs \(h\) since \(C\) is primitive modulo \(h\). The inner product of any two of its vectors is divisible by \(h^2\), by expanding \(u=zC+hb'\). Hence \(h^{-1}\Lambda_C\) is a positive integral unimodular ternary lattice. It is isometric to the cubic lattice: Minkowski's first theorem applied to the open ball of radius \(\sqrt2\) gives a vector of squared norm 1; splitting it off integrally and applying the same argument in dimension two finishes. In particular \(N(u)+z^2=h^2(t^2-d)\), an exact rational rotation of the original shell. The Fourier representation (1) retains simultaneously the angular weight \(\mathcal W(m/\sqrt d)\), so its individual nonzero spatial modes are finer than simply rotating and summing the original radial count.
