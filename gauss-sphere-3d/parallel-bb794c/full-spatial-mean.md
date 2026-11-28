# All reduced heights give exactly the required sharp shell main term, up to target error

Let \(t\) be a sufficiently large positive integer, \(1\le J\le4t\), and keep the notation of the [all-height local transforms](all-height-fourier.md). Then, **unconditionally**,
\[
 \boxed{\quad \sum_{H\ {\rm odd}} B_H(t,J)
       =2\pi t J+O_\epsilon(t^{1+\epsilon}).\quad} \tag{1}
\]
Here \(J\) is a real endpoint of the integral that defines \(B_H\); the marked comparison with the exact count uses integer \(J\). This covers all reduced heights, all common divisors, and the sharp determinant edge. The [sharp sphere criterion](thin-determinant-criterion.md) is now equivalent to the target bound for the nonzero *spatial* Fourier terms of this elementary marked parametrization. These are two-dimensional Gaussian-integer frequencies and should be distinguished from the continuous/discrete automorphic spectrum.

### Undoing the common divisor in the mean

Put \(\rho(h)=\prod_{p\mid h}(1-\chi_{-4}(p)/p)\) for odd \(h\). At each real \(d\in(0,J]\), undo \(m=gM,\ h=gH\) in the mean. Its Jacobian and local density combine to \(H^2\eta_H(g)=\rho(h)\) for odd \(g\). For even \(g\) only \(2\parallel g\) survives, \(2\parallel h,\ 2\mid m\), and the factor is \(2\rho(h/2)\). Replace \(h,m\) by \(h/2,m/2\) in that part. Thus, with \(s_d=t+\sqrt{t^2-d}\) and
\(\mathcal W(x)=W(x)+2W(2x)\), the mean per \(2\pi\,dd\) is exactly
\[
 \sum_{h\ {\rm odd}}\rho(h)\sum_{m\ge1}\mathcal W(m/\sqrt d)
    {\bf1}_{\,m/s_d\le h\le m s_d/d}. \tag{2}
\]
The first inequality only removes \(m\ge t\) for positive \(h\). Releasing it costs \(O_A(t^{-A})\) after integration, by exponential decay and the at-most-polynomial number of admissible \(h\)'s for each \(m\), using the remaining upper bound. In particular the smaller endpoint is harmless even as \(d\to0\), since \(d^{-1}\exp(-c m/\sqrt d)\) remains rapidly decreasing. The part \(0<d<1\) of (2) is \(O_\epsilon(t^{1+\epsilon})\) after integration: use \(\sum_{h\le h_0}\rho(h)\ll h_0\) for \(h_0\ge1\), which follows by expanding the product over divisors and summing \(1/b^2\), and exponential decay in \(m/\sqrt d\). It suffices to work on \(1\le d\le J\).

### The sharp-edge correction

Put \(X_d=\sqrt d,\ Y_d=s_d/\sqrt d,\ a=h d/s_d\), and \(F(z)=\int_z^\infty\mathcal W(v)\,dv\). Once the lower \(h\)-cutoff has been released, the inner sum extends over \(m\ge a\). Euler summation gives, apart from a harmless convention at integral \(a\),
\[
 \sum_{m\ge a}\mathcal W(m/X_d)
  =X_d F(h/Y_d)+\bigl(\{a\}-\tfrac12\bigr)\mathcal W(h/Y_d)
     +O_N(X_d^{-1}(1+h/Y_d)^{-N}). \tag{3}
\]
At integral \(a\) the left endpoint requires the value \(+1/2\). It changes the \(d\)-integral on a null set. The uniform error follows from the second Euler summation formula, the boundary first derivative, and the integral of the absolute second derivative on the tail. The total after summing over \(h\) is \(O_N(X_d^{-1}Y_d)=O(t/d)\), using the mean bound on \(\rho\). Its integral is \(O(t\log(2t))\).

The sawtooth has a bounded periodic primitive. In its \(d\)-integral substitute \(v=d/s_d=t-\sqrt{t^2-d}\), so \(dd=2(t-v)\,dv\) and \(h/Y_d=h\sqrt{v/(2t-v)}\). The latter argument increases, and \(\mathcal W\) is positive and decreasing. Thus the supremum plus total variation of the remaining amplitude is \(O(t)\), and the integral of the sawtooth of \(hv\) is \(O(t/h)\), uniformly in \(J\). One may truncate \(h\le t^2\) on \(1\le d\le4t\) at arbitrary negative power of \(t\), by exponential decay. Since \(\sum_{h\le t^2}\rho(h)/h\ll\log(2t)\), all sharp endpoint corrections in (3) cost \(O(t\log(2t))\).

### Exact Mellin cancellation

For \(\Re z>1\) we have
\[
 D_\rho(z)=\sum_{h\ {\rm odd}}\rho(h)h^{-z}
 =(1-2^{-z})\,\zeta(z)/L(1+z,\chi_{-4}),\qquad
 \widehat F(z)=\frac{1+2^{-z}}z\,\widehat W(z+1).
\]
The explicit transform from the [height-one calculation](height-one-main-term.md) therefore gives the meromorphic identity
\[
 D_\rho(z)\widehat F(z)
 =\frac{4\sqrt2(1-2^{-2z})(2^{z/2}-2^{-z/2})}{z}
      \Gamma(1+z)\pi^{-1-z}\zeta(z)\zeta(1+z). \tag{4}
\]
The entire \(L(1+z,\chi_{-4})\) factor cancels before any line shift. At zero the two elementary zeros remove both the displayed pole and that of \(\zeta(1+z)\). In \(\Re z>-1\) the only pole is at \(1\), of residue \(1/2\): the residue of \(D_\rho\) there is \(1/(2L(2,\chi_{-4}))\) and \(\widehat F(1)=L(2,\chi_{-4})\). Shift to \(\Re z=-1+\epsilon\) in Mellin inversion, using the gamma decay in (4). This gives
\[
 X_d\sum_{h\ {\rm odd}}\rho(h)F(h/Y_d)
 =\frac{s_d}{2}+O_\epsilon\bigl(\sqrt d\,Y_d^{-1+\epsilon}\bigr)
 =t+O_\epsilon\bigl(t^\epsilon d/t\bigr).
\]
Here \(1\le d\le4t\), so \(|s_d/2-t|\ll d/t\). Integrating and combining with (3) proves (1). The additional isolated determinant \(d=0\) in the sharp criterion costs \(O_\epsilon(t^{1+\epsilon})\). No averaging in \(t\) was used.

### An exact independent check by spherical averaging

In fact the continuous-in-\(m\) comparison underlying (3) admits an identity for every \(t>\sqrt d>0\). With \(r=\sqrt{t^2-d}\),
\[
 \sum_{h\ {\rm odd}}\rho(h)
 \int_{h(t-r)}^{h(t+r)}\mathcal W(m/\sqrt d)\,dm=r . \tag{5}
\]
To prove it, take the positive partition over primitive Gaussian directions for any real positive Hermitian matrix with eigenvalues \(t-r,t+r\). Average the orientation of its eigenbasis over the unitary group. For a fixed marked column of Euclidean squared norm \(h\), its Hermitian value is uniformly distributed on \([h(t-r),h(t+r)]\): the squared absolute first coordinate of a uniform unit vector in \(\mathbb C^2\) is uniform on \([0,1]\). At odd height there are exactly \(2h\rho(h)\) primitive columns modulo common Gaussian units, by the conic parametrization and its eight determinant-one completions. At height \(2h\) for odd \(h\) there are \(4h\rho(h)\), and multiples of 4 are absent. Insert these counts and change variables in the even integral; (5) follows. Equivalently, for \(Y=(t+r)/\sqrt d\),
\(\sqrt d\sum_{h\ {\rm odd}}\rho(h)[F(h/Y)-F(hY)]=r\).
This proves the continuous main comparison directly up to an exponentially small lower-end tail in our thin shell. The Mellin identity (4) is an independent arithmetic verification.
