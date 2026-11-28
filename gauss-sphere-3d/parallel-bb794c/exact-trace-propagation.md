# Exact wave propagation for the integer trace and an origin contribution at infinity

In the tempered positive-determinant trace the physical multiplier is
$$
 \frac{4\pi}{\sqrt d}\int W(s-t)\frac{\sin(\rho u)}{\rho}\,ds,
 \qquad u=\operatorname{arcosh}(s/\sqrt d),\quad \rho=2r .
$$
Here $1\le d\le J\le4t$, $t$ is sufficiently large, and $W$ is a fixed smooth real trace isolator supported inside $(-1,1)$. By the [basepoint unfolding](basepoint-theta-unfolding.md), the second Bessel argument is $Y=2\pi g\sqrt n$; the opposite-sign Kuznetsov geometric argument is $x=4\pi\sqrt{dn}/c$. In the Liouville spectral calculus for $-(x\partial_x)^2+x^2$ with measure $dx/x$, the sine propagator has kernel
$$
 \tfrac12 1_{u>|\log(x/Y)|}J_0\big(\sqrt{2xY\cosh u-x^2-Y^2}\big).
$$
One checks the differential equation directly and the one-dimensional delta initial velocity on the characteristic boundary. Thus writing $q=gc$ and $L^2=4sq-q^2-4d$ gives the argument $2\pi\sqrt n L/c$ on $L^2>0$. This is linear in the physical trace $s$ **before** taking the square root. Define a radial function on the Euclidean plane by
$$
 V_{q,d}(j)=W\big((|j|^2+q^2+4d)/(4q)-t\big).
$$
The measure is $ds=LdL/(2q)$; the two-dimensional Fourier transform of a radial function gives exactly
$$
 \tfrac12\int W(s-t)1_{L^2>0}J_0(2\pi\sqrt n L/c)\,ds
      =\frac1{8\pi q}\widehat V_{q,d}(\sqrt n/c).                  \tag{1}
$$
The right side is written radially, with Fourier phase $e(-j\cdot\xi)$. This identity holds for every $g,c,d,n$ in the indicated range, including the origin in the Fourier variable by continuity. It is also a direct analytic test of both the cutoff and the physical propagation scale.

## An explicit origin correction

At the infinity cusp $4\mid c$, set $S_\chi(d,-n;c)=\sum_{b\bmod c}^*\chi(b)e((db-n\bar b)/c)$ with $\chi=\chi_{-4}$. The binary theta contributes $r_2(n)$ for positive $n$. Summing the Fourier transform in (1) over the entire Gaussian integer lattice then requires subtracting its value at the single zero vector. Before any comparison with another cusp or the scalar Eisenstein integral, this omitted contribution summed over $d\le J$ is $O_{W,\varepsilon}(t^{1+\varepsilon})$ at this cusp.

Indeed $\widehat V_{q,d}(0)=4\pi q\int_{q/4+d/q}^{\infty}W(s-t)ds$. The lower limit forces $q=gc\le4(t+1)$. For fixed $q$, the integral as a function of $d$ is bounded with total variation $O_W(1)$. Write $c=4h$. Möbius inversion of the coprimality condition, followed by the primitive character Gauss sum at four, gives
$$
 \frac{S_\chi(d,0;4h)}{4h}
   =\frac i2\sum_{k\ell=h,\ \ell\ {\rm odd},\ k\mid d}
       \frac{\mu(\ell)\chi(\ell)}{\ell}\chi(d/k).
$$
The complex conjugate has the same bound. For every $k$ the prefix sums of $\chi(d/k)$ over multiples of $k$ are bounded by one. Partial summation therefore bounds the total over $d\le J$ by $O_W(\tau(h))$. For each of the $O(t)$ possible integers $q$, there are at most $\tau(q)$ moduli $4h\mid q$, proving the claimed error at infinity without GRH. At cusp zero a modulus with trivial Ramanujan sum requires retaining its main term, and the all-cusp continuous subtraction has its own normalization.

## What the full arithmetic recombination retains

The [three-cusp finite transforms](kl-ramanujan-propagation.md) give a useful check after the two-dimensional Poisson step. Put $N=d+|j|^2$ and $q=gc$, with $c$ the actual width-normalized modulus at the original level four. Every such $q$ is even. Conjugating the Kloosterman convention to pair $c_{f,\infty}(+d)$ with $\overline{c_{f,b}(-n)}$ matters for the relative cusp signs. Apart from the common constant, summing the complementary Ramanujan weights at fixed $q$ gives
$$
 \sum_{4\mid c\mid q}c_c(N)
  +\sum_{2h\mid q,\ h\ {\rm odd}}
     [1+(-1)^{q/(2h)+N}]\,c_h(N)
 =q\,1_{\,q/4+N/q\in\mathbb Z}.                               \tag{2}
$$
For $q=2^a b$, $b$ odd, the odd factors sum to $b1_{b\mid N}$. If $a\ge2$, the $2$-factor is the full sum of $c_{2^j}(N)$ for $0\le j\le a$, giving $2^a1_{2^a\mid N}$. For $a=1$ the factor is $1-(-1)^N$. In each case these are exactly the integer conditions on the right. Inserting $s=q/4+N/q$ now gives
$$
 |j|^2+(s-q/2)^2=s^2-d .
$$
A trace isolator restricts $s$ to $t$. Thus keeping every modulus and every Gaussian norm reconstructs a three-square representation slice. This explains why proving geometric finite propagation and identifying the correct spectral weights, by themselves, furnish no pointwise saving for the full sphere. A truncation or a cancellation estimate which survives this recombination is necessary. These arithmetic identities do not assert that the regularized scalar continuous spectrum equals the original continuous spectrum term by term.
