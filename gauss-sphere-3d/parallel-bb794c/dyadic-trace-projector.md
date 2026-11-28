# At the ramified prime, even determinants are an exact trace to full Picard level

Write $L=\mathbb Z[i]^2$, $G=\mathrm{PSL}_2(\mathbb Z[i])$, $\lambda=1+i$ and $\Gamma=\Gamma^+$ as in the [odd Hecke calculation](hecke-determinant-packets.md). The subgroup $\Gamma$ has index three in $G$ and is the stabilizer of the full inverse image $\Lambda$ of the line $(1,1)$ in $L/\lambda L$. Indeed the stabilizer of this line in $\mathrm{SL}_2(\mathbb F_2)$ is the two permutation matrices. Use the complex projective matrix
$$
 w=\begin{pmatrix}1&1\\1&1+\lambda\end{pmatrix},\qquad \det w=\lambda .
$$
One has $wL=\Lambda$ and $w\Lambda=\lambda L$. For the first equality use its reduction and determinant, and for the second use the kernel line of its reduction and the two index ideals. Thus $w$ exchanges the endpoints of this lattice edge and normalizes $\Gamma$; also $w^2/\lambda\in\mathrm{SL}_2(\mathbb Z[i])$ preserves $\Lambda$. Its induced action on the quotient has order dividing two.

For **every** $m\ge1$ and every smooth test function $u$ on $\Gamma\backslash\mathbb H^3$,
$$
 P_{2m}(u)=P^{G,\mathrm{all}}_m\big(\operatorname{Tr}_{\Gamma}^{G}(u\circ w)\big).       \tag{1}
$$
The right packet on the full Picard group includes all positive integral Hermitian matrices of determinant $m$, with no trace parity restriction. The trace is the unnormalized sum over the three left cosets acting on the argument. Both packets weight by reciprocal projective stabilizers. No Hecke eigenvalue division or spectral assumption enters (1).

For a proof write $A=\left(\begin{smallmatrix}a&z\\\bar z&c\end{smallmatrix}\right)$ with even trace and determinant $2m$. Modulo $\lambda$, the diagonals are equal and $N(z)\equiv ac\equiv a\bmod2$, so $z\equiv a\bmod\lambda$. With $B=\left(\begin{smallmatrix}1&0\\1&\lambda\end{smallmatrix}\right)$ this gives
$$
 B^{-1}A(B^*)^{-1}
 =\begin{pmatrix} a&(z-a)/\bar\lambda\\(\bar z-a)/\lambda&(a+c-2\Re z)/2\end{pmatrix}.
$$
It is an integral positive matrix of determinant $m$. Conversely conjugating any such matrix by $B$ gives integral entries, even trace and determinant $2m$. Since $w=B\left(\begin{smallmatrix}1&1\\0&1\end{smallmatrix}\right)$, the same bijection holds for $w$ on the unrestricted determinant-$m$ side. Normalization of the hyperbolic points is exactly $w\cdot(C/\sqrt m)=wCw^*/\sqrt{2m}$. As $w$ normalizes $\Gamma$, stabilizers and their weights agree in the corresponding $\Gamma$-orbits. Finally the unrestricted determinant-$m$ set is invariant under $G$; splitting its $G$-orbits into $\Gamma$-orbits gives exactly the unnormalized automorphic trace in (1).

In particular every cusp eigenfunction orthogonal to the two old spaces obtained by pulling down full Picard forms and applying $w$ to such pullbacks satisfies $P_{2m}(u)=0$ **for all $m$**. Indeed $\operatorname{Tr}_\Gamma^G(u\circ w)=0$ by adjointness of the trace and pullback on the cuspidal Hilbert spaces. Equivalently the vanishing holds for any automorphic function whose indicated trace is zero. For $m=1$ the right side is $\tfrac14\sum_{g\in\Gamma\backslash G}u(wg\cdot I)$, agreeing on the constant function with the exact mass $3/4$. The result identifies a whole family of noncontributing periods for the actual even-trace lattice; the sharp ball also involves odd determinants.

## Vanishing of all positive packets on the new cuspidal space

For a Bianchi cusp eigenfunction $u$ in that new space, let $F$ denote the scalar zero component of its [integral Lorentz theta lift](discrete-packet.md), weight $-1$ and character $\chi_{-4}$ on $\Gamma_0(4)$. In this assertion one uses the cuspidal lift and its positive coefficient formula $c_F(n)=\sqrt\pi P_n(u)/(2n)$; a zero lift already gives the conclusion. The scalar level and nebentypus come from the even lattice with bilinear matrix $2\operatorname{diag}(1,-1,-1,-1)$ (level four) and determinant discriminant $-16$. The conclusion below only uses one scalar space, and only its positive-index coefficients. To avoid any issue at a degenerate archimedean parameter, it suffices to take real $\rho\ne0$ as in the two-sign calculation.

The usual $U_2$ operator on this scalar space has **zero kernel**. In the unitary slash convention it is a nonzero scalar times $F(z/2)+F((z+1)/2)$, acts within this level and character, commutes with the Laplace operator and preserves cuspidality. These assertions also follow from its two determinant-two cosets. If $U_2 F=0$, then $F(z+1/2)=-F(z)$. For $h=\left(\begin{smallmatrix}1&1/2\\0&1\end{smallmatrix}\right)$ and $g=\left(\begin{smallmatrix}1&0\\4&1\end{smallmatrix}\right)$ we have $hgh^{-1}=\left(\begin{smallmatrix}3&-1\\4&-1\end{smallmatrix}\right)$. The character of $g$ is $+1$ and the character of its conjugate is $-1$. Conjugation by $h$ on the purported common eigenline would preserve the first eigenvalue, giving a contradiction unless $F=0$. This argument for injectivity was supplied by the spectral group.

On the finite-dimensional cuspidal eigenspace of the fixed Laplace parameter, injectivity makes $U_2$ invertible. Its characteristic polynomial has nonzero constant coefficient. By Cayley–Hamilton the identity operator on this space is a linear combination of **positive powers** $U_2^j$. Extract the Fourier coefficient at any fixed positive integer $n$. The coefficient of $U_2^jF$ is a fixed nonzero scalar times $c_F(2^j n)$ since the Whittaker argument is restored by dilating the height. Thus vanishing of all even positive coefficients implies vanishing of all positive coefficients. This reasoning does not require a Hecke eigenbasis, nonvanishing of a particular first coefficient, or comparison of positive and negative Fourier rows.

Applying (1), all new-space $u$ have $P_{2^j n}(u)=0$ for every $j\ge1$ and $n\ge1$. The preceding recurrence gives $P_n(u)=0$ for **every positive $n$**, in particular $u(I)=4P_1(u)=0$. Hence the real nonzero discrete spectral contribution tested at $I$ is supported on the two old spaces from full Picard level. This removes a local type; its implication for the total weight of the surviving spectrum is constrained by the unchanged local Weyl law at $I$.

## A stronger elementary conjugacy for the entire Lorentz lattice

Let $\mathcal L_{\rm ev}$ be all integral Hermitian matrices of even trace, with no positivity or determinant restrictions. Independently the spectral and root calculations give the lattice equality
$$
 w\mathcal L_{\rm ev} w^*=\mathcal L'=
 \operatorname{Herm}_2(\mathcal O)\cap\lambda M_2(\mathcal O)
 =\left\{\begin{pmatrix}2a&\lambda z\\\bar\lambda\bar z&2c\end{pmatrix}:
 a,c\in\mathbb Z,\ z\in\mathcal O\right\}.                       \tag{2}
$$
Indeed both rows of $w$ reduce to $(1,1)$, so modulo $\lambda$ all four entries of $wAw^*$ equal $\operatorname{tr}(A)$: the two off-diagonals of $A$ cancel in the residue field of order two. Hence $w\mathcal L_{\rm ev}w^*\subset\mathcal L'$. The real four-dimensional determinant of $A\mapsto wAw^*$ on Hermitian matrices is $(N\det w)^2=4$, as seen by singular-value decomposition. The left lattice has index $2\cdot4=8$ and the right lattice has index $2\cdot2\cdot2=8$. This proves equality. The full Picard group preserves $\mathcal L'$ since the condition of entrywise divisibility by $\lambda$ on an integral Hermitian matrix is invariant under any integral invertible change of basis.

In particular $w^{-1}G w$ preserves the entire original even-trace lattice, contains $\Gamma$ with index three, and acts before all spectral expansions. Every signed determinant packet is therefore a packet for a single conjugate of the full Picard group; on passing to the full quotient in the $w$ coordinate one uses the distinguished basepoint $p=w\cdot I$, the lattice $\mathcal L'$, and determinant $2m$ for an original determinant $m$. The isometric action on matrices itself divides $wAw^*$ by $\sqrt2$. For the positive packets explicitly
$$
 P_m(u)=P_{2m}^{G,\,\mathcal L'}\big(\operatorname{Tr}_\Gamma^G(u\circ w^{-1})\big).
$$
The orbit-splitting proof also works for signed plane area and normal derivative periods by integrating over the finite covers, using a cutoff pulled back from the larger group when a cusp is involved. This yields the preceding spectral restriction for arbitrary positive and negative determinants at the geometric level, including the continuous spectrum. The congruence conditions introduced later for a nontrivial trace character still require their appropriate smaller subgroup.

At $p$, the matrix $ww^*$ is integrally conjugate by $g=\left(\begin{smallmatrix}1&0\\-1&1\end{smallmatrix}\right)$ to $A'=\left(\begin{smallmatrix}2&1-i\\1+i&2\end{smallmatrix}\right)$. The integral $M=\left(\begin{smallmatrix}0&1\\-1&1\end{smallmatrix}\right)$ fixes $A'$ under Hermitian congruence and reduces to a three-cycle on the three projective lines modulo $\lambda$. Thus $G_p$ acts transitively on $\Gamma\backslash G$ by right multiplication. The trace evaluated at $p$ is exactly three times the corresponding value at $I$ on the cover, as is also clear by choosing coset representatives from $G_p$. The retention of this elliptic stabilizer and the factor of three is important for any full-level trace formula.
