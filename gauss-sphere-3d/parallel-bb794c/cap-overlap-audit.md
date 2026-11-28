# Independent audit of the all-marks bound at one original cubic frequency

Let $\ell\in\mathbb Z^3\setminus0$, $j=|\ell|^2$, $r=\sqrt{t^2-d}$ and $\lambda=r\sqrt j\asymp t\sqrt j$. A primitive Gaussian line of Euclidean height $h$ has Hopf direction $\omega\in S^2$. Its real marked value at position $r\sigma$ is $m=h(t+r\omega\cdot\sigma)$. On dyads $h\asymp A,\ m\asymp M,\ d\asymp D$, it has angular support in a cap centered at $-\omega$, of radius at most a constant times $\delta=(M/(At))^{1/2}$. Nonempty support requires $AD/t\ll M$. Allow rapid tails at $M/\sqrt D\gg t^\eta$ or truncate them with arbitrarily small fixed $\eta$. Smooth angular and $d$-derivative bounds in these local coordinates follow from the nonnegative decomposition $m=h(t-r)+hr(1+\omega\cdot\sigma)$.

### Overlap is uniform in the underlying positive form

At any fixed point of the sphere, every enlarged cap containing that point has $m\ll M$. Dividing its associated Hermitian form by $\sqrt d$ gives a determinant-one positive binary Gaussian Hermitian form. Such a form has $O(1+U^2)$ primitive lines of norm $\le U$, uniformly in the form. Indeed Gaussian reduction gives coordinates
\[
 Q=a|z_1+\beta z_2|^2+a^{-1}|z_2|^2,\qquad a\le\sqrt2 .
\]
If $z_2=0$ primitivity permits only the units for $z_1$. If $z_2\ne0$ one must have $Ua\ge1$. There are $O(Ua)$ choices of $z_2$ and $O(1+U/a)$ choices per first coordinate, with product $O(1+U^2)$. Apply this with $U\ll M/\sqrt D\le t^\eta$. Consequently a ball of radius $L\ge\delta$ contains $O_\epsilon(t^\epsilon(1+L^2/\delta^2))$ cap centers. One can use a bounded cover by balls of radius $\asymp\delta$; this also bounds the total number of centers by $O_\epsilon(t^\epsilon\delta^{-2})$.

For directions near either normal $\pm\widehat\ell$ use the area bound $\delta^2$ and the two-dimensional curvature bound $\lambda^{-1}$ per cap. Outside angular distance $L\gg\delta$ from both normals, repeated integration by parts costs $O_N(\delta^2(1+\lambda\delta L)^{-N})$ per cap. If $\lambda\delta^2\ge1$, the closest $O_\epsilon(t^\epsilon)$ caps cost $O_\epsilon(t^\epsilon/\lambda)$, and summing dyadic rings at $L\ge c\delta$ costs the same. If $\lambda\delta^2<1$, the near region extends to $L\asymp1/(\lambda\delta)$, capped at a constant; its total area costs $O_\epsilon(t^\epsilon/(\lambda\delta)^2)$, also bounding all farther rings. On the region $|\widehat\ell\cdot\sigma|\ge1/4$, one may first perform one integration by parts in $d$, including the endpoint jump. The measure there supplies the factor $t\min(D,t/\sqrt j)$, while all resulting angular amplitudes have the same symbol bounds. The entire sum of absolute marked integrals on this region is
\[
 \ll_\epsilon t^{1+\epsilon}\min(D,t/\sqrt j)
   \left(\lambda^{-1}+(\lambda\delta)^{-2}\right)
 \ll_\epsilon t^{1+\epsilon}/j .
\]
The second comparison uses $t^2\delta^2=tM/A\gg D$. On $|\widehat\ell\cdot\sigma|\le1/2$, no radial integration by parts is needed: after summing the centers the result is $O_N(t^{1+\epsilon}D(1+\lambda\delta)^{-N})$, and $\lambda\delta\gg\sqrt{Dj}$. This proves the same bound. Dyadic subdivisions retain only harmless logarithms for polynomial parameters. If desired, first remove $d<t^{-B}$ at the still-discrete positive physical marked value; exponential decay there makes its contribution negligible. On the remaining support the continuous $m$ is positive and bounded below by a power of $t$. This avoids any auxiliary nonradial cutoff in statements of the exact partition.

Fixed-$\ell$ assertions use actual Gaussian lines in the original cubic coordinates. The associated orthogonal maps carry $\ell$ to $(k_1,k_2,-w)/h$, with $w^2+|k|^2=jh^2$. Folding choices of Gaussian basis and the even-height reindexing may permute or change signs of Cartesian components of $\ell$. After collecting the radial norm $j$ the multiplicities and the norm are unchanged. A separate statement at a single original $\ell$ is made before that folding.

### Polynomial tail for the spatially constant part

A nonzero frequency included in spatial $k=0$ is parallel to a rational Hopf axis. Its primitive integral axis vector has Euclidean length
\[
 q=h\quad(h\ \mathrm{odd}),\qquad q=h/2\quad(h\ \mathrm{even}).
\]
Indeed the unreduced integer Hopf vector has coordinates $2\Re(\bar u v),2\Im(\bar u v),N(u)-N(v)$ and length $h=N(u)+N(v)$ for a primitive column $(u,v)$. No odd prime dividing $h$ divides all three coordinates. If it did, it would divide both norms and $\bar u v$ as a Gaussian integer. An inert prime then divides both $u,v$. At a split prime the two elements would have to be divisible by opposite Gaussian prime factors in order to be relatively prime, in which case $\bar u v$ is not divisible by their product. At an even primitive height both norms are odd (two even norms would share $1+i$), hence $h=2\bmod4$, both leading coordinates are even, and at least one is exactly divisible by two. A prime common to the three spatial coordinates divides $h$ by the length identity. This proves the formula. As a result the allowed nonzero lengths on an individual axial line are precisely positive multiples of $q$.

Here all truncations must precede the polynomial-tail argument. Fix $B_0>0$. Smoothly delete $0<d<t^{-B_0}$ up to comparable endpoint constants. For the spatially constant geometric term, where the physical $m$ is still positive integral, the omitted part is negligible, by $\sum_{m\ge1}(tm/d)\mathcal W(m/\sqrt d)\ll(t/d)\exp(-c/\sqrt d)$ for $d<1$. The continuous shell volume in the deleted interval is $O(t^{1-B_0})$. On the retained shell $m/\sqrt d\gg h\sqrt d/t$, so one may truncate heights at $h\le H_*=t^{1+B_0/2+\eta}$ with arbitrary power error, using exponential decay on larger heights. This applies to the original nonnegative spatial-mean expression and to the all-directions continuous integral separately, without taking absolute values over an infinite number of discarded dual modes.

For the now finite family choose $Z=t^{B_1}$ with $Z\ge 2H_*$. For $|\ell|=z\le Z$, use the full fixed-$\ell$ absolute estimate and $r_3(z^2)\ll_\epsilon z^{1+\epsilon}$. The total contribution from such nonzero axial terms is $O_\epsilon(t^{1+\epsilon})$ (relabel $\epsilon$ for fixed $B_1$). For $z>Z$, sum *one truncated direction at a time*. Every term costs $O_\epsilon(t^{1+\epsilon}/z^2)$ by the same bound, so the entire tail on that direction costs $O_\epsilon(t^{1+\epsilon}/(qZ))$. There are at most $O_\epsilon(h^{1+\epsilon})$ primitive directions at height $h$, for example by the four-squares formula. Hence the aggregated high-frequency tail is
\[
 O_\epsilon(t^{1+\epsilon}H_*^{1+\epsilon}/Z).
\]
Choose $B_1$ sufficiently large. At finite $H_*$ this axial Fourier series is absolutely convergent; one may also derive it by one-dimensional Poisson in the marked value after integrating the sharp determinant interval. The zero original cubic frequency is the continuous shell volume by the pointwise Gaussian partition, with the deleted and truncated parts just bounded. This gives a geometric verification of the total spatial-mean main term with target error and keeps polynomial cutoffs wherever a tail estimate requires them.
