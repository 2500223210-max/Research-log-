# A lower bound for the continuous Mellin multiplier of any normalized time average

Consider averaging auxiliary scales $A$ in the [long-time reconstruction](polylogarithmic-trace-spectrum.md). Let $d\mu(A)$ be any finite signed or complex measure, supported in $[A_0,A_1]$, with total mass one. Normalization preserves the central geometric count. Put $M(s)=\int A^s\,d\mu(A)$. For every $\sigma>0$ there is the exact identity
$$
  \int_{\mathbb R} \frac{\sigma}{\pi(\sigma^2+y^2)}
        A_0^{-iy}M(\sigma+iy)\,dy=A_0^\sigma.
$$
Indeed insert the definition, interchange the absolutely convergent integrals, and use the elementary Fourier integral of the Cauchy density, $\exp(-\sigma|\log(A/A_0)|)$. The support gives $A^\sigma\exp(-\sigma|\log(A/A_0)|)=A_0^\sigma$ identically. In particular
$$
   \int_{\mathbb R}\frac{1/2}{\pi(1/4+y^2)}
                |M(1/2+iy)|\,dy\ \ge\ \sqrt{A_0}.
$$
Thus even signed averages cannot reduce the entire continuous family of leading multipliers $A^{1/2+2i\tau}$ below the square-root scale in this absolute weighted mean. This statement is uniform in the length of the allowed interval, total variation of the measure and choice of its signs. Removing a finite set of discrete Mellin parameters by zeros of $M$ is compatible with the identity. In an actual Fourier expansion this bound applies to the time multiplier; other arithmetic and archimedean factors can be small, or can cancel after integration in $\tau$. It gives no lower bound for the original lattice-point remainder.
