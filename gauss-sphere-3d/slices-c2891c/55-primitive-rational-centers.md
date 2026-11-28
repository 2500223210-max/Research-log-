# Direct centered subfamilies of a primitive rational packet

Take a positive numerator box a≈A, odd denominator box q≈Q, δ=A/Q bounded away from 1, and n≫Q. Up to a smooth two-variable symbol, the size weights of the integrated Gauss packet are 1/(A√Q) times a bounded residue-8 phase and the Jacobi symbol (a/q). Standard dyadic derivative bounds apply.

**Small rational phases.** For each q choose at most one rational b/h in lowest terms, 1≤h≤D, with |n/q−b/h|≤C/(hA). The set of such q at given h has cardinality Oε(n^ε(1+Q/A)) if D and Q are polynomial in n. Indeed there is an integer j=hn−bq with |j|≪Q/A and q|hn−j. The divisor estimate applies since hn−j≠0. If the odd primitive conductor of the Jacobi character of q exceeds D, then
$$
 \left|\sum_{a\asymp A}(a/q)e(na/q)w(a/A,q/Q)\right|
 \ll_\epsilon n^\epsilon\sqrt{Ah}.
$$
To verify, absorb the phase error into the smooth weight. Separate (a,h)=d, then write a=ds, (s,h/d)=1. On that group the unit-modulus function e(bs/(h/d)) has a multiplicative Fourier expansion with coefficient ℓ¹ norm ≤√(h/d) by Parseval. Its product with the Jacobi character of q is nonprincipal because the latter's conductor exceeds h. Primes in the imprimitive factors impose divisibility exclusions; expanding them and applying GRH by Mellin inversion to smooth intervals gives Oε(n^ε√(A/d)) for the s-sum in each branch. Sum d|h; zero terms with (d,q)>1 contribute nothing. This proves the estimate also for a general uniformly smooth dyadic symbol. Consequently the original normalized contribution of all such assigned denominators is
$$
 O_\epsilon\bigl(n^\epsilon D^{3/2}(1+Q/A)/\sqrt{AQ}\bigr).
$$
At D≤A^{1/3−η} this saves a power compared with √Q/A when Q≫A. Denominators of small primitive conductor are excluded explicitly. The trivial full-denominator bound on the subfamily with odd squarefree part ≤D is Oε(n^ε√D), via q=sb².

**Integer cubic centers.** Let c≈Q and ν≥1 be integers with |n−νc³|≪νQ². On q=c+u with |u|≈L≪Q, L larger than a fixed constant, the integer-valued quadratic ν(c²−cu+u²) may be subtracted from n/q. The remaining function has second derivative 2n/q³−2ν of magnitude comparable to νL/Q, provided the lower bound on L is a sufficiently large absolute multiple of the implied cube-approximation constant. Split the two signs. For fixed a expand the primitive part, as a character of q, in its additive Fourier series, costing O(√a). Remove imprimitive and parity conditions as in square-root-numerator-packet.md, or complete the bounded mod-8 factors and use Möbius inversion for the square part. On any resulting progression q=Dt+b, with length L/D, the curvature of the phase multiplied by a is comparable to aνLD²/Q. The elementary second derivative bound gives
$$
 O_\epsilon\!\left(n^\epsilon\sqrt a
 \big[L\sqrt{a\nu L/Q}+\sqrt{Q/(a\nu L)}\big]\right)
$$
when D≤L. For D>L, a nonempty progression has at most one point, which can be bounded directly without expanding the primitive character. After summing the extracted weights, this adds Oε(n^ε/√Q), once per divisor of each a, already absorbed in the final estimate. Therefore the full numerator box on this collar has size
$$
 O_\epsilon\bigl(n^\epsilon[A\sqrt\nu\,L^{3/2}/Q+(\nu L)^{-1/2}+Q^{-1/2}]\bigr).
$$
The central bounded number of q give Oε(n^ε/√Q). Taking c nearest to (n/ν)^{1/3} provides the cubic approximation uniformly for c≈Q. A collar of half-width up to (Q/(A√ν))^{2/3} therefore meets the desired critical size. A general denominator dyad contains portions beyond these collars.
