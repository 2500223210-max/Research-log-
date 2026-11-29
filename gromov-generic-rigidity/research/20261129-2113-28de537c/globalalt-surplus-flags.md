# A prescribed input plane with a common annihilating index space

Let $I\subset W$ have codimension $c$ in a complex nondegenerate symmetric space. An arbitrary parameter space $P$ indexes maps $L_y:I\to W$ linearly. Assume $\langle L_yu,v\rangle=\langle u,L_yv\rangle$ and $\langle L_yu,L_zv\rangle=\langle L_yv,L_zu\rangle$ for $u,v\in I$. For each $1\le p\le\dim I$ there exist $U\subset I$, $D\subset P$ such that
$$
\dim U=p,\qquad L_D(U)=0,\qquad
\operatorname{codim}_P D\le G(c,p):=2c^2+pc+\binom{p+1}{2}.
$$
The dimension of $U$ is prescribed; the plane itself is chosen. The assertion for $p=1$ recovers the previous rank bound. The same index loss is shared by every vector of $U$. Nested choices of the planes for different $p$ are not asserted.

**Proof.** Use the high/low block dichotomy of globalalt-all-surplus-rank-audit.md. In the high case the self-adjoint extensions commute on $W$. Choose a common invariant $(c+p)$-plane, then a $p$-plane in its intersection with $I$. The triangular restrictions on the whole invariant plane have at most $\binom{c+p+1}{2}$ independent coefficients, bounded by $G(c,p)$. Their simultaneous kernel in $P$ works. This includes $c=0$.

Otherwise the low-block lemma supplies $0\ne\nu\in I^\perp$ with rank of $y\mapsto M_y\nu\bmod I^\perp$ at most $4c-1$. If $\nu\notin I$ take the kernel of that map. The remaining operators send $I$ into $\nu^\perp$. For nonisotropic $\nu$ recurse with $(c-1,p)$, adding $4c-1$ to the index cost. For isotropic $\nu$ pass to $\nu^\perp/\langle\nu\rangle$ with $I$ still injected and recurse with $(c-2,p)$; lifting the $p$-plane adds at most $p$ scalar equations on the indices since its images lie in the one removed line. This branch requires $c\ge2$.

If $\nu\in I$, it is isotropic. Take the smaller index kernel of the *whole* vector $M_y\nu$, at cost at most $5c-1$. All remaining maps factor from $I/\langle\nu\rangle$ to $\nu^\perp/\langle\nu\rangle$ with surplus $c-1$. The self-adjoint and flat paired products descend because every image lies in $\nu^\perp$ and every map kills $\nu$. Apply the assertion to a $(p-1)$-plane there and take its entire preimage, a $p$-plane containing $\nu$. The lifted maps take values in the line $\langle\nu\rangle$ and vanish on $\nu$, costing at most $p-1$ further index equations. For $p=1$ simply keep the line and the existing index kernel. The inequalities for the three recursive costs follow by subtraction:
$$
G(c,p)-G(c-1,p)=4c-2+p,\qquad
G(c,p)-G(c-2,p)=8c-8+2p,
$$
and $G(c,p)-G(c-1,p-1)=5c+2p-3$ for $p\ge2$.

**Strong second-order consequence.** Set $c=2r-n\ge1$ and assume
$$
r\ge c^2+2c+7 .
$$
Then $n\ge G(c,3)+8$. At any injective regular contraction of a flat Gauss pair the original index space is the entire source. Apply the lemma to obtain source planes $U,D$ of dimensions three and eight with $h(U,D)=0$, since the first projection of the paired form is $h$. For $l=\dim(U\cap D)$ the span of $U\odot D$ has dimension $24-\binom l2$. The Grassmannian parameter dimension of the pair is $11n-73-l(n-11+l)$. Indeed the incidence correction for the prescribed intersection is the usual determinantal codimension, or follows by first choosing the $l$-plane in $U$ and then the remaining transverse part of $D$. Thus the exceptional first-end codimension is at least
$$
24r-11n+73+l(n-11+l)-r\binom l2 .
$$
The $l=0$ term is $2r+11c+73>n$. All corrections for $l=1,2,3$ are nonnegative in this range; for $l=3$ the correction is $3(r-c-8)$. This covers all injective contractions, including degenerate $I$. The noninjective estimates in globalalt-all-surplus-rank-audit.md also hold here: $r>3c-26$ deals with at least five missing normal directions, and $r-c-4\ge4$ gives net cost $\binom{r-c-3}{2}+(r-1)(r-c-5)>n$ for the remaining nonisotropic branch. The fully isotropic branch has equal Gauss Grams by polarization.

Avoiding these closed immersion-jet exceptions, together with the dense-immersion and full two-frame argument, gives a strong $C^2$ open dense rigidity class for smooth maps from a fixed $n$-manifold to Euclidean $(n+r)$-space. This improves the leading coefficient in the earlier sufficient $r$ bound from two to one. The proof still loses up to $4c-1$ indices at each nonisotropic reduction; it does not establish a linear-in-$c$ range.
