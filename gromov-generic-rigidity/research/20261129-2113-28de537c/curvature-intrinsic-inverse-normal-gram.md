# Intrinsic inverse normal Gram from the Hessian of a metric relation

Let $y=df^tdf$ be positive definite, $II$ the second fundamental form of a full normal-frame immersion, and $H=\{\langle II,N\rangle:N\text{ normal}\}$. Assume the actual $H$ is read out as a smooth measured-jet Grassmannian chart of order $s_H$, and the readout contains all partner normal forms on that chart. Let $P$ vanish universally on the full metric jets, $L=DP(j^Ky)$, and use the true order $K\ge2$ with nonzero symbol $\sigma(\xi)B=\sum_{|\alpha|=K} L_\alpha(B)\xi^\alpha$. All symmetric products below use the averaged convention.

For smooth sections $b,c$ of $H$, let $W_b,W_c$ be the unique normal fields representing them. Their first variations for the fields $\phi W_b,\psi W_c$ are $-2\phi b,-2\psi c$. In centered coordinates choose $l=\xi\cdot x,h=\eta\cdot x$, take $p+q=K-2$, $p=\lfloor(K-2)/2\rfloor$, and set
$$
(\phi_i)=l^p(l^2,lh,h^2),\qquad (\psi_i)=l^q(h^2,lh,l^2),\qquad (w_i)=(1,-2,1).
$$
The sums of $\phi_i\psi_i,\phi_i d\psi_i,\psi_i d\phi_i$ vanish with the displayed weights. The sum of $d\phi_i\odot d\psi_i$ is $-2A$, where $A=l^{K-2}(l\,dh-h\,dl)^2$. Differentiate $P$ twice on the affine two-parameter variation with the two fixed directions at the immersion. The weighted sum of the $D^2P$ terms is four times the sum below. The weighted actual mixed second metric variation is $-4A\langle W_b,W_c\rangle$. Since $A$ is exactly homogeneous of degree $K$, this yields the pointwise formula
$$
\langle W_b,W_c\rangle(0)
=\frac{\sum_i w_i D^2P(j^Ky)[j^K(\phi_i b),j^K(\psi_i c)]}{K!\,(K+1)/(K-1)\,\sigma(\xi)[\eta^2]} .
$$
Indeed differentiating the symbolic gauge identity $\sigma(\xi)[\xi\odot v]=0$ gives the contributions from the three monomials of $A$ in the ratios $1,2/K,2/(K(K-1))$. Some real $\xi,\eta$ give a nonzero denominator since $\sigma$ is nonzero and squares span. Replacing $P$ by $aP$ for nonvanishing smooth $a$ multiplies numerator and denominator by the same $a$ because $DP[j^K(\phi b)]=0$ for every normal variation.

The formula is for the **inverse normal form map**. For a chosen local basis $b_1,\ldots,b_r$ of $H$ it produces its positive matrix $M$. The actual normal Gram on symmetric source slots is $b^tM^{-1}b$ with $b$ the matrix of evaluations of these forms, and the raw second-frame Gram also includes the tangent Christoffel contribution.

Only $d=\lceil K/2\rceil-1$ derivatives of the chosen sections enter. Thus the full finite data requirement is $\max(K,s_H+d)$. In particular it is $K+d$ for the usual readout at $s_H=K$, and it is $K$ itself when $s_H\le\lfloor K/2\rfloor+1$. For $K=2$, $d=0$ and the denominator is $6\sigma(\xi)[\eta^2]$; no derivative of $H$ is used. Tangential symbol identities compute the nonzero denominator at every order, without by themselves eliminating the normal-section jet cost in the numerator.

For a partner no inverse normal form map is assumed: test any smooth partner normal fields and their scalar second forms $b',c'$. Their mixed variation gives exactly the same weighted numerator for their normal inner product. At finite contact the intrinsic containment in the measured readout provides matching $d$-jets of sections of the first-end bundle, by using a common measured Grassmann chart and matching their coefficient jets in that chart. The formula on the first end depends only on the point values of such sections by its derivation. In particular a partner normal in the kernel of its form map at the point has zero squared norm, hence is zero. Thus in the same ambient dimension the partner is also full and the normal Grams coincide. Positive definiteness of the common metric already forces an arbitrary smooth partner to be an immersion at the mark. At a genuinely singular first-end point this formula does not define a normal Gram; any application there needs a separate extension argument.
